---
name: writing-for-humans
description: Write for a human reader. Use when drafting, editing or reviewing something a person will read, such as a README, guide, report, proposal, decision record or explanation.
---

# Writing for humans

The goal is that the reader can find, understand and act on what they need. Numbers in brackets point to [SOURCES.md](SOURCES.md). Read it when the user asks why a rule exists, or before you claim that research supports one. A rule marked "convention" is editorial practice with no source behind it.

## 1. Name the reader

Write down three things: who reads this, what they already know, and what they do after reading. Infer them from the request and the material. Ask the user only when a wrong guess would change the content.

You know the subject better than the reader does, and you cannot reliably switch that knowledge off [1]. So list the terms, steps and background the reader lacks. The document must supply each one.

Done when you can state all three and the list of gaps.

## 2. Gather the material

Collect the facts from files, links and the user. Ask the user for what only they know: reasons, constraints, rejected options.

Done when every claim the document will make has a source you can point to.

## 3. Shape it around what the reader does

| The reader wants to | Order (convention) |
|---|---|
| Follow instructions | Prerequisites, then numbered steps, with each warning beside its step |
| Decide | Recommendation, evidence, trade-offs, next action |
| Understand | Answer, how it works, example, limits |
| Look something up | Headings named after what they search for, then tables or lists |

For a long document, agree the section list with the user first. Draft the section with the most unknowns first and the summary last.

## 4. Draft

**Fit the reader's knowledge.** For newcomers, state how ideas connect and define each term. For experts, cut the explanations they already have, which can get in their way [2][3].

**Start from the known.** Open a sentence with something the reader already has, then add the new information [4].

**Keep related words close.** Put the verb near its subject and object. Move long qualifiers into their own sentence [5].

**Use plain words**, and the same word for the same thing [6].

**Cut to what serves the reader's goal.** Interesting side details can lower learning [7]. State facts and leave out promotional wording [8].

**Make it scannable.** Use short sections and headings that say what is in them [8]. Mark the key information so it stands out from the rest [9].

**Correct a false belief head-on.** When the reader likely believes something wrong, name the belief, say it is wrong and give the right explanation [10].

**Write whole sentences in the active voice** (convention).

## 5. Check the meaning

Compare the draft with the material. Look for dropped conditions, hedges turned into certainties, invented actors and causes claimed where the source shows only association. When editing someone's text, keep their structure and voice unless a comprehension problem requires a change.

Done when every claim matches its source.

## 6. Test on a cold reader

A **cold reader** sees only the document, none of this conversation.

1. Write 5 to 10 questions the real reader would need answered, including at least one that requires acting on the document.
2. Give a fresh subagent the document and the questions, plus one line describing the reader. Ask it to answer, and to list what was unclear, assumed or contradictory. Without subagents, ask the user to run this in a new chat.
3. Fix the document where an answer is wrong or missing, then rerun those questions.

Done when the cold reader answers all questions correctly, or each remaining failure is reported to the user.

A cold reader is still a model predicting how a person reads, and predictions of reader problems miss most of them [11]. When the document matters, tell the user to have one person from the real audience try it, and give them the questions to use.
