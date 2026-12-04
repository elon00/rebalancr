import LeanVerify.Correctness
namespace LeanVerify
def rebalancrInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (rebalancrMint rebalancrInit 2 (2 * rebalancrUnitCostWei)).isSome = true := by decide
example : rebalancrMint { rebalancrInit with locked := 2 } 1 rebalancrUnitCostWei = none := by decide
example : rebalancrAcceptOwner rebalancrInit 0 = none := by decide
end LeanVerify
