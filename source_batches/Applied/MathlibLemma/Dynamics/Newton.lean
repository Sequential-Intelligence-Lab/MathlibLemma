import Mathlib

/-- If two polynomials have the same derivative and agree at a point, then their Newton maps
coincide at that point. -/
lemma Polynomial.newtonMap_eq_newtonMap_of_derivative_eq_aeval_eq
    {R S : Type*} [CommRing R] [CommRing S] [Algebra R S]
    {P Q : R[X]} {x : S}
    (hderiv : Polynomial.derivative P = Polynomial.derivative Q)
    (hval : aeval x P = aeval x Q) :
    P.newtonMap x = Q.newtonMap x := by
  sorry

/-- Newton map commutes with algebra equivalences on the target algebra. -/
lemma Polynomial.newtonMap_conj_by_algEquiv
    {R S T : Type*} [CommRing R] [CommRing S] [CommRing T]
    [Algebra R S] [Algebra R T]
    (P : R[X]) (e : S ≃ₐ[R] T) (x : S) :
    e (P.newtonMap x) = P.newtonMap (e x) := by
  sorry

/-- Newton map is equivariant with respect to restriction of scalars along an algebra hom. -/
lemma Polynomial.newtonMap_comp_AlgHom_apply
    {R S T : Type*} [CommRing R] [CommRing S] [CommRing T]
    [Algebra R S] [Algebra R T] [Algebra S T]
    (P : R[X]) (f : S →ₐ[R] T) (x : S) :
    f (P.newtonMap x) = (P.map (algebraMap R T)).newtonMap (f x) := by
  sorry

/-- Newton map for the mapped polynomial over a target algebra identifies with Newton map
for the base polynomial and the structure map. -/
lemma Polynomial.newtonMap_map_algebraMap
    {R S : Type*} [CommRing R] [CommRing S] [Algebra R S]
    (P : R[X]) (x : R) :
    (P.map (algebraMap R S)).newtonMap (algebraMap R S x) =
      algebraMap R S (P.newtonMap x) := by
  sorry

/-- Newton map of a scalar multiple of a polynomial can be expressed in terms of the original
Newton map, when the scalar is a unit in the target algebra. -/
lemma Polynomial.newtonMap_C_mul
    {R S : Type*} [CommRing R] [CommRing S] [Algebra R S]
    (a : R) (P : R[X]) (x : S)
    (ha : IsUnit (algebraMap R S a)) :
    (Polynomial.C a * P).newtonMap x =
      P.newtonMap x - (Ring.inverse (aeval x (Polynomial.C a * Polynomial.derivative P))
        - Ring.inverse (aeval x (Polynomial.derivative P))) * aeval x P := by
  sorry

/-- Newton map on a constant polynomial is the identity map. -/
lemma Polynomial.newtonMap_C (R S : Type*) [CommRing R] [CommRing S] [Algebra R S]
    (c : R) (x : S) :
    (Polynomial.C c : R[X]).newtonMap x = x := by
  sorry

/-- Newton map on the zero polynomial is the identity map. -/
lemma Polynomial.newtonMap_zero
    {R S : Type*} [CommRing R] [CommRing S] [Algebra R S] (x : S) :
    (0 : R[X]).newtonMap x = x := by
  sorry

/-- Newton map on a linear polynomial `X - a` with invertible derivative is the constant map
to the root. -/
lemma Polynomial.newtonMap_X_sub_C
    {R S : Type*} [CommRing R] [Field S] [Algebra R S]
    (a : R) (x : S) :
    (Polynomial.X - Polynomial.C a).newtonMap x =
      algebraMap R S a := by
  sorry

/-- If `P` has degree at least 1 then its derivative is nonzero, hence the Newton map is
genuinely rational on a dense subset. -/
lemma Polynomial.derivative_ne_zero_of_degree_pos
    {R : Type*} [IntegralDomain R] {P : R[X]}
    (hdeg : 0 < P.degree) :
    Polynomial.derivative P ≠ 0 := by
  sorry

/-- If `P` splits completely and all roots are simple, then the derivative does not vanish
at any root. -/
lemma Polynomial.aeval_derivative_ne_zero_of_simple_roots
    {R S : Type*} [Field R] [Field S] [Algebra R S]
    {P : R[X]} {x : S}
    (hx : aeval x P = 0)
    (hsep : P.Separable) :
    aeval x (Polynomial.derivative P) ≠ 0 := by
  sorry

/-- Under separability, the Newton map has no stationary points away from the roots. -/
lemma Polynomial.newtonMap_ne_fixed_of_not_root
    {R S : Type*} [Field R] [Field S] [Algebra R S]
    {P : R[X]} {x : S}
    (hsep : P.Separable)
    (hx : aeval x P ≠ 0) :
    P.newtonMap x ≠ x := by
  sorry

