import LeanVerify.Correctness
namespace LeanVerify
def assetxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (assetxMint assetxInit 2 (2 * assetxUnitCostWei)).isSome = true := by decide
example : assetxMint { assetxInit with locked := 2 } 1 assetxUnitCostWei = none := by decide
example : assetxAcceptOwner assetxInit 0 = none := by decide
end LeanVerify
