import LeanVerify.Correctness
namespace LeanVerify
def feynmanInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (feynmanMint feynmanInit 2 (2 * feynmanUnitCostWei)).isSome = true := by decide
example : feynmanMint { feynmanInit with locked := 2 } 1 feynmanUnitCostWei = none := by decide
example : feynmanAcceptOwner feynmanInit 0 = none := by decide
end LeanVerify
