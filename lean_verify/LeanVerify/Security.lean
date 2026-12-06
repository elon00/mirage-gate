import LeanVerify.Invariants
namespace LeanVerify
theorem mirage_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : mirage_gateMint st amt val = none := by
  simp [mirage_gateMint, hLock]

theorem mirage_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * mirage_gateUnitCostWei) : mirage_gateMint st amt val = none := by
  unfold mirage_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem mirage_gate_zero_owner_rejected (st : ContractState) :
    mirage_gateAcceptOwner st 0 = none := by
  simp [mirage_gateAcceptOwner]
end LeanVerify
