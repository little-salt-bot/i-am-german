# Before / After Examples

## Part 1 — Official STE Examples

These illustrate real ASD-STE100 rules, drawn from public secondary sources (see `references/writing-rules.md`). They are paraphrased illustrations of the rule, not quotes from the standard itself.

**Noun cluster (4+ words)**
- Before: "Remove the high pressure fuel pump inlet valve assembly."
- After: "Remove the inlet valve of the high pressure fuel pump."

**Phrasal verb**
- Before: "Take off the panel."
- After: "Remove the panel."

**Present perfect**
- Before: "We have received your request."
- After: "We received your request."

**Nominalization**
- Before: "Perform an analysis of the engine oil."
- After: "Analyze the engine oil."

**Ambiguous ellipsis**
- Before: "Files not backed up will be lost."
- After: "The backup procedure does not copy the files listed in Appendix A. If you delete these files, you cannot recover them."

**Modality kept**
- Before: "The request may have failed."
- After (unchanged meaning): "The request may have failed."
- Wrong rewrite: "The request failed." — this upgrades a hedge to a fact. It is a different claim.

## Part 2 — Agent-Output Examples

Built for this skill: the reader is another agent, a parser, or a model.

**Tool description**
- Before: "This utility leverages a robust fuzzy-matching engine to seamlessly locate and spin up the relevant handler, potentially improving dispatch performance."
- After: "This utility finds the relevant handler. It uses fuzzy matching. It starts the handler. Fuzzy matching can improve dispatch speed. The utility does not measure the improvement."
- Why: removes marketing adjectives (robust, seamlessly), phrasal verb (spin up), hedge stacking (potentially improving), and one hidden claim (improving → can improve, honestly labeled).

**Error message**
- Before: "Upload couldn't be completed — the file may have exceeded size limits or the connection was unstable; please retry."
- After: "The upload did not complete. The file can be larger than the 10 MB limit. The connection can also be unstable. Retry the upload."
- Why: no em dash or semicolon, one idea per sentence, explicit subject, keeps the two possible causes as possibilities.

**Inter-agent instruction**
- Before: "Before spinning anything up, make sure the config's been validated — if it hasn't, kick off the validator first, then we're good to proceed."
- After: "Start the validator. The validator checks the config. If the validator finds an error, stop. Do not start any other process before the validator completes without errors."
- Why: no phrasal verbs (spin up, kick off), no contractions hiding tense ("config's been" → present perfect), one instruction per sentence, explicit sequencing.

**Status report**
- Before: "Migration largely complete; a handful of stragglers remain and we're keeping an eye on them."
- After: "The migration completed for 9,812 of 9,820 rows. 8 rows did not migrate. We monitor the 8 rows each hour."
- Why: replaces vague quantity words (largely, handful) with the measurement that earns the claim, kills the semicolon, keeps the ongoing action.

**README paragraph (STE-flavored mode)**
- Before: "This library provides seamless integration with various cloud providers, offering a powerful and effortless way to manage your infrastructure."
- After: "This library connects to cloud providers. You manage infrastructure through one API."
- Why: marketing adjectives deleted; the claim is reduced to what the code does. In STE-flavored mode the structure rules still apply in full.