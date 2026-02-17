// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import {DexTwo} from "z_levels/DexTwo.sol";
import {Script} from "forge-std/Script.sol";
import {console} from "forge-std/console.sol";

contract DexTwoScript is Script{

    DexTwo public dexTwo = DexTwo(0x73379d8B82Fda494ee59555f333DF7D44483fD58);

    function run() external{
        address t1 = dexTwo.token1();
        address t2 = dexTwo.token2();

        vm.startBroadcast(vm.envUint("PRIVATE_KEY"));

        dexTwo.swap(t1,t2,10);
        dexTwo.swap(t2,t1,20);
        dexTwo.swap(t1,t2,24);
        dexTwo.swap(t2,t1,30);
        dexTwo.swap(t1,t2,40);
        dexTwo.swap(t2,t1,50);
        dexTwo.swap(t2,t1,110);
        
        vm.stopBroadcast();
    }
}