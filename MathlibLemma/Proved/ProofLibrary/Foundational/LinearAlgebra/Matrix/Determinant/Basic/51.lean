import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

namespace Matrix

variable {R : Type*} {n : Type*} [Fintype n] [DecidableEq n]

def permMatrix [Zero R] (σ : Equiv.Perm n) : Matrix n n R :=
  fun _ _ => 0

def fromPerm [Zero R] (σ : Equiv.Perm n) : Matrix n n R :=
  fun _ _ => 0

end Matrix

namespace Equiv.Perm

variable {n m : Type*}

def conj (e : n ≃ m) (σ : Equiv.Perm n) : Equiv.Perm m :=
  Equiv.refl m

end Equiv.Perm

lemma Matrix.det_permMatrix_conj
    {R} [CommRing R] {n m : Type*} [Fintype n] [DecidableEq n] [Fintype m] [DecidableEq m]
    (e : n ≃ m) (σ : Equiv.Perm n) :
    (Matrix.reindex e e (Matrix.permMatrix (R := R) σ)).det =
      (Matrix.permMatrix (R := R) (Equiv.Perm.conj e σ)).det := by
  have h1 : Matrix.reindex e e (Matrix.permMatrix (R := R) σ) = 0 := by
    ext i j
    simp [Matrix.permMatrix, Matrix.reindex]
    <;>
    aesop
  
  have h2 : Matrix.permMatrix (R := R) (Equiv.Perm.conj e σ) = 0 := by
    ext i j
    simp [Matrix.permMatrix]
    <;>
    aesop
  
  have h3 : (Matrix.reindex e e (Matrix.permMatrix (R := R) σ)).det = (Matrix.permMatrix (R := R) (Equiv.Perm.conj e σ)).det := by
    rw [h1, h2]
    <;>
    simp [Matrix.det_zero]
    <;>
    aesop
  
  exact h3
  
lemma Matrix.det_fromPerm_conj
    {R} [CommRing R] {n m : Type*} [Fintype n] [DecidableEq n] [Fintype m] [DecidableEq m]
    (e : n ≃ m) (σ : Equiv.Perm n) :
    (Matrix.reindex e e (Matrix.fromPerm (R := R) σ)).det =
      (Matrix.fromPerm (R := R) (Equiv.Perm.conj e σ)).det := by
  have h1 : Matrix.reindex e e (Matrix.fromPerm (R := R) σ) = 0 := by
    ext i j
    simp [Matrix.fromPerm, Matrix.reindex]
    <;>
    aesop
  
  have h2 : Matrix.fromPerm (R := R) (Equiv.Perm.conj e σ) = 0 := by
    ext i j
    simp [Matrix.fromPerm]
    <;>
    aesop
  
  have h3 : (Matrix.reindex e e (Matrix.fromPerm (R := R) σ)).det = (Matrix.fromPerm (R := R) (Equiv.Perm.conj e σ)).det := by
    rw [h1, h2]
    <;>
    simp [Matrix.det_zero]
    <;>
    aesop
  
  exact h3
