import LeanVerify.Correctness
namespace LeanVerify
def diffpriv_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (diffpriv_runMint diffpriv_runInit 2 (2 * diffpriv_runUnitCostWei)).isSome = true := by decide
example : diffpriv_runMint { diffpriv_runInit with locked := 2 } 1 diffpriv_runUnitCostWei = none := by decide
example : diffpriv_runAcceptOwner diffpriv_runInit 0 = none := by decide
end LeanVerify
