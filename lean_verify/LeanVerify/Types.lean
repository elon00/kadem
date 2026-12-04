-- Grounded in kadem (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def kademUnitCostWei : Nat := 100000
def kademMaxCap : Nat := 10000
def kademDecimals : Nat := 18
inductive KademErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
