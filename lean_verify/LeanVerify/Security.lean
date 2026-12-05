import LeanVerify.Invariants
namespace LeanVerify
theorem shine_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : shineMint st amt val = none := by
  simp [shineMint, hLock]

theorem shine_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * shineUnitCostWei) : shineMint st amt val = none := by
  unfold shineMint
  simp [Nat.not_le_of_lt hUnder]

theorem shine_zero_owner_rejected (st : ContractState) :
    shineAcceptOwner st 0 = none := by
  simp [shineAcceptOwner]
end LeanVerify
