import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Finset.univ_fin_sigma_univ (n : ℕ) :
    (Finset.univ : Finset (Sigma fun _ : Fin n => Fin n)) =
      (Finset.univ : Finset (Fin n)).sigma (fun _ => (Finset.univ : Finset (Fin n))) := by
  have h_main : (Finset.univ : Finset (Sigma fun _ : Fin n => Fin n)) =
      (Finset.univ : Finset (Fin n)).sigma (fun _ => (Finset.univ : Finset (Fin n))) := by
    apply Finset.ext
    intro ⟨i, j⟩
    simp [Finset.mem_sigma, Finset.mem_univ]
    <;>
    (try decide) <;>
    (try aesop) <;>
    (try simp_all [Fin.ext_iff]) <;>
    (try omega)
  
  apply h_main