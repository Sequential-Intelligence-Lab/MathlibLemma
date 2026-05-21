import Mathlib

open scoped Polynomial
open Filter

/-- For a complex polynomial, the basins of attraction of different simple roots for the Newton
map are disjoint. -/
lemma Polynomial.newtonMap_basins_disjoint
    (P : Polynomial ℂ) {r₁ r₂ : ℂ}
    (hr₁ : aeval r₁ P = 0) (hr₂ : aeval r₂ P = 0)
    (hderiv₁ : aeval r₁ (Polynomial.derivative P) ≠ 0)
    (hderiv₂ : aeval r₂ (Polynomial.derivative P) ≠ 0)
    (hne : r₁ ≠ r₂) :
    Disjoint
      {x | Tendsto (fun n ↦ (Polynomial.newtonMap P)^[n] x) atTop (pure r₁)}
      {x | Tendsto (fun n ↦ (Polynomial.newtonMap P)^[n] x) atTop (pure r₂)} := by
  -- We prove disjointness by showing no `x` can be in both sets.
  refine Set.disjoint_left.mpr ?_
  intro x hx₁ hx₂
  -- Let `f` be the orbit of `x` under the Newton map.
  let f : ℕ → ℂ := fun n => (Polynomial.newtonMap P)^[n] x

  -- From convergence to `pure r₁`, we get eventual equality `f n = r₁`.
  have hx₁' : Tendsto f atTop (pure r₁) := by
    simpa [f] using hx₁
  have h1 : ∀ᶠ n in atTop, f n = r₁ :=
    (Filter.tendsto_pure.1 hx₁')

  -- Similarly for `r₂`.
  have hx₂' : Tendsto f atTop (pure r₂) := by
    simpa [f] using hx₂
  have h2 : ∀ᶠ n in atTop, f n = r₂ :=
    (Filter.tendsto_pure.1 hx₂')

  -- Turn these "eventually" statements into "for all sufficiently large n".
  rcases Filter.eventually_atTop.1 h1 with ⟨N₁, hN₁⟩
  rcases Filter.eventually_atTop.1 h2 with ⟨N₂, hN₂⟩

  -- Take a common large index.
  let N := max N₁ N₂

  have hN1N' : f N = r₁ := hN₁ N (le_max_left _ _)
  have hN2N' : f N = r₂ := hN₂ N (le_max_right _ _)

  -- Hence r₁ = r₂, contradicting `hne`.
  have : r₁ = r₂ := by
    -- Chain equalities via `f N`.
    trans f N
    · exact hN1N'.symm
    · exact hN2N'

  exact hne this
