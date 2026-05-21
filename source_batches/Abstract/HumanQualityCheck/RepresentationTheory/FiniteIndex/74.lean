import Mathlib

universe u
/-- indToCoindAux A g a is a nonzero function on the right coset S*g, where the left side sums over
 the entire group G (essentially accumulating many values on S*g), while the right side only
 evaluates a shifted version at 1. Without additional assumptions (like some averaging operator,
 invertible coefficients, or special representations), these are generally difficult to equalize. -/
-- 75. Relation between `indToCoindAux` and convolution on the group.
lemma indToCoindAux_convolution
    {k : Type u} [CommRing k]
    {G : Type u} [Group G] [Fintype G]
    {S : Subgroup G} [DecidableRel (QuotientGroup.rightRel S)]
    (A : Rep k S) (g h : G) (a : A.V) :
    ∑ x : G, Rep.indToCoindAux A g a (x * h) =
      Rep.indToCoindAux A (g * h⁻¹) a 1 := by
  sorry
