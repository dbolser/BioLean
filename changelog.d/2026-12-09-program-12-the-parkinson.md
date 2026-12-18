## 2026-12-09 (program 12: the Parkinson's chain, checked and derived)
- Quote check on DisMech's Parkinson's links (E1): 25 of 62 quotes sound, bar 55. Every quote is in
  its paper; most do not state the link they sit on. Decision (Dan): keep DisMech's steps and links,
  keep the sound quotes, source the rest ourselves.
- Sourced the chain from PubMed in two searches: 56 sound quotes of 121 proposed (52 for, 4 against).
- Gap: "vesicle mistrafficking" is two steps, synaptic and endosomal, and nothing sourced joins them.
  The chain starts at endosomal trafficking; oxidative stress to mitochondria to synaptic vesicles
  is a side branch.
- Derived on the core (`BioLean/Stress/Parkinsons.lean`): trafficking lowers bradykinesia, right
  sign, belief 0.19, unsupported. Found: `chain` multiplies, so three established links (0.83 to
  0.94) chain to an unsupported 0.74; and disbelief does not travel along a chain.
- Order changed: the evidence de-duplication fix (`TODO.md`) comes after the chain. No paper in the
  chain evidence is on both sides of one link, so the bug does not touch these numbers.
