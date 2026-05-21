import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma ValuedCSP.Term.evalSolution_invariant_under_renaming
    {Γ : ValuedCSP D C} {ι κ : Type*}
    (t : Γ.Term ι) (e : ι ≃ κ) (x : κ → D) :
    t.evalSolution (fun i => x (e i)) =
    (ValuedCSP.Term.evalSolution
      { n := t.n
        f := t.f
        inΓ := t.inΓ
        app := fun i => e (t.app i) } x) := by
  sorry

/-! ### FractionalOperation style lemmas (from the prompt) -/

abbrev FractionalOperation (D : Type*) (m : ℕ) : Type _ :=
  Multiset ((Fin m → D) → D)

variable {m : ℕ}

def FractionalOperation.size (ω : FractionalOperation D m) : ℕ := ω.card

def FractionalOperation.IsValid (ω : FractionalOperation D m) : Prop :=
  ω ≠ ∅

def FractionalOperation.tt {ι : Type*}
    (ω : FractionalOperation D m) (x : Fin m → ι → D) :
    Multiset (ι → D) :=
  ω.map (fun (g : (Fin m → D) → D) (i : ι) => g ((Function.swap x) i))
