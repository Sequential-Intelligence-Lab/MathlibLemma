import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


open Finset

lemma Finset.univ_fin_sigma_univ (n : ℕ) :
    (Finset.univ : Finset (Sigma fun _ : Fin n => Fin n)) =
      (Finset.univ : Finset (Fin n)).sigma (fun _ => (Finset.univ : Finset (Fin n))) := by
  ext ⟨i, j⟩
  simp [Finset.mem_univ, Finset.mem_sigma]