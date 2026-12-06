import LeanVerify.Invariants
namespace LeanVerify
theorem norbert_wiener_ai_curve_price_nonzero (supply : Nat) :
    norbert_wiener_aiCurvePrice supply > 0 := by
  unfold norbert_wiener_aiCurvePrice norbert_wiener_aiInitialPrice
  omega

theorem norbert_wiener_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : norbert_wiener_aiDisburse st caller amt = none := by
  simp [norbert_wiener_aiDisburse, hAuth]

theorem norbert_wiener_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : norbert_wiener_aiDisburse st caller amt = none := by
  unfold norbert_wiener_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
