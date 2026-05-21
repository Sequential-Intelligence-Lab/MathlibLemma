import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma Fin.exists_univ_iff {n : ℕ} {p : Fin n → Prop} :
    (∃ i : Fin n, p i) ↔ (∃ hk : {k // k < n}, p ⟨hk.1, hk.2⟩) := by
  constructor
  · -- Assume (∃ i : Fin n, p i), prove (∃ hk : {k // k < n}, p ⟨hk.1, hk.2⟩)
    rintro ⟨i, hp⟩
    refine ⟨⟨i.val, i.isLt⟩, by
      have h_eq : (⟨(⟨i.val, i.isLt⟩ : {k // k < n}).val, (⟨i.val, i.isLt⟩ : {k // k < n}).property⟩ : Fin n) = i := by
        simp [Fin.ext_iff, Subtype.val]
      have h1 : p (⟨(⟨i.val, i.isLt⟩ : {k // k < n}).val, (⟨i.val, i.isLt⟩ : {k // k < n}).property⟩ : Fin n) := by
        rw [show (⟨(⟨i.val, i.isLt⟩ : {k // k < n}).val, (⟨i.val, i.isLt⟩ : {k // k < n}).property⟩ : Fin n) = i by exact h_eq]
        exact hp
      simpa using h1
    ⟩
  · -- Assume (∃ hk : {k // k < n}, p ⟨hk.1, hk.2⟩), prove (∃ i : Fin n, p i)
    rintro ⟨hk, hp⟩
    refine ⟨⟨hk.1, hk.2⟩, by
      simpa using hp
    ⟩