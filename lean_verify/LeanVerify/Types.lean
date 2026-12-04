-- Grounded in ode (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def odeUnitCostWei : Nat := 1
def odeMaxCap : Nat := 10000
def odeDecimals : Nat := 9
inductive OdeErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
