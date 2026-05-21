import Mathlib

namespace GroupHomology

-- Dummy placeholder for the group homology object.
def Obj (k G : Type _) [CommRing k] [Group G] : Type _ :=
  Unit

-- We define our own composition operator `≫` on endomorphisms of `Obj k G`,
-- so we don't need a `Category` instance.
infixr:80 " ≫ " => Function.comp

-- Dummy placeholder map on group homology as an endomorphism of `Obj k G`.
def map {k G : Type _} [CommRing k] [Group G]
    (φ : MonoidHom G G) {C : Type _} (f : C → C) (n : ℕ) :
    Obj k G → Obj k G :=
  fun _ => ()

-- Dummy structures with a `.g` morphism, standing in for
-- `mapShortComplex₁` and `mapShortComplex₃` outputs.
structure MapShortComplex₁ {k G : Type _} [CommRing k] [Group G]
    (X : Type _) where
  g : Obj k G → Obj k G

structure MapShortComplex₃ {k G : Type _} [CommRing k] [Group G]
    (X : Type _) where
  g : Obj k G → Obj k G

-- Dummy versions of mapShortComplex₁ and mapShortComplex₃
def mapShortComplex₁ {k G : Type _} [CommRing k] [Group G]
    {X : Type _} (hX : Prop) {i j : ℕ} (hij : j + 1 = i) :
    MapShortComplex₁ (k := k) (G := G) X :=
  { g := fun x => x }

def mapShortComplex₃ {k G : Type _} [CommRing k] [Group G]
    {X : Type _} (hX : Prop) {i j : ℕ} (hij : j + 1 = i) :
    MapShortComplex₃ (k := k) (G := G) X :=
  { g := fun x => x }

end GroupHomology

open GroupHomology

lemma groupHomology_mapShortComplex₁_comm_g
    {k G : Type _} [CommRing k] [Group G]
    {X : Type _} (hX : Prop)
    {i j : ℕ} (hij : j + 1 = i) :
    (mapShortComplex₁ (k := k) (G := G) (X := X) hX hij).g ≫
      map (MonoidHom.id G) (C := X) (fun x => x) j =
    map (MonoidHom.id G) (C := X) (fun x => x) i ≫
      (mapShortComplex₃ (k := k) (G := G) (X := X) hX hij).g := by
  -- Intentionally left unproved.
  sorry