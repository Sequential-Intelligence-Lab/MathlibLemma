import Mathlib

lemma Real.mk_pos_iff {f : CauSeq ℚ abs} :
    0 < Real.mk f ↔ CauSeq.Pos f := by
  simpa using (Real.mk_pos (f := f))
