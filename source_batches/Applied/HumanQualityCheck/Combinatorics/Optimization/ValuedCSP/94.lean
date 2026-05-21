import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma FractionalOperation.IsSymmetric_of_perm
    {ω : FractionalOperation D m}
    (h : ∀ x y : Fin m → D,
      (∃ σ : Equiv.Perm (Fin m), y = fun i => x (σ i)) →
        ∀ g ∈ ω, g x = g y) :
    ∀ x y : Fin m → D,
      List.Perm (List.ofFn x) (List.ofFn y) → ∀ g ∈ ω, g x = g y := by
  classical
  -- A helper: a permutation of lists gives a reindexing equivalence matching `get`.
  have exists_equiv_get :
      ∀ {l₁ l₂ : List D},
        List.Perm l₁ l₂ →
          ∃ e : Fin l₂.length ≃ Fin l₁.length, ∀ i, l₂.get i = l₁.get (e i) := by
    intro l₁ l₂ hperm
    induction hperm with
    | nil =>
        refine ⟨Equiv.refl (Fin 0), ?_⟩
        intro i
        exact Fin.elim0 i
    | @cons a l₁ l₂ _hperm ih =>
        rcases ih with ⟨e, he⟩
        -- lift `e` to the cons case by fixing the head index
        let e' : Fin (Nat.succ l₂.length) ≃ Fin (Nat.succ l₁.length) :=
          { toFun := fun i => Fin.cases 0 (fun j => Fin.succ (e j)) i
            invFun := fun i => Fin.cases 0 (fun j => Fin.succ (e.symm j)) i
            left_inv := by
              intro i
              cases i using Fin.cases with
              | zero =>
                  apply Fin.ext
                  simp [Fin.cases]
              | succ j =>
                  apply Fin.ext
                  simp [Fin.cases]
            right_inv := by
              intro i
              cases i using Fin.cases with
              | zero =>
                  apply Fin.ext
                  simp [Fin.cases]
              | succ j =>
                  apply Fin.ext
                  simp [Fin.cases] }
        let e'' : Fin (List.length (a :: l₂)) ≃ Fin (List.length (a :: l₁)) := by
          simpa using e'
        refine ⟨e'', ?_⟩
        intro i
        cases i using Fin.cases with
        | zero =>
            simp [e'', e', Fin.cases]
        | succ j =>
            simpa [e'', e', Fin.cases] using he j
    | @swap a b l =>
        -- Swap the first two indices.
        let i0 : Fin (List.length (a :: b :: l)) := ⟨0, by simp⟩
        let i1 : Fin (List.length (a :: b :: l)) := ⟨1, by simp⟩
        let e : Fin (List.length (a :: b :: l)) ≃ Fin (List.length (b :: a :: l)) :=
          Equiv.swap i0 i1
        refine ⟨e, ?_⟩
        intro i
        -- Split into `i = 0`, `i = 1`, and `i = succ (succ k)`.
        refine Fin.cases ?_ (fun j => ?_) i
        · simp [e, i0, i1]
        · refine Fin.cases ?_ (fun k => ?_) j
          · simp [e, i0, i1]
          · -- for `k.succ.succ`, the swap fixes the index
            have hne0 : (Fin.succ (Fin.succ k) : Fin (List.length (a :: b :: l))) ≠ i0 := by
              intro hEq
              have hNat : (Fin.succ (Fin.succ k) : Fin (List.length (a :: b :: l))).val = i0.val :=
                congrArg Fin.val hEq
              -- `k.succ.succ` has value at least `2`, contradiction.
              simp [i0] at hNat
            have hne1 : (Fin.succ (Fin.succ k) : Fin (List.length (a :: b :: l))) ≠ i1 := by
              intro hEq
              have hNat : (Fin.succ (Fin.succ k) : Fin (List.length (a :: b :: l))).val = i1.val :=
                congrArg Fin.val hEq
              simp [i1] at hNat
            have hs : e (Fin.succ (Fin.succ k)) = Fin.succ (Fin.succ k) :=
              Equiv.swap_apply_of_ne_of_ne hne0 hne1
            -- Rewrite by `hs`, then both sides reduce to `l.get k`.
            rw [hs]
            simp
    | @trans l₁ l₂ l₃ _ _ ih₁ ih₂ =>
        rcases ih₁ with ⟨e₁, he₁⟩
        rcases ih₂ with ⟨e₂, he₂⟩
        refine ⟨e₂.trans e₁, ?_⟩
        intro i
        exact (he₂ i).trans (he₁ (e₂ i))

  intro x y hperm g hg
  rcases exists_equiv_get (l₁ := List.ofFn x) (l₂ := List.ofFn y) hperm with ⟨e, he⟩
  -- Rewrite `e` as a permutation on `Fin m` (both lengths are definitional simp facts).
  have hxlen : (List.ofFn x).length = m := by simp
  have hylen : (List.ofFn y).length = m := by simp
  -- Transport indices using `finCongr` (plays nicely with simp on coercions).
  let σ : Equiv.Perm (Fin m) := (finCongr hylen.symm).trans (e.trans (finCongr hxlen))
  have hσ : y = fun i => x (σ i) := by
    funext i
    have hget := he (i := (finCongr hylen.symm) i)
    -- `List.get_ofFn` expresses `get` in terms of the generating function.
    -- `simp` knows how `finCongr` and `Fin.cast` act on coercions to `ℕ`.
    simpa [σ, List.get_ofFn] using hget
  exact h x y ⟨σ, hσ⟩ g hg
