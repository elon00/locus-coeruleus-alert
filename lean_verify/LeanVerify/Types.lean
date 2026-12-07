-- Grounded in locus-coeruleus-alert (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def locus_coeruleus_alertUnitCostWei : Nat := 100000
def locus_coeruleus_alertMaxCap : Nat := 10000
def locus_coeruleus_alertDecimals : Nat := 18
inductive LocusCoeruleusAlertErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
