// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import {DoubleEntryPoint} from "z_levels/DoubleEntryPoint.sol";
import {Script} from "forge-std/Script.sol";
import {console} from "forge-std/console.sol";

contract DoubleEntryPointScript is Script{

    DoubleEntryPoint public dep = DoubleEntryPoint(0x73379d8B82Fda494ee59555f333DF7D44483fD58);

    function run() external{
        
        vm.startBroadcast(vm.envUint("PRIVATE_KEY"));

        vm.stopBroadcast();
    }
}