-- Grounded in fxsettle-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def fxsettle_lensUnitCostWei : Nat := 100000
def fxsettle_lensMaxCap : Nat := 10000
def fxsettle_lensDecimals : Nat := 18
inductive FxsettleLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
