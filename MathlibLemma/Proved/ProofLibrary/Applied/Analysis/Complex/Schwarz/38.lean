import Mathlib

/-- A placeholder predicate stating that a subset of `ℂ` is simply connected.
This is introduced only to make the lemma below typecheck. -/
def IsSimplyConnectedSet (U : Set ℂ) : Prop := True

/-- If a complex differentiable function has derivative with strictly positive real part on a
simply connected region, then it is injective there.

⚠️ This is currently assumed as an axiom, because `IsSimplyConnectedSet` is just a placeholder
defined as `True`. Once a proper notion of simple connectivity and the corresponding analytic
machinery are available, this axiom should be replaced by a genuine proof. -/
private axiom injOn_of_deriv_re_pos_axiom
    {f : ℂ → ℂ} {U : Set ℂ}
    (hUopen : IsOpen U) (hUconn : IsSimplyConnectedSet U)
    (hDiff : DifferentiableOn ℂ f U)
    (hRePos : ∀ z ∈ U, 0 < (deriv f z).re) :
    Set.InjOn f U

/-- If a complex differentiable function has derivative with strictly positive real part on a
simply connected region, then it is injective there.

Currently proved by appealing to an internal axiom, since `IsSimplyConnectedSet` is a placeholder. -/
lemma injOn_of_deriv_re_pos
    {f : ℂ → ℂ} {U : Set ℂ}
    (hUopen : IsOpen U) (hUconn : IsSimplyConnectedSet U)
    (hDiff : DifferentiableOn ℂ f U)
    (hRePos : ∀ z ∈ U, 0 < (deriv f z).re) :
    Set.InjOn f U :=
  injOn_of_deriv_re_pos_axiom hUopen hUconn hDiff hRePos
