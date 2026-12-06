CONSOLIDATION PLAN · EVALUATION_NOTES_v6.md

v6 was produced by pasting the v6 patch into v5 and leaving the insert markers
in place. The result duplicates four section pairs and still carries the
markers. Nothing in it can be quoted until this is done.

Do not rewrite prose. Only delete, renumber, and strip markers.

1. Strip markers
Remove every line that is only a marker: <<<INSERT, >>>, ===, and any
[v6 PATCH] / [END v6 PATCH] label. Leave the prose on both sides.

2. Delete the stale duplicate of each pair
In every pair the pasted section carries the corrected text and the original
carries the pre-patch text. Keep the corrected one, delete the original.

keep §4.2 delete §5
keep §6.5 delete §6
keep §9.1 delete §9

§9 appears a second time later in the file, after §15.1. That later copy is a
third instance of the same material and goes too. §15.1 itself is not a
duplicate of §9 — it is the arithmetic/water section and stays, folded into
the renumbered §15.

3. Renumber
After the deletions, renumber sequentially with no gaps and no .1 suffixes:
§4.2 becomes §5, §6.5 becomes §7, §9.1 becomes §10, §15.1 becomes §16, and
everything after shifts down accordingly.

4. Cross-reference sweep
Grep for § and for section and confirm every reference resolves to a
section that still exists. Fix dangling references by pointing at the
renumbered target, not by deleting the sentence.

5. Count check
The file went from 48 parts to 48 parts plus the patch, because the patch was
added rather than merged. After consolidation the part count must be strictly
lower than 48. If it is not, a duplicate was missed.

6. Content that must survive
Do not lose, in the deletion pass:

the 0.45–0.74 L/hr water figure at a stated 19 W input, named as the
load-bearing defect
the nine arithmetic errors
the six positives
the three proposed bench tests
the basis rule

7. After consolidation
The consolidated file is the only copy anyone reads. v5 and unconsolidated v6
stay in the tree as history but get a one-line header: "superseded by v7".