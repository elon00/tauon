import LeanVerify.Correctness
namespace LeanVerify
def tauonInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tauonMint tauonInit 2 (2 * tauonUnitCostWei)).isSome = true := by decide
example : tauonMint { tauonInit with locked := 2 } 1 tauonUnitCostWei = none := by decide
example : tauonAcceptOwner tauonInit 0 = none := by decide
end LeanVerify
