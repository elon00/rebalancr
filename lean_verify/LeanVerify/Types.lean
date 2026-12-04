-- Grounded in rebalancr (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def rebalancrUnitCostWei : Nat := 100000
def rebalancrMaxCap : Nat := 10000
def rebalancrDecimals : Nat := 18
inductive RebalancrErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
