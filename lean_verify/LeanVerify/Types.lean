-- Grounded in niels-bohr-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def niels_bohr_aiUnitCostWei : Nat := 1
def niels_bohr_aiMaxCap : Nat := 10000
def niels_bohr_aiDecimals : Nat := 9
inductive NielsBohrAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
