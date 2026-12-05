import LeanVerify.Invariants
namespace LeanVerify
theorem jabir_ibn_hayyan_ai_curve_price_nonzero (supply : Nat) :
    jabir_ibn_hayyan_aiCurvePrice supply > 0 := by
  unfold jabir_ibn_hayyan_aiCurvePrice jabir_ibn_hayyan_aiInitialPrice
  omega

theorem jabir_ibn_hayyan_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : jabir_ibn_hayyan_aiDisburse st caller amt = none := by
  simp [jabir_ibn_hayyan_aiDisburse, hAuth]

theorem jabir_ibn_hayyan_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : jabir_ibn_hayyan_aiDisburse st caller amt = none := by
  unfold jabir_ibn_hayyan_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
