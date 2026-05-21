import Mathlib

lemma Fin.induction_strong {n : ℕ} {P : Fin n → Prop}
    (h0 : ∀ i : Fin n, (∀ j < i, P j) → P i)
    (hs : ∀ i : Fin n, (∀ j < i, P j) → P i) :
    ∀ i, P i := by
  -- We prove the statement for all `i : Fin n` using strong induction
  -- on the underlying natural number `i.1`.
  have main : ∀ i : Fin n, P i := by
    intro i
    -- Strong induction on `i.1` with predicate
    --   p k := ∀ i' : Fin n, (i' : ℕ) = k → P i'
    have hi :
        ∀ i' : Fin n, (i' : ℕ) = i.1 → P i' :=
      Nat.strong_induction_on i.1
        (fun k ih i' hk => by
          -- Build `∀ j < i', P j` from the strong induction hypothesis `ih`.
          have hPrev : ∀ j < i', P j := by
            intro j hj
            -- Translate `j < i'` (on `Fin`) to a natural inequality.
            have hj_nat : (j : ℕ) < (i' : ℕ) := by
              simpa using hj
            -- Rewrite using `hk : (i' : ℕ) = k`.
            have hjk : (j : ℕ) < k := by
              simpa [hk] using hj_nat
            -- Use the strong induction hypothesis at `m = (j : ℕ)`.
            have ihj :
                ∀ i'' : Fin n, (i'' : ℕ) = (j : ℕ) → P i'' :=
              ih (j : ℕ) hjk
            -- Apply it to `j` itself.
            exact ihj j rfl
          -- Now apply the given strong induction principle on `Fin`.
          exact hs i' hPrev)
    -- Apply the result at `i` with reflexivity of its value.
    exact hi i rfl
  -- Conclude the desired statement for all `i`.
  exact main
