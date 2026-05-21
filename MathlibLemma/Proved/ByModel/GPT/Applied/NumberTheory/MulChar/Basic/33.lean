import Mathlib


/-
Brainstormed lemmas related to multiplicative characters, their interaction with units,
ring homs, quadratic characters, sums, orders, etc. All are intentionally left as `sorry`.
-/

variable {R S R' R'' M α β γ ι : Type*}

open scoped BigOperators

/-- A multiplicative character on a finite field is completely determined by its value on a
    multiplicative generator. -/
lemma MulChar.ext_on_finiteField_by_generator
    {K : Type*} [Field K] [Fintype K]
    {R' : Type*} [CommMonoidWithZero R']
    (g : K) (hg : g ≠ 0) (hgen : ∀ x ≠ 0, ∃ n : ℕ, x = g ^ n)
    {χ ψ : MulChar K R'}
    (h : χ g = ψ g) :
    χ = ψ := by
  -- Use the `ext` lemma for multiplicative characters: equality on all units suffices.
  ext x
  -- Now `x : Kˣ`. First note that its value in `K` is nonzero.
  have hx0 : (x : K) ≠ 0 := Units.ne_zero x
  -- Use the generator hypothesis on the underlying element of `x`.
  obtain ⟨n, hn⟩ := hgen (x : K) hx0
  -- Upgrade this to an equality in `Kˣ`.
  have hxpow : x = (Units.mk0 g hg) ^ n := by
    apply Units.ext
    -- After coercion, goal is `(x : K) = ((Units.mk0 g hg) ^ n : K)`,
    -- and the RHS simplifies to `g ^ n`.
    simpa [hn]
  -- Rewrite `x` as a power of the unit corresponding to `g`.
  subst hxpow
  -- Now both sides are characters evaluated at `g ^ n`, so use `map_pow` and `h`.
  simp [map_pow, h]