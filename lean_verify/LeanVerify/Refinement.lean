import LeanVerify.Correctness
namespace LeanVerify
def karel_recursive_synthesizerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (karel_recursive_synthesizerMint karel_recursive_synthesizerInit 2 (2 * karel_recursive_synthesizerUnitCostWei)).isSome = true := by decide
example : karel_recursive_synthesizerMint { karel_recursive_synthesizerInit with locked := 2 } 1 karel_recursive_synthesizerUnitCostWei = none := by decide
example : karel_recursive_synthesizerAcceptOwner karel_recursive_synthesizerInit 0 = none := by decide
end LeanVerify
