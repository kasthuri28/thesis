# Formal Verification of the GMW Protocol

Domino and ProofFrog proofs accompanying my master's thesis.

| Folder | Proof |
|---|---|
| `TwoPartyAND/and_domino_proof` | AND protocol, Domino |
| `TwoPartyAND/and_proofrog_proof` | AND protocol, ProofFrog |
| `gmw_proof/domino_proof/corrupt_sender` | GMW, corrupted sender, Domino |
| `gmw_proof/domino_proof/corrupt_receiver` | GMW, corrupted receiver, Domino |
| `gmw_proof/prooffrog_proof/corrupt_sender` | GMW, corrupted sender, ProofFrog |
| `gmw_proof/prooffrog_proof/corrupt_receiver_bitstring` | GMW, corrupted receiver, `BitString<1>` |
| `gmw_proof/prooffrog_proof/corrupt_receiver_boolean` | GMW, corrupted receiver, `Bool` |

## Tool versions

- Domino 0.1.0, branch `keks/ty-params` with cvc5
- ProofFrog 0.6.0

## Running the proofs

Domino, from a folder containing `ssp.toml`:

```
domino prove
```

ProofFrog, from the folder containing `proofs/`:

```
uvx --from proof_frog==0.6.0 proof_frog prove proofs/<Name>.proof
```