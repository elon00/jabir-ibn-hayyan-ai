import LeanVerify.Correctness
namespace LeanVerify
def jabir_ibn_hayyan_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (jabir_ibn_hayyan_aiDisburse jabir_ibn_hayyan_aiInitReserve 7 200).isSome = true := by decide
example : jabir_ibn_hayyan_aiDisburse jabir_ibn_hayyan_aiInitReserve 9 200 = none := by decide
example : jabir_ibn_hayyan_aiDisburse jabir_ibn_hayyan_aiInitReserve 7 600 = none := by decide
end LeanVerify
