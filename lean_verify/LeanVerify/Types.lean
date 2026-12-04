-- Grounded in clearing (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def clearingUnitCostWei : Nat := 100000
def clearingMaxCap : Nat := 10000
def clearingDecimals : Nat := 18
inductive ClearingErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
