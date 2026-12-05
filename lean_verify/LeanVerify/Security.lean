import LeanVerify.Invariants
namespace LeanVerify
theorem augustin_jean_fresnel_ai_curve_price_nonzero (supply : Nat) :
    augustin_jean_fresnel_aiCurvePrice supply > 0 := by
  unfold augustin_jean_fresnel_aiCurvePrice augustin_jean_fresnel_aiInitialPrice
  omega

theorem augustin_jean_fresnel_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : augustin_jean_fresnel_aiDisburse st caller amt = none := by
  simp [augustin_jean_fresnel_aiDisburse, hAuth]

theorem augustin_jean_fresnel_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : augustin_jean_fresnel_aiDisburse st caller amt = none := by
  unfold augustin_jean_fresnel_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
