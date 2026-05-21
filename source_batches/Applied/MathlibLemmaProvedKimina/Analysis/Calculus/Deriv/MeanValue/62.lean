import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem derivWithin_unique_of_convex {f : ℝ → ℝ} {D : Set ℝ} {x : ℝ}
    (hD : Convex ℝ D)
    (hx : x ∈ interior D)
    {d1 d2 : ℝ}
    (h1 : HasDerivWithinAt f d1 D x)
    (h2 : HasDerivWithinAt f d2 D x) :
    d1 = d2 := by
  have h1' : HasDerivAt f d1 x := by
    have h11 : D ∈ 𝓝 x := by
      have h9 : IsOpen (interior D) := by
        apply isOpen_interior
      have h10 : x ∈ interior D := hx
      have h11 : interior D ∈ 𝓝 x := by
        exact h9.mem_nhds h10
      have h6 : interior D ⊆ D := by
        apply interior_subset
      have h12 : D ∈ 𝓝 x := by
        apply Filter.mem_of_superset
        exact h11
        exact h6
      exact h12
    apply h1.hasDerivAt
    exact h11
  have h2' : HasDerivAt f d2 x := by
    have h11 : D ∈ 𝓝 x := by
      have h9 : IsOpen (interior D) := by
        apply isOpen_interior
      have h10 : x ∈ interior D := hx
      have h11 : interior D ∈ 𝓝 x := by
        exact h9.mem_nhds h10
      have h6 : interior D ⊆ D := by
        apply interior_subset
      have h12 : D ∈ 𝓝 x := by
        apply Filter.mem_of_superset
        exact h11
        exact h6
      exact h12
    apply h2.hasDerivAt
    exact h11
  have h17 : deriv f x = d1 := by
    rw [h1'.deriv]
  have h18 : deriv f x = d2 := by
    rw [h2'.deriv]
  linarith