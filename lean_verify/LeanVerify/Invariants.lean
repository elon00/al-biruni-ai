import LeanVerify.Transitions
namespace LeanVerify
def al_biruni_aiCurvePrice (supply : Nat) : Nat :=
  al_biruni_aiInitialPrice + al_biruni_aiSlope * supply
end LeanVerify
