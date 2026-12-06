-- Grounded in tum-formal-verifier-ai (contracts/TUMFORMProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def tum_formal_verifier_aiUnitCostWei : Nat := 100000
def tum_formal_verifier_aiMaxCap : Nat := 10000
def tum_formal_verifier_aiDecimals : Nat := 9
inductive TumFormalVerifierAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
