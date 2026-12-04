import LeanVerify.Invariants
namespace LeanVerify
theorem sparkx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : sparkxMint st amt val = none := by
  simp [sparkxMint, hLock]

theorem sparkx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * sparkxUnitCostWei) : sparkxMint st amt val = none := by
  unfold sparkxMint
  simp [Nat.not_le_of_lt hUnder]

theorem sparkx_zero_owner_rejected (st : ContractState) :
    sparkxAcceptOwner st 0 = none := by
  simp [sparkxAcceptOwner]
end LeanVerify
