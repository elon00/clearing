import LeanVerify.Correctness
namespace LeanVerify
def clearingInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (clearingMint clearingInit 2 (2 * clearingUnitCostWei)).isSome = true := by decide
example : clearingMint { clearingInit with locked := 2 } 1 clearingUnitCostWei = none := by decide
example : clearingAcceptOwner clearingInit 0 = none := by decide
end LeanVerify
