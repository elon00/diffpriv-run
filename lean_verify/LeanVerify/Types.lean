-- Grounded in diffpriv-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def diffpriv_runUnitCostWei : Nat := 100000
def diffpriv_runMaxCap : Nat := 10000
def diffpriv_runDecimals : Nat := 18
inductive DiffprivRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
