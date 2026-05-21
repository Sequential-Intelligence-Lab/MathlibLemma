import Mathlib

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
