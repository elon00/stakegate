-- Grounded in stakegate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def stakegateUnitCostWei : Nat := 100000
def stakegateMaxCap : Nat := 10000
def stakegateDecimals : Nat := 18
inductive StakegateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
