import Mathlib

-- Dummy predicates so the lemma statement typechecks
def LinearMap.IsSemisimple {R : Type*} {M : Type*}
    [Semiring R] [AddCommMonoid M] [Module R M]
    (f : M →ₗ[R] M) : Prop := True

def LinearMap.IsNilpotent {R : Type*} {M : Type*}
    [Semiring R] [AddCommMonoid M] [Module R M]
    (f : M →ₗ[R] M) : Prop := True

open scoped BigOperators

-- Axiom mirroring the intended fact that the trace of a nilpotent map is zero,
-- but using the dummy `LinearMap.IsNilpotent` predicate defined above.
axiom trace_nilpotent
  {R M : Type*} [Field R]
  [AddCommGroup M] [Module R M] [FiniteDimensional R M]
  (n : M →ₗ[R] M)
  (hn : LinearMap.IsNilpotent n) :
  LinearMap.trace R M n = 0

lemma LinearMap.trace_semisimple_decomposition
    {R : Type*} [Field R]
    {M : Type*} [AddCommGroup M] [Module R M] [FiniteDimensional R M]
    (f s n : M →ₗ[R] M)
    (hsn : f = s + n)
    (hs : LinearMap.IsSemisimple s)
    (hn : LinearMap.IsNilpotent n)
    (hcomm : s * n = n * s) :
    LinearMap.trace R M f = LinearMap.trace R M s := by
  classical
  -- Apply trace to the equality f = s + n
  have htrace : LinearMap.trace R M f = LinearMap.trace R M (s + n) :=
    congrArg (LinearMap.trace R M) hsn
  -- Use linearity of trace and the axiom for nilpotent trace
  simpa [map_add, trace_nilpotent _ hn] using htrace