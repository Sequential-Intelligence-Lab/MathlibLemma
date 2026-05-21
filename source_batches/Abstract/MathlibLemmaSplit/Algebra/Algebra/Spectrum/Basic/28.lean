import Mathlib

lemma spectrum.mem_of_isClosed_resolventSet_compl
    {R A : Type*} [TopologicalSpace R]
    [CommSemiring R] [Ring A] [Algebra R A]
    (a : A) {r : R}
    (hopen : IsOpen (resolventSet R a)) (hr : r ∉ resolventSet R a)
    (hlim : IsClosed ({r} : Set R)) :
    r ∈ spectrum R a := by
  sorry
