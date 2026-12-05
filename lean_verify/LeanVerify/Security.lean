import LeanVerify.Invariants
namespace LeanVerify
theorem tauon_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tauonMint st amt val = none := by
  simp [tauonMint, hLock]

theorem tauon_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tauonUnitCostWei) : tauonMint st amt val = none := by
  unfold tauonMint
  simp [Nat.not_le_of_lt hUnder]

theorem tauon_zero_owner_rejected (st : ContractState) :
    tauonAcceptOwner st 0 = none := by
  simp [tauonAcceptOwner]
end LeanVerify
