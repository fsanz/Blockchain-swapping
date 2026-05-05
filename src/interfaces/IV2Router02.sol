// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;
// https://docs.quickswap.exchange/technical-reference/smart-contracts/v2/router02#swapexacttokensfortokens
interface IV2Router02 {
    function swapExactTokensForTokens(
        uint amountIn,
        uint amountOutMin,
        address[] calldata path,
        address to,
        uint deadline
    ) external returns (uint[] memory amounts);
}
