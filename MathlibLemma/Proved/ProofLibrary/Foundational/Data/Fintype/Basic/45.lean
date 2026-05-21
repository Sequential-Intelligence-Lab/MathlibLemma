import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Finset.univ_image_val_fin {n : ℕ} :
    (Finset.univ : Finset (Fin n)).image (fun i : Fin n => (i : ℕ)) =
      Finset.range n := by
  have h_main : (Finset.univ : Finset (Fin n)).image (fun i : Fin n => (i : ℕ)) = Finset.range n := by
    apply Finset.ext
    intro k
    simp only [Finset.mem_image, Finset.mem_range, Finset.mem_univ, true_and]
    constructor
    · -- Prove the forward direction: if k is in the image, then k < n
      intro h
      rcases h with ⟨⟨i, hi⟩, _, rfl⟩
      -- Since i is a Fin n, we have i < n, and (i : ℕ) = i, so k = i < n
      omega
    · -- Prove the backward direction: if k < n, then k is in the image
      intro h
      -- For k < n, we can take i = ⟨k, h⟩, then (i : ℕ) = k
      refine' ⟨⟨k, h⟩, _⟩
      <;> simp [h]
      <;> rfl
  -- The main statement follows directly from h_main
  exact h_main
