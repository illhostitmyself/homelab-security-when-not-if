# The first hour

Write your own version of this now and keep a copy somewhere that works when your lab is down (printed, or on your phone).

Order: **contain, preserve evidence, find out how, rotate, rebuild, debrief.**

## 1. Contain

- Close the public doors first.
- Cut the suspect machine off the network.
- Stop containers. **Don't delete them**: they are your evidence.
- Kubernetes: apply a deny-all NetworkPolicy to the suspect namespace (`examples/08-network-policies/default-deny.yaml`). The pod stays up so you can keep watching it.
- GitOps: **turn off auto-sync first**. Otherwise Argo CD will undo your containment within minutes.

## 2. Preserve evidence

Copy logs and audit trails off the machine before you clean anything. Cleaning wipes the evidence.

## 3. Find out how

Read the logs you copied. Which door? Which credential?

## 4. Rotate

Most powerful first: the cluster join token, the GitHub token that can deploy everything, then the rest. Whoever holds those holds you.

## 5. Rebuild

Reinstall compromised machines instead of cleaning them. Restore from a backup taken **before** the attack started.

## 6. Debrief

Fix the spot they got in through. Write down what happened and what you changed. You just got a free pentest: you now know where the design was weakest.
