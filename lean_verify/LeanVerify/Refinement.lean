import LeanVerify.Correctness
namespace LeanVerify
def worldtour_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (worldtour_aiMint worldtour_aiInit 2 (2 * worldtour_aiUnitCostWei)).isSome = true := by decide
example : worldtour_aiMint { worldtour_aiInit with locked := 2 } 1 worldtour_aiUnitCostWei = none := by decide
example : worldtour_aiAcceptOwner worldtour_aiInit 0 = none := by decide
end LeanVerify
