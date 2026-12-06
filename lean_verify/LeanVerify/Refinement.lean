import LeanVerify.Correctness
namespace LeanVerify
def terra_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (terra_lensMint terra_lensInit 2 (2 * terra_lensUnitCostWei)).isSome = true := by decide
example : terra_lensMint { terra_lensInit with locked := 2 } 1 terra_lensUnitCostWei = none := by decide
example : terra_lensAcceptOwner terra_lensInit 0 = none := by decide
end LeanVerify
