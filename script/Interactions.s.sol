// SPDX-License-Identifier: MIT

// Fund
// Withdraw

pragma solidity ^0.8.18;

import {Script} from "forge-std/Script.sol";
import {FundMe} from "../src/FundMe.sol";
import {DevOpsTools} from "foundry-devops/src/DevOpsTools.sol";

contract FundFundMe is Script {
    uint256 constant SEND_VALUE = 0.01 ether;

    function fundFundMe(address mostRecentAddress) public{
        vm.startBroadcast();
        FundMe(payable(mostRecentAddress)).fund{value: SEND_VALUE}();
        vm.stopBroadcast();
        console.log("funded: %s", SEND_VALUE);
    }
    function run() external {
        address mostRecentDeployedAddress = DevOpsTools.get_most_recent_deployment("FundMe", block.chainid);

        fundFundMe(mostRecentDeployedAddress);
    }
}

contract withdrawFundMe is Script {
    function run() external {

    }
}