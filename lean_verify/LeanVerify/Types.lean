-- Grounded in privx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def privxUnitCostWei : Nat := 1
def privxMaxCap : Nat := 10000
def privxDecimals : Nat := 9
inductive PrivxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
