import Mathlib

/-
Brainstormed lemmas related to multiplicative characters, their interaction with units,
ring homs, quadratic characters, sums, orders, etc. All are intentionally left as `sorry`.
-/

variable {R S R' R'' M α β γ ι : Type*}

open scoped BigOperators

/-- A convenience lemma: a `MulChar` is determined by its values on units and zero
    when the domain is a `CommMonoidWithZero`. -/
lemma MulChar.ext_units_zero {R : Type*} [CommMonoidWithZero R]
    {R' : Type*} [CommMonoidWithZero R'] {χ χ' : MulChar R R'}
    (h0 : χ 0 = χ' 0)
    (hU : ∀ u : Rˣ, χ u = χ' u) :
    χ = χ' := by
  sorry

/-- If two `MulChar`s agree on `Rˣ`, then they also agree on all powers of units. -/
lemma MulChar.eq_on_powers_of_units {R : Type*} [CommMonoidWithZero R]
    {R' : Type*} [CommMonoidWithZero R'] {χ χ' : MulChar R R'}
    (h : ∀ u : Rˣ, χ u = χ' u) (u : Rˣ) (n : ℕ) :
    χ (u ^ n : Rˣ) = χ' (u ^ n : Rˣ) := by
  sorry

/-- A `MulChar` that is `1` on a generator of a cyclic group is trivial. -/
lemma MulChar.eq_one_of_eq_one_on_generator
    {R : Type*} [CommGroup R] [IsCyclic R]
    {R' : Type*} [CommMonoidWithZero R']
    (χ : MulChar R R')
    (g : R) (hg : IsCyclic.generator R = g)
    (hval : χ g = 1) :
    χ = 1 := by
  sorry

/-- A `MulChar` into an integral domain takes nonzero values on units. -/
lemma MulChar.map_unit_ne_zero
    {R : Type*} [CommMonoidWithZero R]
    {R' : Type*} [IntegralDomain R']
    (χ : MulChar R R') (u : Rˣ) :
    χ u ≠ 0 := by
  sorry

/-- A `MulChar` into an integral domain is `1` on units iff it is trivial. -/
lemma MulChar.eq_one_iff_forall_unit_eq_one
    {R : Type*} [CommMonoidWithZero R]
    {R' : Type*} [IntegralDomain R']
    (χ : MulChar R R') :
    χ = 1 ↔ ∀ u : Rˣ, χ u = 1 := by
  sorry

/-- If a `MulChar` is trivial on the powers of a unit which generates `Rˣ`, it is trivial. -/
lemma MulChar.eq_one_of_eq_one_on_powers_generator
    {R : Type*} [CommGroup R] [IsCyclic R]
    {R' : Type*} [CommMonoidWithZero R']
    (χ : MulChar R R')
    (x : R) (hx : IsCyclic.generator R = x)
    (hpow : ∀ n : ℕ, χ (x ^ n) = 1) :
    χ = 1 := by
  sorry

/-- A nontrivial `MulChar` on a finite domain takes at least two distinct nonzero values. -/
lemma MulChar.exists_two_distinct_nonzero_values
    {R : Type*} [CommMonoidWithZero R] [Fintype R]
    {R' : Type*} [IntegralDomain R'] (χ : MulChar R R')
    (hχ : χ ≠ 1) :
    ∃ a b : R, a ≠ b ∧ χ a ≠ 0 ∧ χ b ≠ 0 ∧ χ a ≠ χ b := by
  sorry

/-- Lifting a `MulChar` along an injective monoid hom. -/
noncomputable
def MulChar.compMonoidHom
    {R : Type*} [CommMonoid R]
    {S : Type*} [CommMonoid S]
    {R' : Type*} [CommMonoidWithZero R']
    (χ : MulChar S R') (f : R →* S)
    (hf : ∀ a, ¬ IsUnit (f a) → ¬ IsUnit a) :
    MulChar R R' := by
  classical
  refine
    { toFun := fun a => χ (f a)
      map_nonunit' := ?_
      map_one' := ?_
      map_mul' := ?_ }
  · sorry
  · sorry
  · sorry

/-- Restriction of a `MulChar` to a submonoid. -/
noncomputable
def MulChar.restrict
    {R : Type*} [CommMonoidWithZero R]
    (S : Subsemiring R)
    {R' : Type*} [CommMonoidWithZero R'] (χ : MulChar R R') :
    MulChar S R' := by
  classical
  refine
    { toFun := fun s => χ s
      map_nonunit' := ?_
      map_one' := ?_
      map_mul' := ?_ }
  · sorry
  · sorry
  · sorry

/-- The restriction of a `MulChar` to a subsemiring is injective as a function from `MulChar R R'`
    to `MulChar S R'`, provided the inclusion is surjective. -/
lemma MulChar.restrict_injective
    {R : Type*} [CommMonoidWithZero R]
    {S : Subsemiring R}
    {R' : Type*} [CommMonoidWithZero R']
    (hS : Function.Surjective (fun s : S => (s : R))) :
    Function.Injective (MulChar.restrict S (R' := R')) := by
  sorry

/-- The character group `MulChar R R'` is torsion when `Rˣ` is finite. -/
lemma MulChar.commGroup_isTorsion
    {R : Type*} [CommMonoid R] [Fintype Rˣ]
    {R' : Type*} [CommMonoidWithZero R'] :
    ∀ χ : MulChar R R', IsOfFinOrder χ := by
  sorry

/-- The order of a `MulChar` divides the cardinality of `Rˣ`. -/
lemma MulChar.orderOf_dvd_card_units
    {R : Type*} [CommMonoid R] [Fintype Rˣ]
    {R' : Type*} [CommMonoidWithZero R'] (χ : MulChar R R') :
    orderOf χ ∣ Fintype.card Rˣ := by
  sorry

/-- A nontrivial `MulChar` has even order if it is quadratic. -/
lemma MulChar.IsQuadratic.orderOf_even
    {R : Type*} [CommMonoid R]
    {R' : Type*} [CommRing R']
    (χ : MulChar R R') (hχ : χ.IsQuadratic) (hχ' : χ ≠ 1) :
    Even (orderOf χ) := by
  sorry

/-- A multiplicative character into a field has image contained in roots of unity
    together with zero. -/
lemma MulChar.image_subset_zero_rootsOfUnity
    {R : Type*} [CommMonoidWithZero R]
    {K : Type*} [Field K]
    (χ : MulChar R K) :
    (Set.range χ) ⊆ ({0} ∪ ⋃ n : ℕ, (IsROrC.rootsOfUnity n K)) := by
  sorry

/-- A nontrivial multiplicative character takes infinitely many distinct values on a domain with
    infinitely many units and field codomain. -/
lemma MulChar.infinite_range_of_infinite_units
    {R : Type*} [CommMonoidWithZero R] [Infinite Rˣ]
    {K : Type*} [Field K]
    (χ : MulChar R K) (hχ : χ ≠ 1) :
    (Set.infinite (Set.range χ)) := by
  sorry

/-- A multiplicative character on a domain is either zero or has no zero-divisors in its image
    among units. -/
lemma MulChar.noZeroDivisors_image_units
    {R : Type*} [CommMonoidWithZero R]
    {R' : Type*} [IntegralDomain R']
    (χ : MulChar R R') :
    ¬ (∃ u v : Rˣ, χ u * χ v = 0 ∧ χ u ≠ 0 ∧ χ v ≠ 0) := by
  sorry

/-- A multiplicative character with finite image has finite order. -/
lemma MulChar.isOfFinOrder_of_finite_range
    {R : Type*} [CommMonoid R]
    {R' : Type*} [CommMonoidWithZero R']
    (χ : MulChar R R')
    (hfin : (Set.finite (Set.range χ))) :
    IsOfFinOrder χ := by
  sorry

/-- Equality of `MulChar`s is equivalent to equality of their associated unit homs. -/
lemma MulChar.eq_iff_toUnitHom_eq
    {R : Type*} [CommMonoid R]
    {R' : Type*} [CommMonoidWithZero R']
    {χ ψ : MulChar R R'} :
    χ = ψ ↔ χ.toUnitHom = ψ.toUnitHom := by
  sorry

/-- Injectivity of `MulChar.toUnitHom` as a map from `MulChar` to `Rˣ →* R'ˣ`. -/
lemma MulChar.toUnitHom_injective
    {R : Type*} [CommMonoid R]
    {R' : Type*} [CommMonoidWithZero R'] :
    Function.Injective (MulChar.toUnitHom (R := R) (R' := R')) := by
  sorry

/-- A multiplicative character on a ring of characteristic `p` is `p`-torsion
    when the codomain is torsion-free additive. -/
lemma MulChar.pow_char_eq_one_of_torsionFree
    {R : Type*} [CommSemiring R] [CharZero R]
    {R' : Type*} [CommRing R'] [IsDomain R']
    (χ : MulChar R R') (p : ℕ) [hp : Fact p.Prime] [CharP R p] :
    χ ^ p = 1 := by
  sorry

/-- A quadratic `MulChar` on a ring of characteristic `2` is trivial on units. -/
lemma MulChar.IsQuadratic.trivial_on_units_charTwo
    {R : Type*} [CommRing R] [CharZero R]
    {R' : Type*} [CommRing R'] [CharP R' 2]
    (χ : MulChar R R') (hχ : χ.IsQuadratic) :
    ∀ u : Rˣ, χ u = 1 := by
  sorry

/-- A quadratic `MulChar` into a field has image contained in `{0,1,-1}`. -/
lemma MulChar.IsQuadratic.image_subset {R : Type*} [CommMonoid R]
    {R' : Type*} [CommRing R']
    (χ : MulChar R R') (hχ : χ.IsQuadratic) :
    χ.range ⊆ ({0,1,-1} : Set R') := by
  sorry

/-- The kernel of a multiplicative character is a submonoid. -/
def MulChar.kerSubmonoid
    {R : Type*} [CommMonoid R]
    {R' : Type*} [CommMonoidWithZero R'] (χ : MulChar R R') :
    Submonoid R := by
  refine
    { carrier := {a : R | χ a = 1}
      one_mem' := ?_
      mul_mem' := ?_ }
  · sorry
  · sorry

/-- Description of the kernel of the corresponding hom on units. -/
lemma MulChar.ker_toUnitHom
    {R : Type*} [CommMonoid R]
    {R' : Type*} [CommMonoidWithZero R']
    (χ : MulChar R R') :
    (χ.toUnitHom.ker.map (Subsemiring.valSubsemiring _)).carrier =
      {u : Rˣ | χ u = 1} := by
  sorry

/-- The preimage of `{1}` under a character is multiplicatively closed. -/
lemma MulChar.preimage_one_isMulClosed
    {R : Type*} [CommMonoid R]
    {R' : Type*} [CommMonoidWithZero R'] (χ : MulChar R R') :
    IsClosed {a : R | χ a = 1} := by
  sorry

/-- Characters separate units in a field: if characters agree on all characters,
    the units coincide. -/
lemma MulChar.separating_set_units
    {K : Type*} [Field K]
    {R' : Type*} [CommMonoidWithZero R']
    [Nontrivial (MulChar K R')]
    (x y : Kˣ)
    (h : ∀ χ : MulChar K R', χ x = χ y) :
    x = y := by
  sorry

/-- A multiplicative character that is equal to `1` on a subgroup of finite index factors
    through the quotient. -/
noncomputable
def MulChar.descend_quotient_subgroup
    {G : Type*} [CommGroup G]
    {R' : Type*} [CommMonoidWithZero R']
    (χ : MulChar G R') (H : Subgroup G)
    (hH : ∀ h : H, χ h = 1) :
    MulChar (G ⧸ H) R' := by
  classical
  refine
    { toFun := ?_
      map_nonunit' := ?_
      map_one' := ?_
      map_mul' := ?_ }
  · sorry
  · sorry
  · sorry
  · sorry

/-- Characters on a product split as a product of characters, given suitable conditions. -/
noncomputable
def MulChar.prod_equiv
    {R S : Type*} [CommMonoid R] [CommMonoid S]
    {R' : Type*} [CommMonoidWithZero R'] :
    MulChar (R × S) R' ≃ (MulChar R R' × MulChar S R') := by
  classical
  refine
    { toFun := ?_
      invFun := ?_
      left_inv := ?_
      right_inv := ?_ }
  · sorry
  · sorry
  · sorry
  · sorry

/-- A `MulChar` of a product is trivial iff both components are trivial. -/
lemma MulChar.trivial_of_prod_trivial
    {R S : Type*} [CommMonoid R] [CommMonoid S]
    {R' : Type*} [CommMonoidWithZero R']
    (χ : MulChar (R × S) R') :
    χ = 1 ↔
      (MulChar.prod_equiv (R := R) (S := S) (R' := R') χ).1 = 1 ∧
      (MulChar.prod_equiv (R := R) (S := S) (R' := R') χ).2 = 1 := by
  sorry

/-- If `χ` is a character on `R × S`, its restriction to either factor has order dividing
    the order of `χ`. -/
lemma MulChar.orderOf_fst_divides
    {R S : Type*} [CommMonoid R] [CommMonoid S]
    {R' : Type*} [CommMonoidWithZero R']
    (χ : MulChar (R × S) R') :
    orderOf ((MulChar.prod_equiv (R := R) (S := S) (R' := R') χ).1) ∣ orderOf χ := by
  sorry

/-- A multiplicative character into a field is zero or injective on units. -/
lemma MulChar.zero_or_injective_on_units
    {R : Type*} [CommMonoidWithZero R]
    {K : Type*} [Field K]
    (χ : MulChar R K) :
    (∀ u : Rˣ, χ u = 0) ∨ Function.Injective (fun u : Rˣ => χ u) := by
  sorry

/-- The sum over the unit group of a nontrivial `MulChar` is zero. -/
lemma MulChar.sum_units_eq_zero_of_ne_one
    {R : Type*} [CommMonoidWithZero R] [Fintype Rˣ]
    {R' : Type*} [CommRing R'] [IsDomain R']
    (χ : MulChar R R') (hχ : χ ≠ 1) :
    ∑ u : Rˣ, χ u = 0 := by
  sorry

/-- The sum of the trivial `MulChar` over units equals the cardinality. -/
lemma MulChar.sum_units_one_eq_card
    {R : Type*} [CommMonoidWithZero R] [Fintype Rˣ]
    {R' : Type*} [CommRing R'] :
    (∑ u : Rˣ, (1 : MulChar R R') u) = Fintype.card Rˣ := by
  sorry

/-- If two nontrivial characters differ by a quadratic character, they have the same kernel. -/
lemma MulChar.ker_eq_of_mul_quadratic
    {R : Type*} [CommMonoid R]
    {R' : Type*} [CommRing R'] [IsDomain R']
    (χ ψ : MulChar R R')
    (η : MulChar R R') (hη : η.IsQuadratic)
    (h : χ = ψ * η) :
    {a : R | χ a = 1} = {a : R | ψ a = 1} := by
  sorry

/-- A quadratic character squared is trivial on all of `R`, not only on units. -/
lemma MulChar.IsQuadratic.sq_eq_one_on_all
    {R : Type*} [CommMonoidWithZero R]
    {R' : Type*} [CommRing R']
    (χ : MulChar R R') (hχ : χ.IsQuadratic) :
    ∀ a : R, (χ a)^2 = 1 ∨ χ a = 0 := by
  sorry

/-- Two quadratic characters with the same kernel coincide when the codomain is an integral
    domain of characteristic not `2`. -/
lemma MulChar.IsQuadratic.eq_of_ker_eq
    {R : Type*} [CommMonoid R]
    {R' : Type*} [CommRing R'] [IsDomain R']
    [Nontrivial R'] (hchar : ringChar R' ≠ 2)
    (χ ψ : MulChar R R') (hχ : χ.IsQuadratic) (hψ : ψ.IsQuadratic)
    (hk : {a : R | χ a = 1} = {a : R | ψ a = 1}) :
    χ = ψ := by
  sorry

/-- The pullback of a multiplicative character along a surjective monoid hom is determined by
    the original character. -/
lemma MulChar.compMonoidHom_eq_iff
    {R : Type*} [CommMonoid R]
    {S : Type*} [CommMonoid S]
    {R' : Type*} [CommMonoidWithZero R']
    {f : R →* S} (hf : Function.Surjective f)
    {χ χ' : MulChar S R'} :
    (MulChar.compMonoidHom χ f ?_) = (MulChar.compMonoidHom χ' f ?_) ↔ χ = χ' := by
  -- placeholder for hf on nonunits
  all_goals sorry

/-- A nontrivial multiplicative character on a finite field is nontrivial on the prime field. -/
lemma MulChar.ne_one_on_primeField
    {K : Type*} [Field K] [Fintype K]
    {R' : Type*} [CommRing R'] [IsDomain R']
    (χ : MulChar K R') (hχ : χ ≠ 1) :
    ∃ a : (ZMod (ringChar K)), χ (algebraMap _ K a) ≠ 1 := by
  sorry

/-- A multiplicative character on a finite field is completely determined by its value on a
    multiplicative generator. -/
lemma MulChar.ext_on_finiteField_by_generator
    {K : Type*} [Field K] [Fintype K]
    {R' : Type*} [CommMonoidWithZero R']
    (g : K) (hg : g ≠ 0) (hgen : ∀ x ≠ 0, ∃ n : ℕ, x = g ^ n)
    {χ ψ : MulChar K R'}
    (h : χ g = ψ g) :
    χ = ψ := by
  sorry

/-- The product of all values of a nontrivial character over a finite field is `0`. -/
lemma MulChar.prod_eq_zero_of_ne_one
    {K : Type*} [Field K] [Fintype K]
    {R' : Type*} [CommRing R'] [IsDomain R']
    (χ : MulChar K R') (hχ : χ ≠ 1) :
    ∏ a : K, χ a = 0 := by
  sorry

/-- Character sum over nonzero elements of a field for a nontrivial character is zero. -/
lemma MulChar.sum_nonzero_eq_zero_of_ne_one
    {K : Type*} [Field K] [Fintype K]
    {R' : Type*} [CommRing R'] [IsDomain R']
    (χ : MulChar K R') (hχ : χ ≠ 1) :
    ∑ a : {x : K // x ≠ 0}, χ a = 0 := by
  sorry

/-- Restricting a nontrivial character on a field to nonzero elements remains nontrivial. -/
lemma MulChar.ne_one_on_subtype_ne_zero
    {K : Type*} [Field K] [Fintype K]
    {R' : Type*} [CommRing R'] [IsDomain R']
    (χ : MulChar K R') (hχ : χ ≠ 1) :
    ∃ a : {x : K // x ≠ 0}, χ a ≠ 1 := by
  sorry

/-- A nontrivial multiplicative character to a field has image contained in the
    multiplicative roots of unity. -/
lemma MulChar.image_subset_rootsOfUnity
    {R : Type*} [CommMonoidWithZero R]
    {K : Type*} [Field K]
    (χ : MulChar R K) (hχ : χ ≠ 1) :
    ∃ n : ℕ, 0 < n ∧
      (χ.range ⊆ {x : K | x = 0 ∨ x ∈ (rootsOfUnity n K).map (Units.map _)}) := by
  sorry

/-- A multiplicative character with finite order has image contained in the corresponding
    group of roots of unity plus zero. -/
lemma MulChar.image_subset_rootsOfUnity_of_isOfFinOrder
    {R : Type*} [CommMonoid R]
    {K : Type*} [Field K]
    (χ : MulChar R K) [IsOfFinOrder χ] :
    (Set.range χ) ⊆ {0} ∪ (⋃ n : ℕ, (rootsOfUnity n K)) := by
  sorry

/-- The evaluation of a multiplicative character at a unit depends only on the value of its
    unit hom. -/
lemma MulChar.toUnitHom_apply_eq
    {R : Type*} [CommMonoid R]
    {R' : Type*} [CommMonoidWithZero R'] (χ : MulChar R R') (u : Rˣ) :
    χ u = χ.toUnitHom u := by
  sorry

/-- If the composition of a character with a ring hom is trivial, the original character
    takes values in the kernel of that hom plus zero. -/
lemma MulChar.ringHomComp_trivial_image
    {R : Type*} [CommMonoid R]
    {R' : Type*} [CommRing R']
    {R'' : Type*} [CommRing R'']
    (χ : MulChar R R') (f : R' →+* R'')
    (h : χ.ringHomComp f = 1) :
    ∀ a : R, χ a = 0 ∨ χ a ∈ Ideal.comap f ⊥ := by
  sorry

/-- A character is uniquely determined by its composition with an injective ring hom. -/
lemma MulChar.ringHomComp_injective'
    {R : Type*} [CommMonoid R]
    {R' : Type*} [CommRing R'] {R'' : Type*} [CommRing R'']
    {f : R' →+* R''} (hf : Function.Injective f) :
    Function.Injective fun (χ : MulChar R R') => χ.ringHomComp f := by
  sorry

/-- If `χ` has order `2`, then it is quadratic. -/
lemma MulChar.isQuadratic_of_orderOf_two
    {R : Type*} [CommMonoid R]
    {R' : Type*} [CommRing R']
    (χ : MulChar R R') (h : orderOf χ = 2) :
    χ.IsQuadratic := by
  sorry

/-- If `χ` is quadratic and not trivial, then its order is exactly 2. -/
lemma MulChar.orderOf_eq_two_of_isQuadratic_ne_one
    {R : Type*} [CommMonoid R]
    {R' : Type*} [CommRing R']
    (χ : MulChar R R') (hχ : χ.IsQuadratic) (hχ' : χ ≠ 1) :
    orderOf χ = 2 := by
  sorry

/-- Quadratic characters form a subgroup of the character group. -/
def MulChar.quadraticSubgroup
    {R : Type*} [CommMonoid R]
    {R' : Type*} [CommRing R'] :
    Subgroup (MulChar R R') := by
  classical
  refine
    { carrier := {χ : MulChar R R' | χ.IsQuadratic}
      one_mem' := ?_
      mul_mem' := ?_
      inv_mem' := ?_ }
  · sorry
  · sorry
  · sorry

/-- Postcomposition with a ring hom sends quadratic characters to quadratic characters and
    thus restricts to a group hom between quadratic subgroups. -/
noncomputable
def MulChar.quadraticSubgroup_ringHomComp
    {R : Type*} [CommMonoid R]
    {R' : Type*} [CommRing R'] {R'' : Type*} [CommRing R'']
    (f : R' →+* R'') :
    (MulChar.quadraticSubgroup (R := R) (R' := R')) →*
      (MulChar.quadraticSubgroup (R := R) (R' := R'')) := by
  classical
  refine
    { toFun := ?_
      map_one' := ?_
      map_mul' := ?_ }
  · sorry
  · sorry
  · sorry

/-- For a fixed domain and codomain, the set of all multiplicative characters is closed under
    pointwise multiplication and inversion. -/
lemma MulChar.isClosedUnder_mul_inv
    {R : Type*} [CommMonoid R]
    {R' : Type*} [CommMonoidWithZero R'] :
    (∀ χ ψ : MulChar R R', ∃ ζ, ζ = χ * ψ) ∧
    (∀ χ : MulChar R R', ∃ ζ, ζ = χ⁻¹) := by
  sorry

/-- The support of a multiplicative character is multiplicatively closed. -/
lemma MulChar.support_isMulClosed
    {R : Type*} [CommMonoid R]
    {R' : Type*} [CommMonoidWithZero R'] (χ : MulChar R R') :
    IsClosed {a : R | χ a ≠ 0} := by
  sorry

/-- The support of a quadratic character is stable under inversion. -/
lemma MulChar.IsQuadratic.support_inv_closed
    {R : Type*} [CommGroup R]
    {R' : Type*} [CommRing R']
    (χ : MulChar R R') (hχ : χ.IsQuadratic) :
    ∀ a, χ a ≠ 0 → χ a⁻¹ ≠ 0 := by
  sorry

/-- The image of a nontrivial quadratic character contains `-1`. -/
lemma MulChar.IsQuadratic.image_neg_one
    {R : Type*} [CommMonoid R]
    {R' : Type*} [CommRing R'] [Nontrivial R']
    (χ : MulChar R R') (hχ : χ.IsQuadratic) (hχ' : χ ≠ 1) :
    -1 ∈ χ.range := by
  sorry

/-- If a character is trivial on the image of a submonoid hom, it factors through the quotient. -/
noncomputable
def MulChar.factor_through_quotient
    {R : Type*} [CommMonoid R] {S : Type*} [CommMonoid S]
    (f : R →* S) (χ : MulChar S R')
    (h : ∀ r, χ (f r) = 1) :
    MulChar (S ⧸ f.range) R' := by
  classical
  refine
    { toFun := ?_
      map_nonunit' := ?_
      map_one' := ?_
      map_mul' := ?_ }
  · sorry
  · sorry
  · sorry
  · sorry

/-- If a `MulChar` vanishes on a subgroup of finite index, then it is trivial. -/
lemma MulChar.eq_one_of_vanish_on_subgroup
    {G : Type*} [CommGroup G]
    {R' : Type*} [CommRing R']
    (χ : MulChar G R') (H : Subgroup G)
    [Fintype (G ⧸ H)]
    (hH : ∀ h : H, χ h = 0) :
    χ = 1 := by
  sorry

/-- The map from characters to their kernels is not injective, but equal
    kernels for quadratic characters can force equality under mild hypotheses. -/
lemma MulChar.IsQuadratic.eq_of_ker_eq'
    {R : Type*} [CommMonoid R]
    {R' : Type*} [CommRing R'] [IsDomain R']
    (χ ψ : MulChar R R') (hχ : χ.IsQuadratic) (hψ : ψ.IsQuadratic)
    (hker : {a : R | χ a = 0} = {a : R | ψ a = 0}) :
    χ = ψ := by
  sorry

/-- If two characters coincide on a generating set, they are equal. -/
lemma MulChar.eq_of_eq_on_generatingSet
    {R : Type*} [CommMonoid R]
    {R' : Type*} [CommMonoidWithZero R']
    (χ ψ : MulChar R R')
    (S : Set R) (hS : Subsemiring.closure S = ⊤)
    (h : ∀ s ∈ S, χ s = ψ s) :
    χ = ψ := by
  sorry

/-- For characters into an integral domain, the set of elements sent to `1` is a submonoid. -/
lemma MulChar.preimage_one_submonoid
    {R : Type*} [CommMonoid R] {R' : Type*} [IntegralDomain R']
    (χ : MulChar R R') :
    ∀ a b, χ a = 1 → χ b = 1 → χ (a * b) = 1 := by
  sorry

/-- A nontrivial character has nontrivial restriction to any subgroup that is not contained
    in its kernel. -/
lemma MulChar.ne_one_on_subgroup
    {G : Type*} [CommGroup G]
    {R' : Type*} [CommRing R']
    (χ : MulChar G R') (H : Subgroup G)
    (hχ : χ ≠ 1)
    (hH : ∃ g : H, χ g ≠ 1) :
    (MulChar.restrict (S := H.toSubsemiring) χ) ≠ 1 := by
  sorry