import LeanVerify.Correctness
namespace LeanVerify
def filxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (filxMint filxInit 2 (2 * filxUnitCostWei)).isSome = true := by decide
example : filxMint { filxInit with locked := 2 } 1 filxUnitCostWei = none := by decide
example : filxAcceptOwner filxInit 0 = none := by decide
end LeanVerify
