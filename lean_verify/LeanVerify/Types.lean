-- Grounded in tauon (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def tauonUnitCostWei : Nat := 1
def tauonMaxCap : Nat := 10000
def tauonDecimals : Nat := 9
inductive TauonErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
