import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


open CategoryTheory

lemma Action.resId_naturality
    {V : Type*} [Category V]
    {G : Type*} [Monoid G] (M N : Action V G) (f : M ⟶ N) :
    (Action.resId (V := V) (G := G)).hom.app M ≫ f =
      (Action.res (V := V) (G := G) (MonoidHom.id G)).map f ≫
        (Action.resId (V := V) (G := G)).hom.app N := by
  have eq2 : (Action.resId (V := V) (G := G)).hom.app M ≫ f = (Action.res (V := V) (G := G) (MonoidHom.id G)).map f ≫ (Action.resId (V := V) (G := G)).hom.app N := by
    have eq3 : (Action.res (V := V) (G := G) (MonoidHom.id G)).map f ≫ (Action.resId (V := V) (G := G)).hom.app N = (Action.resId (V := V) (G := G)).hom.app M ≫ f := by
      have h := (Action.resId (V := V) (G := G)).hom.naturality f
      simpa using h
    rw [eq_comm] at eq3
    exact eq3
  exact eq2