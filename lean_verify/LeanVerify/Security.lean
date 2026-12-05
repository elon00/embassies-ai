import LeanVerify.Invariants
namespace LeanVerify
theorem embassies_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : embassies_aiMint st amt val = none := by
  simp [embassies_aiMint, hLock]

theorem embassies_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * embassies_aiUnitCostWei) : embassies_aiMint st amt val = none := by
  unfold embassies_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem embassies_ai_zero_owner_rejected (st : ContractState) :
    embassies_aiAcceptOwner st 0 = none := by
  simp [embassies_aiAcceptOwner]
end LeanVerify
