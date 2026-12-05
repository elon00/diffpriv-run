import LeanVerify.Invariants
namespace LeanVerify
theorem diffpriv_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : diffpriv_runMint st amt val = none := by
  simp [diffpriv_runMint, hLock]

theorem diffpriv_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * diffpriv_runUnitCostWei) : diffpriv_runMint st amt val = none := by
  unfold diffpriv_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem diffpriv_run_zero_owner_rejected (st : ContractState) :
    diffpriv_runAcceptOwner st 0 = none := by
  simp [diffpriv_runAcceptOwner]
end LeanVerify
