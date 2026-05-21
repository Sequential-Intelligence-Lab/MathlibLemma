import Mathlib

lemma Finset.univ_fin_sigma_univ (n : ℕ) :
    (Finset.univ : Finset (Sigma fun _ : Fin n => Fin n)) =
      (Finset.univ : Finset (Fin n)).bind
        (fun i => (Finset.univ : Finset (Fin n)).map
          ⟨fun j => ⟨i, j⟩, by intro x y h; cases x; cases y; cases h; rfl⟩) := by
  sorry
