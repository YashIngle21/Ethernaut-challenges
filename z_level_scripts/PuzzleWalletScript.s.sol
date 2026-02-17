// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import {PuzzleWallet} from "z_levels/PuzzleWallet.sol";
import {Script} from "forge-std/Script.sol";
import {console} from "forge-std/console.sol";

contract PuzzleWalletScript is Script{

    PuzzleWallet public pw = PuzzleWallet(0x73379d8B82Fda494ee59555f333DF7D44483fD58);

    function run() external{

        vm.startBroadcast(vm.envUint("PRIVATE_KEY"));
        
        vm.stopBroadcast();
    }
}