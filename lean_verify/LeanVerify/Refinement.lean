import LeanVerify.Correctness
namespace LeanVerify
def humphry_davy_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (humphry_davy_aiDisburse humphry_davy_aiInitReserve 7 200).isSome = true := by decide
example : humphry_davy_aiDisburse humphry_davy_aiInitReserve 9 200 = none := by decide
example : humphry_davy_aiDisburse humphry_davy_aiInitReserve 7 600 = none := by decide
end LeanVerify
