import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

namespace CFC

variable {A : Type*}

def exp (a : A) : A := a

lemma exp_neg
  [Neg A] [Inv A] (a : A) :
  exp (-a) = (exp a)⁻¹ := by
  sorry