/-- If `P` has only simple roots and `P(x)` is nilpotent, then `aeval x (derivative P)` is a unit
in any reduced algebra. -/
lemma Polynomial.isUnit_aeval_derivative_of_nilpotent_value_simple_roots
    {R S : Type*} [Field R] [CommRing S] [IsReduced S] [Algebra R S]
    {P : R[X]} {x : S}
    (hsep : P.Separable)
    (h : IsNilpotent (aeval x P)) :
    IsUnit (aeval x (Polynomial.derivative P)) := by
  sorry

/-- Newton iteration stabilizes at a root in a reduced algebra. -/
lemma Polynomial.iterate_newtonMap_eventually_constant_at_root
    {R S : Type*} [CommRing R] [IsReduced S] [CommRing S] [Algebra R S]
    (P : R[X]) {r : S}
    (hr : aeval r P = 0)
    (hu : IsUnit (aeval r (Polynomial.derivative P))) :
    ∀ᶠ n in Filter.atTop, P.newtonMap^[n] r = r := by
  sorry

/-- Under completeness and a smallness condition on the derivative, Newton iteration converges
to a root in a nonarchimedean normed ring. -/
lemma Polynomial.tendsto_iterate_newtonMap
    {R : Type*} [NontriviallyNormedField R] [CompleteSpace R]
    (P : R[X]) {x₀ r : R}
    (hr : aeval r P = 0)
    (hderiv : IsUnit (aeval r (Polynomial.derivative P)))
    (hsmall : ‖aeval x₀ P‖ ≤ ‖aeval x₀ (Polynomial.derivative P)‖^2) :
    Filter.Tendsto (fun n ↦ P.newtonMap^[n] x₀) Filter.atTop (Filter.pure r) := by
  sorry

