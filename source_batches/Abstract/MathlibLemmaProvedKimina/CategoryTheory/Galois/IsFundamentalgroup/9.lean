import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


open CategoryTheory

theorem PreGaloisCategory.toAut_hom_app_smul
    {C : Type*} [CategoryTheory.Category C]
    (F : C ⥤ FintypeCat)
    (G : Type*) [Group G] [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsNaturalSMul F G]
    (g : G) (X : C) (x : F.obj X) :
    ((PreGaloisCategory.toAut F G g).hom.app X) (g⁻¹ • x) = x := by 
  simp_all [PreGaloisCategory.toAut, PreGaloisCategory.IsNaturalSMul]
  all_goals try { aesop }