# Manual VLAN 30 verification

On the running lab switch `sw1`, port `dut1eth1` initially showed VLANs 10 and 20.

Added tagged VLAN 30 to the port:

```bash
docker exec sw1 bridge vlan add dev dut1eth1 vid 30
```

Verified the port's VLAN membership:

```bash
docker exec sw1 bridge vlan show dev dut1eth1
```

The port showed VLANs 10, 20, and 30 after the change. Removal of VLAN 30 is pending.
