-- Grounded in turdus-melodious-notifier (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def turdus_melodious_notifierUnitCostWei : Nat := 100000
def turdus_melodious_notifierMaxCap : Nat := 10000
def turdus_melodious_notifierDecimals : Nat := 18
inductive TurdusMelodiousNotifierErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
