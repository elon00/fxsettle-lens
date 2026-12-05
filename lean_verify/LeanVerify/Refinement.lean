import LeanVerify.Correctness
namespace LeanVerify
def fxsettle_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (fxsettle_lensMint fxsettle_lensInit 2 (2 * fxsettle_lensUnitCostWei)).isSome = true := by decide
example : fxsettle_lensMint { fxsettle_lensInit with locked := 2 } 1 fxsettle_lensUnitCostWei = none := by decide
example : fxsettle_lensAcceptOwner fxsettle_lensInit 0 = none := by decide
end LeanVerify
