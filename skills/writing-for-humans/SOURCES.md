# Sources for writing-for-humans

Checked on 2026-12-14. Each entry says what was read, so you know how far to trust it. Most findings come from abstracts only.

## Research

**[1] Curse of knowledge.** Camerer, C., Loewenstein, G., & Weber, M. (1989). The curse of knowledge in economic settings: An experimental analysis. *Journal of Political Economy*, 97(5), 1232-1254. https://doi.org/10.1086/261651
Better-informed people could not ignore what they knew when predicting others' judgments. Market experiments halved the bias without removing it. Read: abstract and introduction. Limit: economics tasks, not writing.

**[2] Coherence depends on knowledge.** McNamara, D. S., Kintsch, E., Songer, N. B., & Kintsch, W. (1996). Are good texts always better? *Cognition and Instruction*, 14(1), 1-43. https://doi.org/10.1207/s1532690xci1401_1
Readers who knew little benefited from a coherent science text. Readers who knew a lot did better on some measures with a less coherent one. Read: abstract. Limit: junior high students, and the effect depended on how comprehension was measured. It does not show that unclear text is good for experts in general.

**[3] Expertise reversal.** Kalyuga, S., Ayres, P., Chandler, P., & Sweller, J. (2003). The expertise reversal effect. *Educational Psychologist*, 38(1), 23-31. https://doi.org/10.1207/S15326985EP3801_4
Instruction that helps novices can lose its effect, or hurt, with experienced learners. Read: abstract. Limit: a review of instructional techniques.

**[4] Given before new.** Clark, H. H., & Haviland, S. E. (1977). Comprehension and the given-new contract. In R. O. Freedle (Ed.), *Discourse production and comprehension*. Ablex. https://web.stanford.edu/~clark/1970s/Clark,%20H.H.%20_%20Haviland,%20S.E.%20_Comprehension%20and%20the%20given-new%20contract_%201977.pdf
Listeners find the known information in memory, then attach the new information to it. Sentences with no matching known information take extra work. Read: the opening sections of the chapter. Limit: a model of sentence comprehension. Putting known information first is a writing rule drawn from it, not something tested here.

**[5] Dependency locality.** Gibson, E. (1998). Linguistic complexity: Locality of syntactic dependencies. *Cognition*, 68(1), 1-76. https://doi.org/10.1016/S0010-0277(98)00034-1
Proposes that processing cost rises with the distance between words that depend on each other. Read: abstract. Limit: a theory, with no word-count threshold.

**[6] Needless complexity.** Oppenheimer, D. M. (2006). Consequences of erudite vernacular utilized irrespective of necessity. *Applied Cognitive Psychology*, 20, 139-156. https://doi.org/10.1002/acp.1178
More complex wording led readers to judge the author as less intelligent, explained by how easy the text was to process. Read: abstract. Limit: measures judgment of the author, not comprehension.

**[7] Seductive details.** Sundararajan, N., & Adesope, O. (2020). Keep it coherent: A meta-analysis of the seductive details effect. *Educational Psychology Review*, 32, 707-734. https://doi.org/10.1007/s10648-020-09522-4
Interesting but irrelevant information can hinder learning. The size of the effect varied with design and method. Read: abstract. Limit: learning materials.

**[8] Concise, scannable, objective.** Morkes, J., & Nielsen, J. (1997). Concise, scannable, and objective: How to write for the web. Nielsen Norman Group. https://www.nngroup.com/articles/concise-scannable-and-objective-how-to-write-for-the-web/
Measured usability rose 58% for concise text, 47% for scannable, 27% for objective and 124% for all three combined. Read: the article. Limit: one invented travel website, 51 users in the main study, some differences not statistically significant, and a 1997 web audience.

**[9] Signaling.** Alpizar, D., Adesope, O., & Wong, R. M. M. (2020). A meta-analysis of signaling principle in multimedia learning environments. *Educational Technology Research and Development*, 68, 2095-2119. https://doi.org/10.1007/s11423-020-09748-7
Cues that guide attention to key elements were associated with better learning (d = 0.38; 29 studies, 2726 participants). Read: abstract. Limit: multimedia learning, with effects from small to large. Applying it to plain documents is an extrapolation.

**[10] Refutation text.** Schroeder, N. L., & Kucera, A. C. (2022). Refutation text facilitates learning: A meta-analysis of between-subjects experiments. *Educational Psychology Review*, 34, 957-987. https://doi.org/10.1007/s10648-021-09656-z
Text that states and refutes a misconception beat other conditions (g = 0.41; 44 comparisons, 3869 participants). Read: abstract.

**[11] Predicting reader problems.** Lentz, L. R., & de Jong, M. D. T. (1997). The evaluation of text quality: Expert-focused and reader-focused methods compared. *IEEE Transactions on Professional Communication*, 40, 224-234. https://doi.org/10.1109/47.649557
Technical writers and subject experts predicted less than 15% of the problems readers reported in a brochure, and agreed little with each other. Read: abstract. Limit: one government brochure about alcohol. The study tested human experts, so its use against a model reader is an inference.

## Workflow sources

The process was written from scratch, informed by two skills:

- Anthropic's [doc-coauthoring](https://github.com/anthropics/skills/blob/main/skills/doc-coauthoring/SKILL.md): gathering context, drafting by section, testing on a fresh reader.
- [cognitive_writing](https://github.com/kcalloway/cognitive_writing) by kcalloway (MIT license): fitting structure to the reader's task and checking that edits preserve meaning.
