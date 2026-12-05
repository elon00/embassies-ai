import LeanVerify.Correctness
namespace LeanVerify
def embassies_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (embassies_aiMint embassies_aiInit 2 (2 * embassies_aiUnitCostWei)).isSome = true := by decide
example : embassies_aiMint { embassies_aiInit with locked := 2 } 1 embassies_aiUnitCostWei = none := by decide
example : embassies_aiAcceptOwner embassies_aiInit 0 = none := by decide
end LeanVerify
