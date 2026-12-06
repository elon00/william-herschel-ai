import LeanVerify.Correctness
namespace LeanVerify
def william_herschel_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (william_herschel_aiDisburse william_herschel_aiInitReserve 7 200).isSome = true := by decide
example : william_herschel_aiDisburse william_herschel_aiInitReserve 9 200 = none := by decide
example : william_herschel_aiDisburse william_herschel_aiInitReserve 7 600 = none := by decide
end LeanVerify
