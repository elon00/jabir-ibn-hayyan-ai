import LeanVerify.Transitions
namespace LeanVerify
def jabir_ibn_hayyan_aiCurvePrice (supply : Nat) : Nat :=
  jabir_ibn_hayyan_aiInitialPrice + jabir_ibn_hayyan_aiSlope * supply
end LeanVerify
