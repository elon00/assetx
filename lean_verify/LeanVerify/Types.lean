-- Grounded in assetx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def assetxUnitCostWei : Nat := 1
def assetxMaxCap : Nat := 10000
def assetxDecimals : Nat := 9
inductive AssetxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
