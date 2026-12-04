-- Grounded in sparkx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def sparkxUnitCostWei : Nat := 1
def sparkxMaxCap : Nat := 10000
def sparkxDecimals : Nat := 9
inductive SparkxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
