import LeanVerify.Correctness
namespace LeanVerify
def augustin_jean_fresnel_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (augustin_jean_fresnel_aiDisburse augustin_jean_fresnel_aiInitReserve 7 200).isSome = true := by decide
example : augustin_jean_fresnel_aiDisburse augustin_jean_fresnel_aiInitReserve 9 200 = none := by decide
example : augustin_jean_fresnel_aiDisburse augustin_jean_fresnel_aiInitReserve 7 600 = none := by decide
end LeanVerify
