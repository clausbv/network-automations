import subprocess


def get_vlans():
    result = subprocess.run(
        ["docker", "exec", "sw1", "bridge", "vlan", "show"],
        capture_output=True,
        text=True,
        check=True
    )
    return result.stdout.split()


def test_vlan_10_exists():
    return_value = get_vlans()

    assert "10" in return_value


def test_vlan_20_exists():
    return_value = get_vlans()

    assert "20" in return_value