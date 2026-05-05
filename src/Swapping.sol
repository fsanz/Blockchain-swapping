// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import "./interfaces/IV2Router02.sol";
import "lib/openzeppelin-contracts/contracts/token/ERC20/IERC20.sol";
import "lib/openzeppelin-contracts/contracts/token/ERC20/utils/safeERC20.sol";

contract SwapApp {
    using SafeERC20 for IERC20;

    address public V2Router02Address;
    
    event SwapTokens(address tokenIn, address tokenOut, uint256 amountIn, uint256 amountOut);

    constructor(address V2Router02Address_) {
        V2Router02Address = V2Router02Address_;
    }

    function swapTokens(
        uint256 amountIn_, 
        uint256 amountOutMin_, 
        address[] calldata path_, 
        uint256 deadline_
    ) external {
        // 1. Transferencia al contrato
        IERC20(path_[0]).safeTransferFrom(msg.sender, address(this), amountIn_);
        IERC20(path_[0]).approve(V2Router02Address, amountIn_);

        // 2. Ejecución protegida
        try IV2Router02(V2Router02Address).swapExactTokensForTokens(
            amountIn_, 
            amountOutMin_, 
            path_, 
            msg.sender, 
            deadline_
        ) returns (uint[] memory amounts) {
            // Éxito: Emitimos el evento
            emit SwapTokens(path_[0], path_[path_.length - 1], amountIn_, amounts[amounts.length - 1]);
        } catch {
            // Fallo: Devolvemos los tokens al usuario y revertimos
            IERC20(path_[0]).safeTransfer(msg.sender, amountIn_);
            revert("Swap fallido: Tokens devueltos al usuario");
        }
    }

    // function swapTokens(uint256 amountIn_, uint256 amountOutMin_, address[] memory path_, uint256 deadline_) external {
    //     IERC20(path_[0]).safeTransferFrom(msg.sender, address(this), amountIn_);
    //     IERC20(path_[0]).approve(V2Router02Address, amountIn_); // spender and amount 
    //     uint[] memory amountOuts = IV2Router02(V2Router02Address).swapExactTokensForTokens(amountIn_, amountOutMin_, path_, msg.sender, deadline_);

    //     emit SwapTokens(path_[0], path_[path_.length -1], amountIn_, amountOuts[amountOuts.length - 1]);
    // }

}
