-- Grounded in guardian (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def guardianUnitCostWei : Nat := 100000
def guardianMaxCap : Nat := 10000
def guardianDecimals : Nat := 18
inductive GuardianErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
