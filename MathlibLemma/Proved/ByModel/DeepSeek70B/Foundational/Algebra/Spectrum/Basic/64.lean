import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma spectrum.subset_twoPoint
    {𝕜 A : Type*} [Field 𝕜] [Ring A] [Algebra 𝕜 A]
    (a : A) (p q : 𝕜)
    (h : ∀ r ∈ spectrum 𝕜 a, r = p ∨ r = q) :
    spectrum 𝕜 a ⊆ {p, q} := by
  -- Introduce the set of scalars `s` that are either `p` or `q`
  intro s hs
  -- Apply the given property `h` to `s` and its membership in the spectrum
  have h' := h s hs
  -- Simplify the membership in the set `s` to either `p` or `q`
  simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at h'
  -- Conclude that `s` must be either `p` or `q`
  aesop