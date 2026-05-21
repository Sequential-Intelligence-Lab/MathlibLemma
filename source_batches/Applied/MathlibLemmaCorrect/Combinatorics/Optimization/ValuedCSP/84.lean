import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma Finset.sum_comp_fin
    [AddCommMonoid β] {n : ℕ} (f : Fin n → α) (g : α → β) :
    (Finset.univ : Finset (Fin n)).sum (fun i => g (f i)) =
    (Finset.univ : Finset (Fin n)).sum fun i => g (f i) := by
  -- nontriviality will come from intended use with rewriting
  sorry

/-! ### Extra lemmas related to VCSP-style definitions from the prompt -/

variable [AddCommMonoid C] [PartialOrder C] [IsOrderedAddMonoid C]

abbrev ValuedCSP (D C : Type*) [AddCommMonoid C] [PartialOrder C] [IsOrderedAddMonoid C] :=
  Set (Σ (n : ℕ), (Fin n → D) → C)

structure ValuedCSP.Term (Γ : ValuedCSP D C) (ι : Type*) where
  n : ℕ
  f : (Fin n → D) → C
  inΓ : ⟨n, f⟩ ∈ Γ
  app : Fin n → ι

def ValuedCSP.Term.evalSolution {Γ : ValuedCSP D C} {ι : Type*}
    (t : Γ.Term ι) (x : ι → D) : C :=
  t.f (x ∘ t.app)

abbrev ValuedCSP.Instance (Γ : ValuedCSP D C) (ι : Type*) : Type _ :=
  Multiset (Γ.Term ι)

def ValuedCSP.Instance.evalSolution {Γ : ValuedCSP D C} {ι : Type*}
    (I : Γ.Instance ι) (x : ι → D) : C :=
  (I.map (·.evalSolution x)).sum
