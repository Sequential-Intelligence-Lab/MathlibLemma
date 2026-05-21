import Mathlib

lemma Finset.univ_image_val_fin {n : ℕ} :
    (Finset.univ : Finset (Fin n)).image (fun i : Fin n => (i : ℕ)) =
      Finset.range n := by
  ext x
  simp only [Finset.mem_image, Finset.mem_univ, true_and, Finset.mem_range]
  constructor
  · rintro ⟨a, rfl⟩
    exact a.2
  · intro hx
    exact ⟨⟨x, hx⟩, rfl⟩
