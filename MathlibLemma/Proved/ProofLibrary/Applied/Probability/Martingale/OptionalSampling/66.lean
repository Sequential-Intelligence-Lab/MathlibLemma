import Mathlib

open MeasureTheory

variable {Ω E F ι ι' α β γ : Type*}
variable {m m1 m2 : MeasurableSpace Ω}
variable {μ ν : Measure Ω}
variable [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]

/-- On a trivial (subsingleton) space, any stopping time is necessarily constant. -/
lemma stopping_time_eq_const_of_trivial
    [LinearOrder ι] [Subsingleton Ω] [Inhabited Ω]
    {ℱ : Filtration ℕ m}
    {τ : Ω → WithTop ℕ} (hτ : IsStoppingTime ℱ τ) :
    ∃ c : WithTop ℕ, τ = fun _ => c := by
  classical
  -- Define the constant as the value of `τ` at the distinguished point `default : Ω`.
  let c := τ (default : Ω)
  refine ⟨c, ?_⟩
  -- Prove pointwise equality using the subsingleton property of Ω.
  funext ω
  have : ω = (default : Ω) := Subsingleton.elim _ _
  simpa [c, this]
