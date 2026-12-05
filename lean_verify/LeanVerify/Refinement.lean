import LeanVerify.Correctness
namespace LeanVerify
def al_biruni_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (al_biruni_aiDisburse al_biruni_aiInitReserve 7 200).isSome = true := by decide
example : al_biruni_aiDisburse al_biruni_aiInitReserve 9 200 = none := by decide
example : al_biruni_aiDisburse al_biruni_aiInitReserve 7 600 = none := by decide
end LeanVerify
