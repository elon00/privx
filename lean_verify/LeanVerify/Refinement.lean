import LeanVerify.Correctness
namespace LeanVerify
def privxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (privxMint privxInit 2 (2 * privxUnitCostWei)).isSome = true := by decide
example : privxMint { privxInit with locked := 2 } 1 privxUnitCostWei = none := by decide
example : privxAcceptOwner privxInit 0 = none := by decide
end LeanVerify
