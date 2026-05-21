import Mathlib

-- 5. Injectivity of `indToCoindAux` as a map into functions on a right coset.
lemma indToCoindAux_restrict_injective
    {k G : Type*} [CommRing k] [Group G] {S : Subgroup G}
    [DecidableRel (QuotientGroup.rightRel S)]
    (A : Rep k S) (g : G) :
    Function.Injective fun a : A =>
      fun s : S => Rep.indToCoindAux A g a (s * g) := by
  sorry
