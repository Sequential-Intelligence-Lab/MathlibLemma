import Mathlib

lemma bernoulliFun_deriv_n (k : ℕ) (n : ℕ) :
    deriv^[n] (bernoulliFun (k+n)) = fun x => (k+n)! / k! * bernoulliFun k x := by
  sorry
