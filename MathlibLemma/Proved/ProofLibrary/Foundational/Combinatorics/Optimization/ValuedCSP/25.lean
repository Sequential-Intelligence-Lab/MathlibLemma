import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
theorem nsmul_sum [Semiring R] [AddCommMonoid α] [Module R α]
    (s : Finset ι) (n : ℕ) (f : ι → α) :
    n • s.sum f = s.sum (fun i => n • f i) := by 
  simp only [Finset.sum_nsmul]
