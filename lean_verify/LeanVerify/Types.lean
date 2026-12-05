-- Grounded in embassies-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def embassies_aiUnitCostWei : Nat := 1
def embassies_aiMaxCap : Nat := 10000
def embassies_aiDecimals : Nat := 9
inductive EmbassiesAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
