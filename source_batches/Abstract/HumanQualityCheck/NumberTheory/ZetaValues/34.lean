import Mathlib

open scoped BigOperators

lemma bernoulliFun_deriv_n (k : ℕ) (n : ℕ) :
    deriv^[n] (bernoulliFun (k + n)) =
      fun x => ((Nat.factorial (k + n) : ℝ) / (Nat.factorial k : ℝ)) * bernoulliFun k x := by
  classical
  -- Work with `iteratedDeriv`, then rewrite back to `deriv^[n]`.
  have hIter :
      ∀ k n : ℕ,
        iteratedDeriv n (bernoulliFun (k + n)) =
          fun x => ((Nat.factorial (k + n) : ℝ) / (Nat.factorial k : ℝ)) * bernoulliFun k x := by
    intro k n
    induction n generalizing k with
    | zero =>
        funext x
        have hk : (Nat.factorial k : ℝ) ≠ 0 := by
          exact_mod_cast (Nat.factorial_ne_zero k)
        simp [hk]
    | succ n ih =>
        -- Rewrite `k + (n+1)` as `k.succ + n` to use the IH at `k.succ`.
        have hks : k + n.succ = k.succ + n := by
          calc
            k + n.succ = (k + n).succ := Nat.add_succ k n
            _ = k.succ + n := (Nat.succ_add k n).symm
        -- Use the recursion formula for iterated derivatives.
        rw [iteratedDeriv_succ]
        -- Substitute the IH.
        have ih' := ih (k := k.succ)
        -- Differentiate the closed form.
        ext x
        -- Turn the IH into a pointwise identity.
        have ihx :
            iteratedDeriv n (bernoulliFun (k + n.succ)) x =
              ((Nat.factorial (k + n.succ) : ℝ) / (Nat.factorial k.succ : ℝ)) *
                bernoulliFun k.succ x := by
          simpa [hks] using congrArg (fun f => f x) ih'
        -- Now compute the derivative at `x`.
        -- `deriv` is defined via `HasDerivAt`, so we prove a `HasDerivAt` statement and extract.
        have hderiv :
            deriv (iteratedDeriv n (bernoulliFun (k + n.succ))) x =
              ((Nat.factorial (k + n.succ) : ℝ) / (Nat.factorial k.succ : ℝ)) *
                ((k.succ : ℝ) * bernoulliFun k x) := by
          -- Rewrite the function using IH, then differentiate.
          have hx' :
              (iteratedDeriv n (bernoulliFun (k + n.succ))) =
                fun y => ((Nat.factorial (k + n.succ) : ℝ) / (Nat.factorial k.succ : ℝ)) *
                  bernoulliFun k.succ y := by
            funext y
            simpa [hks] using congrArg (fun f => f y) ih'
          -- Use the derivative of `bernoulliFun (k+1)`.
          have hB :
              HasDerivAt (bernoulliFun k.succ) ((k.succ : ℝ) * bernoulliFun k x) x := by
            simpa using (hasDerivAt_bernoulliFun k.succ x)
          -- Differentiate the constant multiple.
          -- First rewrite `deriv` target using `hx'`.
          -- Then use `HasDerivAt.const_mul`.
          simpa [hx'] using (hB.const_mul ((Nat.factorial (k + n.succ) : ℝ) / (Nat.factorial k.succ : ℝ))).deriv
        -- Finish: simplify constants to the claimed factorial ratio.
        -- Use cancellation of `(k+1)` between factorials.
        have hk0 : (k.succ : ℝ) ≠ 0 := by
          exact_mod_cast (Nat.succ_ne_zero k)
        -- `Nat.factorial k.succ = (k+1) * Nat.factorial k`.
        have hfac : (Nat.factorial k.succ : ℝ) = (k.succ : ℝ) * (Nat.factorial k : ℝ) := by
          simpa [Nat.factorial_succ, Nat.cast_mul]
        -- Put everything together.
        have hcancel :
            ((Nat.factorial (k + n.succ) : ℝ) / (Nat.factorial k.succ : ℝ)) * (k.succ : ℝ) =
              (Nat.factorial (k + n.succ) : ℝ) / (Nat.factorial k : ℝ) := by
          calc
            ((Nat.factorial (k + n.succ) : ℝ) / (Nat.factorial k.succ : ℝ)) * (k.succ : ℝ)
                = ((Nat.factorial (k + n.succ) : ℝ) * (k.succ : ℝ)) / (Nat.factorial k.succ : ℝ) := by
                    simp [div_mul_eq_mul_div]
            _ = ((Nat.factorial (k + n.succ) : ℝ) * (k.succ : ℝ)) / ((k.succ : ℝ) * (Nat.factorial k : ℝ)) := by
                    simp [hfac]
            _ = ((k.succ : ℝ) * (Nat.factorial (k + n.succ) : ℝ)) / ((k.succ : ℝ) * (Nat.factorial k : ℝ)) := by
                    simp [mul_assoc, mul_left_comm, mul_comm]
            _ = (Nat.factorial (k + n.succ) : ℝ) / (Nat.factorial k : ℝ) := by
                    simpa using
                      (mul_div_mul_left (Nat.factorial (k + n.succ) : ℝ) (Nat.factorial k : ℝ) hk0)
        -- Conclude: reassociate, then use `hcancel`.
        have hderiv' :
            deriv (iteratedDeriv n (bernoulliFun (k + n.succ))) x =
              (((Nat.factorial (k + n.succ) : ℝ) / (Nat.factorial k.succ : ℝ)) * (k.succ : ℝ)) *
                bernoulliFun k x := by
          simpa [mul_assoc] using hderiv
        calc
          deriv (iteratedDeriv n (bernoulliFun (k + n.succ))) x
              = (((Nat.factorial (k + n.succ) : ℝ) / (Nat.factorial k.succ : ℝ)) * (k.succ : ℝ)) *
                  bernoulliFun k x :=
                hderiv'
          _ = ((Nat.factorial (k + n.succ) : ℝ) / (Nat.factorial k : ℝ)) * bernoulliFun k x := by
                have hcancel_mul :
                    (((Nat.factorial (k + n.succ) : ℝ) / (Nat.factorial k.succ : ℝ)) * (k.succ : ℝ)) *
                        bernoulliFun k x =
                      ((Nat.factorial (k + n.succ) : ℝ) / (Nat.factorial k : ℝ)) * bernoulliFun k x := by
                  simpa using congrArg (fun z => z * bernoulliFun k x) hcancel
                simpa [mul_assoc] using hcancel_mul
  -- Convert back to `deriv^[n]`.
  simpa [iteratedDeriv_eq_iterate] using (hIter k n)
