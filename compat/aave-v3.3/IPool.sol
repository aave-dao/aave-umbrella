// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import {IPoolAddressesProvider} from 'aave-v3-origin/contracts/interfaces/IPoolAddressesProvider.sol';
import {DataTypes} from 'aave-v3-origin/contracts/protocol/libraries/types/DataTypes.sol';

/// @dev v3.3 signatures `Umbrella` is deployed with. `eliminateReserveDeficit` returns a value since v3.5, which changes its bytecode.
interface IPool {
  function ADDRESSES_PROVIDER() external view returns (IPoolAddressesProvider);

  function getConfiguration(
    address asset
  ) external view returns (DataTypes.ReserveConfigurationMap memory);

  function getReserveAToken(address asset) external view returns (address);

  function getReserveDeficit(address asset) external view returns (uint256);

  function eliminateReserveDeficit(address asset, uint256 amount) external;
}
