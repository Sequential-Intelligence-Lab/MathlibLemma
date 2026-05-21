import Mathlib

-- Lemmas about stopping times, filtrations, and conditional expectations
-- inspired by the optional sampling theorem file, martingales, and their
-- interaction with other topics. All lemmas are stated without proofs.

open scoped Classical
open MeasureTheory

variable {Ω E F ι ι' α β γ : Type*}
variable {m m1 m2 : MeasurableSpace Ω}
variable {μ ν : Measure Ω}
variable [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]

lemma stopping_time_max_seq
    [CompleteLattice ι]  -- stronger assumption to get sSup on WithTop ι
    {ℱ : Filtration ι m}
    (τn : ℕ → Ω → WithTop ι)
    (hτn : ∀ n, IsStoppingTime ℱ (τn n)) :
    IsStoppingTime ℱ (fun ω => sSup (Set.range fun n => τn n ω)) := by
  classical
  intro i
  have hset : {ω | sSup (Set.range fun n => τn n ω) ≤ i} =
      ⋂ n : ℕ, {ω | τn n ω ≤ i} := by
    ext ω
    constructor
    · intro hmem
      have h : sSup (Set.range fun n => τn n ω) ≤ (i : WithTop ι) := hmem
      refine Set.mem_iInter.2 (fun n => ?_)
      show τn n ω ≤ (i : WithTop ι)
      have hx : τn n ω ∈ Set.range (fun k : ℕ => τn k ω) := ⟨n, rfl⟩
      have hbdd : BddAbove (Set.range fun k : ℕ => τn k ω) :=
        ⟨(⊤ : WithTop ι), by intro x hx; exact le_top⟩
      exact le_trans (le_csSup hbdd hx) h
    · intro hmem
      have h' : ∀ n : ℕ, τn n ω ≤ (i : WithTop ι) := fun n => (Set.mem_iInter.1 hmem) n
      show sSup (Set.range fun n => τn n ω) ≤ (i : WithTop ι)
      have hne : (Set.range fun k : ℕ => τn k ω).Nonempty := ⟨τn 0 ω, ⟨0, rfl⟩⟩
      refine csSup_le hne ?_
      intro x hx
      rcases hx with ⟨n, rfl⟩
      exact h' n
  -- each level set is measurable, and measurable sets are closed under countable intersections
  simpa [hset] using (MeasurableSet.iInter fun n => (hτn n) i)
