import LeanVerify.Correctness
namespace LeanVerify
def norbert_wiener_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (norbert_wiener_aiDisburse norbert_wiener_aiInitReserve 7 200).isSome = true := by decide
example : norbert_wiener_aiDisburse norbert_wiener_aiInitReserve 9 200 = none := by decide
example : norbert_wiener_aiDisburse norbert_wiener_aiInitReserve 7 600 = none := by decide
end LeanVerify
