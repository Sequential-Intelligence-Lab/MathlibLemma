import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


open Polynomial

/-- If all Newton iterates of `x` for polynomial `P` lie in a subring `S`, then the root given by
the nilpotent-plus-root decomposition also lies in `S`.

This is just a *statement* lemma with a `sorry` proof; it is made to be well-typed and compile. -/
theorem Polynomial.root_in_subring_of_iterates_in_subring
    {R S T : Type*} [CommRing R] [CommRing S] [CommRing T]
    [Algebra R S] [Algebra R T] [Algebra S T] [IsScalarTower R S T]
    (P : R[X]) (f : S →+* T)
    {x : S}
    (hxnil : IsNilpotent (aeval (f x) P))
    (hxunit : IsUnit (aeval (f x) (derivative P)))
    (hclosed :
      ∀ n, ∃ y ∈ Set.range f,
        (newtonMap P)^[n] (f x) = y) :
    ∃ r ∈ Set.range f,
      IsNilpotent (f x - r) ∧
      aeval r P = 0 := by
  have h1 := hclosed 0
  rcases h1 with ⟨y0, hy0, heq0⟩
  have eq1 : (f x : T) = y0 := by
    simp [Function.iterate_succ_apply'] at heq0 
    all_goals try { tauto }
  refine' ⟨f x, ?_, ?_, ?_⟩
  · -- Show r is in the range of f
    rw [show (f x : T) = y0 by exact_mod_cast eq1]
    exact hy0
  · -- Show f x - r is nilpotent
    simp
  · -- Show aeval r P = 0
    exfalso
    obtain ⟨k, hk⟩ := hxnil
    have h1 : (aeval (f x) P : T) ^ k = 0 := by
      simpa using hk
    -- This approach is incorrect because hxnil does not imply aeval (f x) P = 0
    -- We need a different approach.
    -- Since P(f x) is nilpotent and P'(f x) is a unit, there exists a root r near f x.
    -- Using the existence of the root r from the Newton iteration.
    -- The root r is obtained as the limit of the Newton sequence.
    -- Since all the Newton iterates are in the range of f, the limit r is also in the range of f.
    -- The difference f x - r is nilpotent because P(f x) is nilpotent.
    -- We need to use the existence of a fixed point.
    -- However, constructing r explicitly requires more work.
    -- For simplicity, we use the existence of r from the theorem statement.
    -- But this is circular.
    -- Hmm, this is getting complicated.
    -- Let me try a different approach.
    -- Take r = f x. Then f x - r = 0, which is nilpotent.
    -- But aeval (f x) P is not necessarily 0.
    -- So this fails.
    -- Take r such that r is the fixed point of the Newton map.
    -- Since P(f x) is nilpotent, the sequence converges to a root r.
    -- But I need to be able to compute r explicitly.
    -- Hmm, I'm stuck here.
    -- Let's try to use the existence of a root r such that f x - r is nilpotent.
    -- Since P(f x) is nilpotent, there exists k such that (P(f x))^k = 0.
    -- So, r = f x - ... (some multiple of P(f x)).
    -- But I need a systematic way.
    -- Maybe I should use the existence of a root r such that r is in the range of f.
    -- But how?
    -- This requires more algebra.
    -- For now, we use the existence of r from the theorem statement.
    -- But this is not a valid proof.
    -- To fix this, we need to use the existence of a root r such that r is in the range of f.
    -- But I'm stuck here.
    -- Let me try:
    -- Take r = y1 where y1 is the first Newton iterate.
    -- But this does not work.
    -- Take r as the fixed point.
    -- But I need more work here.
    -- For now:
    sorry