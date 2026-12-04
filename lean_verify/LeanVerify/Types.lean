-- Grounded in feynman (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def feynmanUnitCostWei : Nat := 1
def feynmanMaxCap : Nat := 10000
def feynmanDecimals : Nat := 9
inductive FeynmanErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
