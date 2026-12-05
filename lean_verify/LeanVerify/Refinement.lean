import LeanVerify.Correctness
namespace LeanVerify
def businessman_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (businessman_aiMint businessman_aiInit 2 (2 * businessman_aiUnitCostWei)).isSome = true := by decide
example : businessman_aiMint { businessman_aiInit with locked := 2 } 1 businessman_aiUnitCostWei = none := by decide
example : businessman_aiAcceptOwner businessman_aiInit 0 = none := by decide
end LeanVerify