/-- If the Newton map has two distinct fixed points and the derivative is a unit at both, then
the polynomial has at least two distinct roots. -/
lemma Polynomial.exists_two_distinct_roots_of_two_fixedPoints_newtonMap
    {R S : Type*} [Field R] [CommRing S] [Algebra R S]
    {P : R[X]} {x y : S}
    (hx : IsFixedPt P.newtonMap x)
    (hy : IsFixedPt P.newtonMap y)
    (hxy : x ≠ y)
    (hx' : IsUnit (aeval x (Polynomial.derivative P)))
    (hy' : IsUnit (aeval y (Polynomial.derivative P))) :
    ∃ r₁ r₂ : S, r₁ ≠ r₂ ∧ aeval r₁ P = 0 ∧ aeval r₂ P = 0 := by
  sorry

/-- Newton map preserves algebraic elements over the base ring. -/
lemma Polynomial.algebraic_newtonMap
    {R S : Type*} [CommRing R] [Field S] [Algebra R S]
    (P : R[X]) {x : S}
    (hx : Algebra.IsAlgebraic R x) :
    Algebra.IsAlgebraic R (P.newtonMap x) := by
  sorry

/-- Over a field, if `x` is algebraic and `P(x)` is nilpotent, then all Newton iterates are
algebraic. -/
lemma Polynomial.algebraic_iterate_newtonMap_of_aeval_isNilpotent
    {K : Type*} [Field K]
    (P : K[X]) {x : AlgebraicClosure K}
    (hx : Algebra.IsAlgebraic K x)
    (hnil : IsNilpotent (aeval x P)) :
    ∀ n, Algebra.IsAlgebraic K (P.newtonMap^[n] x) := by
  sorry

/-- For a quadratic polynomial over a characteristic not 2 field, the Newton map is conjugate to
the squaring map on the projective line. -/
lemma Polynomial.newtonMap_quadratic_conjugate_to_square
    {K : Type*} [Field K] [CharZero K]
    (a b c : K) (hdisc : b^2 - 4 * a * c ≠ 0) :
    ∃ φ : PGL2 K, ∀ x, φ.map_affine (Polynomial.newtonMap (Polynomial.C a * Polynomial.X^2 +
      Polynomial.C b * Polynomial.X + Polynomial.C c) x) =
      (φ.map_affine x)^2 := by
  sorry

/-- A polynomial and its derivative generate the unit ideal if and only if the Newton map is
defined everywhere as a rational map. -/
lemma Polynomial.ideal_span_P_derivative_eq_top_iff
    {R : Type*} [CommRing R] (P : R[X]) :
    Ideal.span {aeval Polynomial.X P, aeval Polynomial.X (Polynomial.derivative P)} = ⊤ ↔
      ∀ (S : Type*) [CommRing S] [Algebra R S] (x : S),
        IsUnit (aeval x (Polynomial.derivative P)) ∨ aeval x P = 0 := by
  sorry

/-- If `P` and `Q` have the same Newton map on a Zariski-dense subset of an integral domain
then they have the same derivative. -/
lemma Polynomial.derivative_eq_of_newtonMap_eq_on_dense
    {R : Type*} [IntegralDomain R]
    (P Q : R[X])
    (S : Set R) (hS : IsClosed (algebraicClosure R) S) (h_dense : Closure S = ⊤)
    (hPQ : ∀ x ∈ S, P.newtonMap (algebraMap R (FractionRing R) x) =
        Q.newtonMap (algebraMap R (FractionRing R) x)) :
    Polynomial.derivative P = Polynomial.derivative Q := by
  sorry

/-- Over a field, the Newton map for a monic polynomial has degree at most the square of the degree
of the polynomial as a rational map on the affine line. -/
lemma Polynomial.degree_newtonMap_le
    {K : Type*} [Field K] {P : K[X]}
    (hmonic : P.Monic) :
    (Polynomial.degree (P * Polynomial.derivative P) : WithTop ℕ) ≤
      (2 * P.natDegree : ℕ) := by
  sorry

/-- If the derivative has nilpotent evaluation at some point, then the Newton map is equal to
the identity map after sufficiently many iterations. -/
lemma Polynomial.iterate_newtonMap_eq_id_of_aeval_derivative_nilpotent
    {R S : Type*} [CommRing R] [CommRing S] [Algebra R S]
    (P : R[X]) {x : S}
    (h : IsNilpotent (aeval x (Polynomial.derivative P))) :
    ∃ n, P.newtonMap^[n] x = x := by
  sorry

/-- If `P(x)` is nilpotent and the derivative is nilpotent at `x`, then some iterate of the Newton
map sends `x` to a genuine root. -/
lemma Polynomial.eventually_root_under_newton_of_aeval_and_derivative_nilpotent
    {R S : Type*} [CommRing R] [CommRing S] [Algebra R S]
    (P : R[X]) {x : S}
    (hP : IsNilpotent (aeval x P))
    (hderiv : IsNilpotent (aeval x (Polynomial.derivative P))) :
    ∃ n, aeval (P.newtonMap^[n] x) P = 0 := by
  sorry

/-- If `P` has all coefficients in the Jacobson radical of `R`, then the Newton map of `P` is the
identity map on any reduced `R`-algebra. -/
lemma Polynomial.newtonMap_eq_id_of_coeff_mem_Jacobson
    {R S : Type*} [CommRing R] [IsReduced S] [CommRing S] [Algebra R S]
    (P : R[X])
    (hcoeff : ∀ i, P.coeff i ∈ Ideal.jacobson (⊥ : Ideal R)) :
    ∀ x : S, P.newtonMap x = x := by
  sorry

/-- For a polynomial over a field, the Newton map is a birational self-map of the affine line
whenever the derivative is nonzero. -/
lemma Polynomial.newtonMap_birational
    {K : Type*} [Field K] (P : K[X])
    (hderiv : Polynomial.derivative P ≠ 0) :
    ∃ (φ ψ : K[X]) (hφψ : φ.comp ψ = Polynomial.X) (hψφ : ψ.comp φ = Polynomial.X),
      ∀ x, P.newtonMap x = (aeval x φ) := by
  sorry

/-- Newton map is compatible with polynomial composition in a controlled way. -/
lemma Polynomial.newtonMap_comp
    {R S : Type*} [CommRing R] [CommRing S] [Algebra R S]
    (P Q : R[X]) (x : S) :
    (P.comp Q).newtonMap x =
      x - (Ring.inverse (aeval x (Polynomial.derivative (P.comp Q))))
          * aeval x (P.comp Q) := by
  sorry

/-- If `Q` has zero derivative, then the Newton map of `P.comp Q` can be expressed in terms of
`Q` and the Newton map of `P`. -/
lemma Polynomial.newtonMap_comp_of_derivative_Q_zero
    {R S : Type*} [CommRing R] [CommRing S] [Algebra R S]
    (P Q : R[X]) (x : S)
    (hQ : Polynomial.derivative Q = 0) :
    (P.comp Q).newtonMap x =
      x - (Ring.inverse (aeval x (Polynomial.derivative P) * aeval x (Polynomial.derivative Q)))
          * aeval x (P.comp Q) := by
  sorry

/-- Characterization of points where the Newton map is locally constant in terms of higher order
derivatives. -/
lemma Polynomial.newtonMap_locally_constant_of_high_derivatives_zero
    {K : Type*} [Field K] (P : K[X]) {x : K}
    (h1 : aeval x P = 0)
    (h2 : aeval x (Polynomial.derivative P) = 0)
    (hn : ∀ n ≥ 2, aeval x (Polynomial.derivative^[n] P) = 0) :
    ∃ s : Set K, x ∈ s ∧ IsOpen s ∧ ∀ y ∈ s, P.newtonMap y = x := by
  sorry

/-- A generalized Hensel-type lemma from the Newton iteration formulation:
if the Newton iteration is eventually constant in a complete separated algebra,
then its limit is a root. -/
lemma Polynomial.root_of_tendsto_iterate_newtonMap
    {R : Type*} [CommRing R]
    {S : Type*} [Semiring S] [TopologicalSpace S] [T1Space S]
    [Algebra R S] [CompleteSpace S] [SeparatedSpace S]
    (P : R[X]) {x : S}
    (hx : Filter.Tendsto (fun n ↦ P.newtonMap^[n] x) Filter.atTop (Filter.pure x)) :
    aeval x P = 0 ∨ ¬ IsUnit (aeval x (Polynomial.derivative P)) := by
  sorry

/-- If Newton iteration starting at `x` for a polynomial `P` over a field stays in a finite set,
then some iterate is periodic. -/
lemma Polynomial.newtonMap_iterate_finite_orbit_periodic
    {K : Type*} [Field K] (P : K[X]) (x : K)
    (hfin : (SetLike.range fun n : ℕ ↦ P.newtonMap^[n] x).Finite) :
    ∃ m n, m < n ∧ P.newtonMap^[m] x = P.newtonMap^[n] x := by
  sorry

/-- A periodic point of the Newton map is either a root or lies at a point where the derivative
is not invertible at some iterate. -/
lemma Polynomial.periodicPt_newtonMap_root_or_singular
    {R S : Type*} [Field R] [CommRing S] [Algebra R S]
    (P : R[X]) {x : S} {n : ℕ}
    (hper : IsPeriodicPt P.newtonMap x n) :
    aeval (P.newtonMap^[n] x) P = 0 ∨
      ¬ IsUnit (aeval (P.newtonMap^[n] x) (Polynomial.derivative P)) := by
  sorry

/-- If the Newton map is injective on an open subset of a field, then the polynomial has simple
roots on that subset. -/
lemma Polynomial.simple_roots_of_newtonMap_injective_on_open
    {K : Type*} [Field K]
    (P : K[X]) (U : Set K) (hU : IsOpen U)
    (hinj : Set.InjOn P.newtonMap U) :
    ∀ x ∈ U, aeval x P = 0 → aeval x (Polynomial.derivative P) ≠ 0 := by
  sorry

/-- If `P` divides the difference of two iterates of the Newton map composition, then the iterates
have the same fixed points. -/
lemma Polynomial.fixedPoints_newtonMap_of_dvd_comp
    {R S : Type*} [CommRing R] [CommRing S] [Algebra R S]
    (P Q : R[X]) (x : S) (m n : ℕ)
    (hdvd : ∀ y, aeval y P ∣ (P.newtonMap^[m]) y - (P.newtonMap^[n]) y) :
    IsFixedPt P.newtonMap x ↔ IsFixedPt P.newtonMap (P.newtonMap^[m] x) := by
  sorry

/-- For an endomorphism of a finitely generated module over a field, Newton iteration for its
characteristic polynomial converges in finitely many steps to its semisimple part. -/
lemma LinearMap.exists_iterate_newton_charpoly_decomposition
    {K V : Type*} [Field K] [FiniteDimensional K V]
    (f : V →ₗ[K] V) :
    ∃ n : ℕ, ∃ s : V →ₗ[K] V,
      (Polynomial.charpoly f).aeval f = 0 ∧
      (Polynomial.charpoly f).newtonMap^[n] f = s := by
  sorry

/-- The Newton map for the characteristic polynomial of a linear map commutes with conjugation
by linear equivalences. -/
lemma LinearEquiv.conj_newtonMap_charpoly
    {K V W : Type*} [Field K] [FiniteDimensional K V] [FiniteDimensional K W]
    (f : V →ₗ[K] V) (e : V ≃ₗ[K] W) :
    (Polynomial.charpoly f).newtonMap (e.toLinearMap.comp f.comp e.symm.toLinearMap) =
      e.toLinearMap.comp ((Polynomial.charpoly f).newtonMap f).comp e.symm.toLinearMap := by
  sorry

/-- Newton map for a polynomial in a noncommutative algebra defined using `aeval` and
right inverses. -/
lemma Polynomial.newtonMap_mul_comm_class
    {R A : Type*} [CommRing R] [Semiring A] [Algebra R A] [MulSemiringAction R A]
    [IsScalarTower R A A] (P : R[X]) (x : A) :
    P.newtonMap x =
      x - (Ring.inverse (aeval x (Polynomial.derivative P))) * aeval x P := by
  sorry

/-- The Newton map for the minimal polynomial of an algebraic element over a field fixes that
element. -/
lemma Polynomial.isFixedPt_newtonMap_minpoly
    {K L : Type*} [Field K] [Field L] [Algebra K L]
    {x : L} (hx : Algebra.IsAlgebraic K x) :
    IsFixedPt (Polynomial.minpoly K x).newtonMap x := by
  sorry

/-- For an algebraic element over a field, every nilpotent perturbation that is "almost" a root
can be decomposed uniquely via the Newton method. -/
lemma Polynomial.existsUnique_nilpotent_sub_and_aeval_eq_zero_algebraic
    {K L : Type*} [Field K] [CommRing L] [Algebra K L]
    (P : K[X]) {x : L}
    (hx : Algebra.IsAlgebraic K x)
    (h : IsNilpotent (aeval x P))
    (h' : IsUnit (aeval x (Polynomial.derivative P))) :
    ∃! r, IsNilpotent (x - r) ∧ aeval r P = 0 := by
  sorry

/-- A Newton step for the product of two polynomials splits as a sum of a Newton step for each
factor plus a higher order error term. -/
lemma Polynomial.newtonMap_mul
    {R S : Type*} [CommRing R] [CommRing S] [Algebra R S]
    (P Q : R[X]) (x : S) :
    (P * Q).newtonMap x =
      x - (Ring.inverse (aeval x (Polynomial.derivative (P * Q))))
          * (aeval x (P * Q)) := by
  sorry

/-- If `P` and `Q` are coprime, then the Newton map for `P * Q` can be decomposed relative
to the Chinese remainder decomposition of the roots. -/
lemma Polynomial.newtonMap_mul_of_isCoprime
    {K : Type*} [Field K]
    (P Q : K[X]) (hcop : IsCoprime P Q) :
    ∃ (φP φQ : K[X]), ∀ x,
      (P * Q).newtonMap x =
        (aeval x φP) + (aeval x φQ) := by
  sorry

/-- Over a field of characteristic zero, the Newton map for a polynomial with nonzero constant
term has no fixed point at zero. -/
lemma Polynomial.newtonMap_zero_ne_zero_of_const_ne_zero
    {K : Type*} [Field K] [CharZero K]
    (P : K[X]) (hconst : P.coeff 0 ≠ 0) :
    P.newtonMap (0 : K) ≠ 0 := by
  sorry

/-- If `P(0) = 0` and `P'(0)` is a unit, then zero is an attracting fixed point for the Newton
map in a suitable nonarchimedean normed ring. -/
lemma Polynomial.newtonMap_contraction_near_zero
    {K : Type*} [NontriviallyNormedField K]
    (P : K[X])
    (h0 : aeval (0 : K) P = 0)
    (h0' : IsUnit (aeval (0 : K) (Polynomial.derivative P))) :
    ∃ (r : ℝ), 0 < r ∧
      ∀ {x : K}, ‖x‖ < r → ‖P.newtonMap x‖ ≤ (1/2) * ‖x‖ := by
  sorry

/-- If two polynomials have identical Newton maps on all algebras over a field, then they differ
by a constant polynomial. -/
lemma Polynomial.eq_add_C_of_newtonMap_eq_everywhere
    {K : Type*} [Field K] (P Q : K[X])
    (hPQ : ∀ (L : Type*) [Field L] [Algebra K L] (x : L),
      P.newtonMap x = Q.newtonMap x) :
    ∃ c : K, P = Q + Polynomial.C c := by
  sorry

/-- The Newton map preserves integral dependence over the base ring. -/
lemma Polynomial.isIntegral_newtonMap
    {R S : Type*} [CommRing R] [CommRing S] [Algebra R S]
    (P : R[X]) {x : S}
    (hx : IsIntegral R x) :
    IsIntegral R (P.newtonMap x) := by
  sorry

/-- Under integrality assumptions, the nilpotent/semisimple decomposition from Newton iteration
is defined over the base ring. -/
lemma Polynomial.exists_nilpotent_sub_and_aeval_eq_zero_integral
    {R S : Type*} [CommRing R] [CommRing S] [Algebra R S]
    (P : R[X]) {x : S}
    (hx : IsIntegral R x)
    (h : IsNilpotent (aeval x P))
    (h' : IsUnit (aeval x (Polynomial.derivative P))) :
    ∃! r : S, IsNilpotent (x - r) ∧ aeval r P = 0 ∧ IsIntegral R r := by
  sorry

/-- The Newton map is compatible with base change along a flat algebra morphism. -/
lemma Polynomial.newtonMap_baseChange_flat
    {R S T : Type*} [CommRing R] [CommRing S] [CommRing T]
    [Algebra R S] [Algebra R T] [Algebra S T]
    [IsScalarTower R S T] [IsScalarTower R T T]
    (P : R[X])
    (hflat : IsFlat R T)
    (x : T) :
    (P.map (algebraMap R T)).newtonMap x =
      P.newtonMap x := by
  sorry

/-- If `P(x)` is nilpotent and the derivative is a unit at each Newton iterate, then all
differences between iterates are nilpotent. -/
lemma Polynomial.isNilpotent_iterate_newtonMap_sub_iterate
    {R S : Type*} [CommRing R] [CommRing S] [Algebra R S]
    (P : R[X]) {x : S}
    (h : IsNilpotent (aeval x P))
    (h' : ∀ n, IsUnit (aeval (P.newtonMap^[n] x) (Polynomial.derivative P))) :
    ∀ m n, IsNilpotent (P.newtonMap^[m] x - P.newtonMap^[n] x) := by
  sorry

/-- If a polynomial has no multiple roots, any two `nilpotent + root` decompositions provided by
the Newton method must coincide. -/
lemma Polynomial.unique_nilpotent_root_decomposition_separable
    {R S : Type*} [Field R] [CommRing S] [Algebra R S]
    (P : R[X]) (hsep : P.Separable)
    {x : S} (hx : IsNilpotent (aeval x P))
    (hP' : IsUnit (aeval x (Polynomial.derivative P)))
    {r₁ r₂ : S}
    (h₁ : IsNilpotent (x - r₁) ∧ aeval r₁ P = 0)
    (h₂ : IsNilpotent (x - r₂) ∧ aeval r₂ P = 0) :
    r₁ = r₂ := by
  sorry

/-- For matrices over a commutative ring, define a Newton map associated to the characteristic
polynomial. -/
lemma Matrix.newtonMap_charpoly
    {R : Type*} [CommRing R] {n : Type*} [Fintype n]
    (A : Matrix n n R) :
    (Polynomial.charpoly A).newtonMap A =
      A - (Ring.inverse ((Polynomial.charpoly A).derivative.eval₂
        (algebraMap R (Matrix n n R)) A))
          * (Polynomial.charpoly A).eval₂ (algebraMap R (Matrix n n R)) A := by
  sorry

/-- The nilpotent part obtained from Newton iteration for the characteristic polynomial of a matrix
is similar to the classical nilpotent part in Jordan decomposition. -/
lemma Matrix.newton_nilpotent_part_similar
    {K : Type*} [Field K] {n : Type*} [Fintype n]
    (A : Matrix n n K) :
    ∃ N : Matrix n n K,
      IsNilpotent N ∧
      ∃ S : Matrix n n K, IsUnit S.det ∧
        S ⬝ N ⬝ S⁻¹ =
          (Polynomial.charpoly A).newtonMap^[100] A - A := by
  sorry

/-- The Newton map for a polynomial preserves separable closure of a field. -/
lemma Polynomial.newtonMap_mem_separableClosure
    {K : Type*} [Field K]
    (P : K[X]) {x : SeparableClosure K} :
    P.newtonMap x ∈ (⊥ : Subfield (SeparableClosure K)).closure := by
  sorry

/-- If the derivative of `P` vanishes identically, then the Newton map reduces to the identity
for all augmentations `P(x)` nilpotent. -/
lemma Polynomial.newtonMap_eq_id_of_derivative_zero_on_nilpotent
    {R S : Type*} [CommRing R] [CommRing S] [Algebra R S]
    (P : R[X]) (hderiv : Polynomial.derivative P = 0) :
    ∀ {x : S}, IsNilpotent (aeval x P) → P.newtonMap x = x := by
  sorry

/-- If `P` has degree one, then the Newton map is constant and sends every point to the unique
root in any field extension. -/
lemma Polynomial.newtonMap_degree_one_constant
    {K : Type*} [Field K] {P : K[X]} (hdeg : P.natDegree = 1) :
    ∃ r : K, ∀ L : Type* [Field L] [Algebra K L] (x : L),
      P.newtonMap x = algebraMap K L r := by
  sorry

/-- The Newton map for a polynomial with symmetric coefficients is equivariant under negation. -/
lemma Polynomial.newtonMap_neg_equiv
    {K : Type*} [Field K] [CharZero K]
    (P : K[X])
    (hsymm : ∀ i, P.coeff i = P.coeff (P.natDegree - i)) :
    ∀ x, P.newtonMap (-x) = - P.newtonMap x := by
  sorry

/-- A Newton step for a polynomial with real coefficients is a contraction mapping on a sufficiently
small ball around a simple real root. -/
lemma Polynomial.newtonMap_real_contraction_near_simple_root
    (P : ℝ[X]) {r : ℝ}
    (hr : aeval r P = 0)
    (hderiv : aeval r (Polynomial.derivative P) ≠ 0) :
    ∃ ε > 0, ∀ {x}, |x - r| < ε →
      |P.newtonMap x - r| ≤ (1/2) * |x - r| := by
  sorry

/-- For a complex polynomial, the basins of attraction of different simple roots for the Newton
map are disjoint. -/
lemma Polynomial.newtonMap_basins_disjoint
    (P : ℂ[X]) {r₁ r₂ : ℂ}
    (hr₁ : aeval r₁ P = 0) (hr₂ : aeval r₂ P = 0)
    (hderiv₁ : aeval r₁ (Polynomial.derivative P) ≠ 0)
    (hderiv₂ : aeval r₂ (Polynomial.derivative P) ≠ 0)
    (hne : r₁ ≠ r₂) :
    Disjoint
      {x | Filter.Tendsto (fun n ↦ P.newtonMap^[n] x) Filter.atTop (Filter.pure r₁)}
      {x | Filter.Tendsto (fun n ↦ P.newtonMap^[n] x) Filter.atTop (Filter.pure r₂)} := by
  sorry

/-- A point whose orbit under the Newton map is bounded in a normed field either converges to a
root or accumulates at points where the derivative vanishes. -/
lemma Polynomial.cluster_points_newtonMap_or_root_or_critical
    {K : Type*} [NontriviallyNormedField K] [CompleteSpace K]
    (P : K[X]) (x : K)
    (hbounded : Bornology.IsBounded (Set.range fun n : ℕ ↦ P.newtonMap^[n] x)) :
    ∃ y, (aeval y P = 0 ∨ aeval y (Polynomial.derivative P) = 0) ∧
      Filter.Tendsto (fun k : ℕ ↦ P.newtonMap^[k] x) Filter.atTop (Filter.pure y) := by
  sorry

/-- If a polynomial over a field has a root with multiplicity `m`, then the Newton map has
a superattracting fixed point of order `m`. -/
lemma Polynomial.order_of_fixedPoint_newtonMap_eq_root_multiplicity
    {K : Type*} [Field K] (P : K[X]) {r : K}
    (hr : aeval r P = 0) :
    ∃ m, 0 < m ∧
      (Polynomial.multiplicity r P).get m ∧
      ∀ᶠ x in Filter.nhds r,
        ‖P.newtonMap x - r‖ ≤ ‖x - r‖^(m+1) := by
  sorry

/-- The Newton map is compatible with truncation of power series expansions at a simple root. -/
lemma Polynomial.newtonMap_trunc_powerSeries
    (P : ℚ[X]) (r : ℚ)
    (hr : aeval r P = 0)
    (hderiv : aeval r (Polynomial.derivative P) ≠ 0) :
    ∃ (N : ℕ), ∀ n ≥ N, (P.newtonMap^[n] r) = r := by
  sorry

/-- For a polynomial over a finite field, the Newton iterates of any element eventually become
periodic. -/
lemma Polynomial.newtonMap_eventually_periodic_finite_field
    {F : Type*} [Field F] [Finite F]
    (P : F[X]) (x : F) :
    ∃ m n, m < n ∧ P.newtonMap^[m] x = P.newtonMap^[n] x := by
  sorry

/-- Over a p-adic field, Newton iteration for a polynomial satisfying Hensel's condition converges
with at least quadratic speed. -/
lemma Polynomial.newtonMap_padic_quadratic_convergence
    (p : ℕ) [Fact p.Prime] (K : Type*) [NontriviallyNormedField K]
    [IsROrC K] (P : K[X]) {x₀ r : K}
    (hr : aeval r P = 0)
    (hhensel : ‖aeval x₀ P‖ ≤ ‖aeval x₀ (Polynomial.derivative P)‖^2) :
    ∃ C > 0, ∀ n, ‖P.newtonMap^[n] x₀ - r‖ ≤ C * (‖P.newtonMap^[0] x₀ - r‖)^(2^n) := by
  sorry

/-- If two polynomials have Newton maps that agree modulo a nilpotent ideal, then the corresponding
roots are congruent modulo that ideal. -/
lemma Polynomial.newtonMap_congr_mod_nilpotent
    {R : Type*} [CommRing R] (I : Ideal R) (hI : I.IsNilpotent)
    (P Q : R[X])
    (hPQ : ∀ x, (P.newtonMap x - Q.newtonMap x) ∈ I) :
    ∀ r, aeval r P = 0 → ∃ s, aeval s Q = 0 ∧ r - s ∈ I := by
  sorry

/-- The set of fixed points of the Newton map for `P` in an algebra is exactly the set of
points where `P` vanishes and the derivative is a unit. -/
lemma Polynomial.fixedPoints_newtonMap_eq_roots_unit_derivative
    {R S : Type*} [CommRing R] [CommRing S] [Algebra R S]
    (P : R[X]) :
    {x : S | IsFixedPt P.newtonMap x} =
      {x : S | aeval x P = 0 ∧ IsUnit (aeval x (Polynomial.derivative P))} := by
  sorry

/-- If `P` is a monic polynomial over an integral domain and `x` is almost a root in a field of
fractions in the sense of nilpotency, then the root obtained from Newton iteration is integral
over the base ring. -/
lemma Polynomial.integral_root_from_newton_fractionRing
    {R : Type*} [IntegralDomain R]
    (K := FractionRing R) [Field K] [Algebra R K] [IsFractionRing R K]
    (P : R[X]) (hmonic : P.Monic) {x : K}
    (hnil : IsNilpotent (aeval x P))
    (hunit : IsUnit (aeval x (Polynomial.derivative P))) :
    ∃ r : K, IsIntegral R r ∧ IsNilpotent (x - r) ∧ aeval r P = 0 := by
  sorry

/-- For polynomials with coefficients in a Noetherian ring, the number of distinct Newton
iterations needed to decompose an element as nilpotent plus root is bounded uniformly. -/
lemma Polynomial.bound_on_iterations_newtonMap_Noetherian
    {R S : Type*} [CommRing R] [IsNoetherianRing R] [CommRing S] [Algebra R S]
    (P : R[X]) :
    ∃ N : ℕ, ∀ {x : S}, IsNilpotent (aeval x P) →
      IsUnit (aeval x (Polynomial.derivative P)) →
      ∃ n ≤ N, ∃ r, P.newtonMap^[n] x = r ∧ aeval r P = 0 := by
  sorry

/-- The Newton map of the derivative of a polynomial is related to the critical points of the
original polynomial. -/
lemma Polynomial.newtonMap_derivative_characterizes_critical_points
    {K : Type*} [Field K] (P : K[X]) (x : K) :
    IsFixedPt (Polynomial.derivative P).newtonMap x ↔
      aeval x (Polynomial.derivative P) = 0 ∧
      IsUnit (aeval x (Polynomial.derivative (Polynomial.derivative P))) := by
  sorry

/-- Newton map preserves rationality over a base field. -/
lemma Polynomial.newtonMap_mem_ratClosure
    {K : Type*} [Field K]
    (P : K[X]) {x : AlgebraicClosure K}
    (hx : x ∈ (IntermediateField.ratClosure (⊥ : IntermediateField K (AlgebraicClosure K))) ) :
    P.newtonMap x ∈
      (IntermediateField.ratClosure (⊥ : IntermediateField K (AlgebraicClosure K))) := by
  sorry

/-- If all coefficients of `P` lie in a subfield `L` of `K`, then the Newton map on elements of `L`
coincides with the Newton map computed in `K`. -/
lemma Polynomial.newtonMap_restrict_scalars_subfield
    {K L : Type*} [Field K] [Field L] [Algebra L K]
    (P : L[X]) {x : L} :
    (P.map (algebraMap L K)).newtonMap (algebraMap L K x) =
      algebraMap L K (P.newtonMap x) := by
  sorry

/-- Newton iteration for a polynomial with coefficients in a valuation ring stays inside the
valuation ring as long as the initial point does. -/
lemma Polynomial.newtonMap_mem_valuationSubring
    {K : Type*} [Field K] [hv : Valued K ℤₘ₀]
    (P : (hv.v.valuationSubring : Subring K)[X])
    {x : hv.v.valuationSubring} :
    P.newtonMap x ∈ hv.v.valuationSubring := by
  sorry

/-- If all Newton iterates of `x` for polynomial `P` lie in a subring `S`, then the root given by
the nilpotent-plus-root decomposition also lies in `S`. -/
lemma Polynomial.root_in_subring_of_iterates_in_subring
    {R S T : Type*} [CommRing R] [CommRing S] [CommRing T]
    [Algebra R S] [Algebra R T]
    (P : R[X]) (f : S →+* T)
    {x : S} (hxnil : IsNilpotent (aeval (f x) P))
    (hxunit : IsUnit (aeval (f x) (Polynomial.derivative P)))
    (hclosed : ∀ n, ∃ y ∈ Set.range f, P.newtonMap^[n] (f x) = y) :
    ∃ r ∈ Set.range f, IsNilpotent (f x - r) ∧ aeval r P = 0 := by
  sorry