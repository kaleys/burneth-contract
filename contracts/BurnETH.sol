// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract BurnETH {
    // 事件记录谁烧了多少钱
    event Burned(address indexed from, uint256 value);

    // 任何人都可以调用这个函数，附带 ETH
    function burn() external payable {
        // 把 ETH 转给 Zero Address
        payable(address(0)).transfer(msg.value);

        // 发事件，Subgraph 可以监听
        emit Burned(msg.sender, msg.value);
    }
}