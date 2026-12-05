import LeanVerify.Invariants
namespace LeanVerify
theorem al_biruni_ai_curve_price_nonzero (supply : Nat) :
    al_biruni_aiCurvePrice supply > 0 := by
  unfold al_biruni_aiCurvePrice al_biruni_aiInitialPrice
  omega

theorem al_biruni_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : al_biruni_aiDisburse st caller amt = none := by
  simp [al_biruni_aiDisburse, hAuth]

theorem al_biruni_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : al_biruni_aiDisburse st caller amt = none := by
  unfold al_biruni_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
