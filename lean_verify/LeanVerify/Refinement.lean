import LeanVerify.Correctness
namespace LeanVerify
def guardianInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (guardianMint guardianInit 2 (2 * guardianUnitCostWei)).isSome = true := by decide
example : guardianMint { guardianInit with locked := 2 } 1 guardianUnitCostWei = none := by decide
example : guardianAcceptOwner guardianInit 0 = none := by decide
end LeanVerify
