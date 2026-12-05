import LeanVerify.Invariants
namespace LeanVerify
theorem humphry_davy_ai_curve_price_nonzero (supply : Nat) :
    humphry_davy_aiCurvePrice supply > 0 := by
  unfold humphry_davy_aiCurvePrice humphry_davy_aiInitialPrice
  omega

theorem humphry_davy_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : humphry_davy_aiDisburse st caller amt = none := by
  simp [humphry_davy_aiDisburse, hAuth]

theorem humphry_davy_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : humphry_davy_aiDisburse st caller amt = none := by
  unfold humphry_davy_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
