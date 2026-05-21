import Mathlib

lemma Fin.image_val_univ {n : ℕ} :
    (Set.image (fun i : Fin n => (i.val : ℕ)) Set.univ) = {k | k < n} := by
  ext k
  constructor
  · rintro ⟨i, -, rfl⟩
    -- Now the goal is `i.val < n`, which is exactly `i.is_lt`
    simpa using i.is_lt
  · intro hk
    -- Construct the corresponding element of `Fin n` as a witness
    refine ⟨⟨k, hk⟩, ?_, rfl⟩
    -- Show it is in `Set.univ`
    simp