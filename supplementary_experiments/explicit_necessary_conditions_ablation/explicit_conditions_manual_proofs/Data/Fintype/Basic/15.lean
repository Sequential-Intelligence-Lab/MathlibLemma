import Mathlib

lemma finset_univ_fin_sigma_univ (n : ℕ) :
    (Finset.univ : Finset (Sigma fun _ : Fin n => Fin n)) =
      (Finset.univ : Finset (Fin n)).sigma fun _ => (Finset.univ : Finset (Fin n)) := by
  ext x
  simp
