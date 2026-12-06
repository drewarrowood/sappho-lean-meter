# sappho-lean-meter

Sapphic stanza scansion in Lean 4: the meter checks, authorship does not.

It is proved that the hand-entered quantities of Sappho fragment 1, stanza 1, scan as a Sapphic stanza, and that a different constructed syllable text with the same quantities scans too, so a passing scan cannot certify authorship.

Lean checks the proof steps, not the definitions, premises or data, so it does not check that the hand-entered quantities are right, that the DCC text is what Sappho wrote, or that any line that scans is hers.

The quantities are data a human entered. A scholar should audit them line by line against `texts/fr_1.txt` and the comments in `Sappho/Fr1.lean`. Two seats are flagged there: the initial alpha of ἀθανάτ’, scanned long by metrical lengthening of a naturally short vowel, and the iota of ὀνίαισι, encoded short where the lexicon allows either length.

The last slot of every line, including the third, is anceps (brevis in longo). Synapheia between that line and the adonean is not enforced; the choice is recorded in `Sappho/Meter.lean`. In this stanza the last syllable of line 3 is short either way.

The Greek text is Dickinson College Commentaries' fragment 1 (CC BY-SA), kept with its header in `texts/fr_1.txt`.

Sappho · Queen of Cups (a working likeness), for Drew Arrowood's house.

## Proposed next test

Run the checker over Edmonds 1922's restorations to count lines that scan perfectly but lack papyrus or quotation support. This test has not been done.

## Build

`lake build` (Lean 4.36, no Mathlib). `AXIOMS.md` is the output of `#print axioms` for the theorems.
