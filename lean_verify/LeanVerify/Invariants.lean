import LeanVerify.Transitions
namespace LeanVerify
def norbert_wiener_aiCurvePrice (supply : Nat) : Nat :=
  norbert_wiener_aiInitialPrice + norbert_wiener_aiSlope * supply
end LeanVerify
