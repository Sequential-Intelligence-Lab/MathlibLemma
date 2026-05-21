import Mathlib


variable {α β γ E F : Type*}
variable [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]
variable {C D : Set E} {x y z x₀ : E} {r s t : ℝ}
variable {f g h : E → ℝ} {φ : E → F}

/-! ### Convex / Concave: basic structural lemmas -/
lemma ConvexOn.sublevelSet_convex
    (hf : ConvexOn ℝ C f) (hC : Convex ℝ C) (r : ℝ) :
    Convex ℝ {x ∈ C | f x ≤ r} := by
  -- Unfold convexity of the sublevel set
  intro x hx y hy a b ha hb hsum
  -- Decompose membership in the sublevel set
  rcases hx with ⟨hxC, hxle⟩
  rcases hy with ⟨hyC, hyle⟩
  -- First component: convex combination lies in C
  have hC' : a • x + b • y ∈ C :=
    hC hxC hyC ha hb hsum
  -- Use convexity of f on C
  have hconv : f (a • x + b • y) ≤ a • f x + b • f y :=
    hf.2 hxC hyC ha hb hsum
  -- Rewrite scalar multiplications on ℝ as usual multiplication
  have hconv' : f (a • x + b • y) ≤ a * f x + b * f y := by
    simpa [smul_eq_mul] using hconv
  -- Bound the weighted values using the sublevel condition
  have hx' : a * f x ≤ a * r :=
    mul_le_mul_of_nonneg_left hxle ha
  have hy' : b * f y ≤ b * r :=
    mul_le_mul_of_nonneg_left hyle hb
  have hsum' : a * f x + b * f y ≤ a * r + b * r :=
    add_le_add hx' hy'
  -- Combine with convexity inequality
  have hle : f (a • x + b • y) ≤ a * r + b * r :=
    le_trans hconv' hsum'
  -- Simplify a * r + b * r using a + b = 1
  have h1 : a * r + b * r = (a + b) * r := by
    simpa using (add_mul a b r).symm
  have h2 : (a + b) * r = r := by
    simpa [hsum] using (one_mul r : (1 : ℝ) * r = r)
  have hr : a * r + b * r = r := by
    calc
      a * r + b * r = (a + b) * r := h1
      _ = r := h2
  have hfr_le_r : f (a • x + b • y) ≤ r := by
    simpa [hr] using hle
  -- Package the result: belongs to C and satisfies f ≤ r
  exact ⟨hC', hfr_le_r⟩