import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 81. Almost sure finiteness of hitting time for bounded submartingale (statement)
theorem ae_finite_hittingBtwn_of_submartingale_bdd
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0}
    {f : ℕ → Ω → ℝ} (hsub : Submartingale f 𝒢 μ)
    (hbound : ∃ C, ∀ n ω, |f n ω| ≤ C)
    {A : Set ℝ} (hA : A.Nonempty)
    {m n : ℕ} :
    (Measure.ae μ) (fun ω => (hittingBtwn f A m n ω : ℕ) ≤ n) := by
  sorry
