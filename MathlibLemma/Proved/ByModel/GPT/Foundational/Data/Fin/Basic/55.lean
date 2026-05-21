import Mathlib

lemma Fin.inf_univ_eq_zero {n : ℕ} [NeZero n] :
    sInf (Set.univ : Set (Fin n)) = 0 := by
  -- We work in the complete lattice structure on `Fin n`.
  apply le_antisymm
  · -- First inequality: `sInf univ ≤ 0`
    -- This follows from the general lemma `sInf_le` using the fact that `0 ∈ univ`.
    have hmem : (0 : Fin n) ∈ (Set.univ : Set (Fin n)) := by
      simp
    exact sInf_le hmem
  · -- Second inequality: `0 ≤ sInf univ`
    -- Use `le_sInf`, showing that `0` is a lower bound of `univ`.
    apply le_sInf
    intro a ha
    -- `0` is the bottom element in `Fin n`, so `0 ≤ a` holds by `bot_le`.
    simpa using (bot_le : (0 : Fin n) ≤ a)