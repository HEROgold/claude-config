# Python examples

One app runs through all five: a home energy optimizer that reads hourly electricity prices and plans when to charge a car and a home battery. Each section shows what an agent tends to write, then the version that answers the question.

## Coupling

Before: the scheduling logic reads the environment, builds the client and parses the response.

```python
import os

import httpx


def charge_schedule(hours_needed: int) -> list[int]:
    token = os.environ["ENERGY_TOKEN"]
    meter = os.environ["METER_ID"]
    response = httpx.get(
        f"https://api.example-energy.com/meters/{meter}/prices",
        headers={"Authorization": f"Bearer {token}"},
    )
    prices = response.json()["hourly"]
    return sorted(range(len(prices)), key=lambda hour: prices[hour])[:hours_needed]
```

A new provider, a renamed variable or a test without network access each means editing `charge_schedule`.

After: settings, transport and logic are three pieces, and only the outermost one knows all three.

```python
import httpx
from pydantic_settings import BaseSettings, SettingsConfigDict


class EnergySettings(BaseSettings):
    model_config = SettingsConfigDict(env_prefix="ENERGY_")

    token: str
    meter_id: str
    base_url: str = "https://api.example-energy.com"


class PriceClient:
    def __init__(self, settings: EnergySettings, http: httpx.Client) -> None:
        self._settings = settings
        self._http = http

    def hourly_prices(self) -> list[float]:
        response = self._http.get(
            f"{self._settings.base_url}/meters/{self._settings.meter_id}/prices",
            headers={"Authorization": f"Bearer {self._settings.token}"},
        )
        response.raise_for_status()
        return [float(price) for price in response.json()["hourly"]]


def cheapest_hours(prices: list[float], hours_needed: int) -> list[int]:
    return sorted(range(len(prices)), key=lambda hour: prices[hour])[:hours_needed]
```

`cheapest_hours` is tested with a list of floats. A second provider is a second client class with the same `hourly_prices` method.

## Cohesion

Before: one class collects every feature the agent was asked for.

```python
class HomeController:
    def __init__(self, prices: list[float], target_temp: float) -> None:
        self.prices = prices
        self.target_temp = target_temp

    def needs_heating(self, indoor_temp: float) -> bool: ...
    def best_charge_hour(self) -> int: ...
    def estimate_cost(self, kwh: float, hour: int) -> float: ...
```

Its purpose sentence is "it does the home", which covers anything, so the next feature lands here too.

After: each class has a one-sentence purpose.

```python
from dataclasses import dataclass


@dataclass(frozen=True)
class ComfortPolicy:
    """Decides when the house needs heat."""

    target_temp: float
    tolerance: float = 0.5

    def needs_heating(self, indoor_temp: float) -> bool:
        return indoor_temp < self.target_temp - self.tolerance


@dataclass(frozen=True)
class Tariff:
    """Knows what electricity costs per hour."""

    hourly_prices: tuple[float, ...]

    def cheapest_hour(self) -> int:
        return min(range(len(self.hourly_prices)), key=self.hourly_prices.__getitem__)

    def cost(self, kwh: float, hour: int) -> float:
        return kwh * self.hourly_prices[hour]
```

A charging plan is a third class that takes a `Tariff`. It doesn't go into either of these.

## Abstraction

Before: the model mirrors everything the battery's API returns.

```python
@dataclass
class Battery:
    serial: str
    firmware: str
    chemistry: str
    voltage: float
    temperature_c: float
    cycle_count: int
    capacity_wh: int
    stored_wh: int
```

The planner reads two of these eight fields. Every other field is one more thing a test has to fill in, and one more reason a battery from another vendor doesn't fit.

After: model what the planner reads.

```python
@dataclass(frozen=True)
class BatteryState:
    capacity_wh: int
    stored_wh: int
```

If a later feature needs `temperature_c`, it adds that field then, with that feature.

## Encapsulation

Before: any function can change the stored energy.

```python
def sell_at_peak(battery: Battery, wh: int) -> None:
    battery.stored_wh -= wh  # ignores the backup reserve, can go negative
```

After: the class owns its invariant, and every change goes through a method that checks it.

```python
class InsufficientEnergy(Exception):
    pass


class HomeBattery:
    """Invariant: reserve_wh <= stored_wh <= capacity_wh."""

    def __init__(self, capacity_wh: int, stored_wh: int, reserve_wh: int = 0) -> None:
        if not 0 <= reserve_wh <= stored_wh <= capacity_wh:
            raise ValueError("need 0 <= reserve <= stored <= capacity")
        self._capacity_wh = capacity_wh
        self._stored_wh = stored_wh
        self._reserve_wh = reserve_wh

    @property
    def stored_wh(self) -> int:
        return self._stored_wh

    @property
    def available_wh(self) -> int:
        return self._stored_wh - self._reserve_wh

    def charge(self, wh: int) -> int:
        """Store up to `wh`. Returns what was stored."""
        accepted = min(wh, self._capacity_wh - self._stored_wh)
        self._stored_wh += accepted
        return accepted

    def discharge(self, wh: int) -> None:
        if wh > self.available_wh:
            raise InsufficientEnergy(f"{wh} Wh requested, {self.available_wh} Wh available")
        self._stored_wh -= wh

    def set_reserve(self, reserve_wh: int) -> None:
        if not 0 <= reserve_wh <= self._stored_wh:
            raise ValueError("reserve must be between 0 and the stored energy")
        self._reserve_wh = reserve_wh
```

`sell_at_peak` now calls `battery.discharge(wh)`, and a bug that asks for too much raises instead of creating energy from nothing. The docstring states the invariant, so an agent extending the class can check its new method against it.

## Separation of concerns

Before: one module fetches prices, plans, writes to SQLite and prints a report.

After: a small package where imports point inward.

```text
energy/
  domain.py     # HomeBattery, Tariff, ComfortPolicy, cheapest_hours. Imports only the standard library.
  prices.py     # EnergySettings, PriceClient. Imports httpx and pydantic-settings.
  storage.py    # Saves plans. Imports sqlite3 and domain.
  cli.py        # Wires settings, client, storage and domain together.
```

`domain.py` imports none of the other three. Swapping SQLite for Postgres touches `storage.py`, and a second price provider touches `prices.py`. The planning logic doesn't change in either case.
