import Mathlib

lemma CFC.abs_isometry_on_selfAdjoint
    {A} [NonUnitalNormedRing A] [StarRing A] [CStarRing A] :
    Isometry (fun a : {a : A // IsSelfAdjoint a} ↦
      ⟨CFC.abs a, by
        have : IsSelfAdjoint (CFC.abs (a : A)) := by
          sorry
        simpa using this⟩) := by
  sorry
