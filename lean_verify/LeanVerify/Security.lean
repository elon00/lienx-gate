import LeanVerify.Invariants
namespace LeanVerify
theorem lienx_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : lienx_gateMint st amt val = none := by
  simp [lienx_gateMint, hLock]

theorem lienx_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * lienx_gateUnitCostWei) : lienx_gateMint st amt val = none := by
  unfold lienx_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem lienx_gate_zero_owner_rejected (st : ContractState) :
    lienx_gateAcceptOwner st 0 = none := by
  simp [lienx_gateAcceptOwner]
end LeanVerify
