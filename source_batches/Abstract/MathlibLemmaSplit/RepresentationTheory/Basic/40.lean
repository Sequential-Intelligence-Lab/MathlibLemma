import Mathlib


/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/
-- 41. Compatibility of `finsupp` representation with support
lemma Representation.finsupp_support_invariant
    {k G α A : Type*} [CommSemiring k] [Monoid G]
    [AddCommMonoid A] [Module k A]
    (ρ : Representation k G A) :
    ∀ g (f : α →₀ A),
      (ρ.finsupp α g f).support = f.support := by
  sorry
