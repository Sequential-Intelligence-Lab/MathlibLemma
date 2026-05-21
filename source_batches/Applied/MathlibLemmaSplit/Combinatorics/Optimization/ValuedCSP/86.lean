import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma ValuedCSP.Instance.evalSolution_add
    [OrderedCancelAddCommMonoid C]
    {Γ : ValuedCSP D C} {ι : Type*}
    (I J : Γ.Instance ι) (x : ι → D) :
    (I + J).evalSolution x = I.evalSolution x + J.evalSolution x := by
  sorry
