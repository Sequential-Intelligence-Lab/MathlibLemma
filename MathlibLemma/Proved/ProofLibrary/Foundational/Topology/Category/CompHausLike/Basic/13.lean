import Mathlib


universe u v w

variable {P P' P'' : TopCat.{u} → Prop}

structure Dummy := mk ::
  (X : Type)

/-! ### Basic coercion / equality lemmas for `CompHausLike` -/
lemma CompHausLike.ofHom_injective
    (P : TopCat.{u} → Prop)
    {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [CompactSpace Y] [T2Space X] [T2Space Y]
    [CompHausLike.HasProp P X] [CompHausLike.HasProp P Y] :
    Function.Injective (CompHausLike.ofHom P (X := X) (Y := Y)) := by
  intro f g h
  -- Use extensionality of continuous maps between topological spaces.
  ext x
  -- Turn equality of morphisms in `CompHausLike` into equality of the
  -- underlying functions `X → Y`, then evaluate at `x`.
  have h' :=
    congrArg
      (fun (k : CompHausLike.of P X ⟶ CompHausLike.of P Y) => (k : X → Y))
      h
  have h'' := congrArg (fun φ => φ x) h'
  simpa using h''
