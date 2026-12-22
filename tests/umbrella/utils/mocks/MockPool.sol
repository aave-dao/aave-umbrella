// SPDX-License-Identifier: BUSL-1.1
pragma solidity ^0.8.27;

import {IPool, DataTypes} from 'aave-v3-origin/contracts/interfaces/IPool.sol';

import {MockERC20Permit} from '../../../stakeToken/utils/mock/MockERC20Permit.sol';

interface IMockPool {
  function getReserveDeficit(address reserve) external view returns (uint256);

  function eliminateReserveDeficit(address reserve, uint256 amount) external returns (uint256);

  function ADDRESSES_PROVIDER() external returns (address);
}

contract MockPool is IMockPool {
  address private immutable _POOL_ADDRESSES_PROVIDER;

  mapping(address reserve => uint256 deficit) _deficit;
  mapping(address reserve => address aTokens) _aTokens;

  bool deactivateReserve;

  constructor(address mockPoolAddressesProvider) {
    _POOL_ADDRESSES_PROVIDER = mockPoolAddressesProvider;
  }

  function ADDRESSES_PROVIDER() external view returns (address) {
    return _POOL_ADDRESSES_PROVIDER;
  }

  function addReserveDeficit(address reserve, uint256 amount) external {
    _deficit[reserve] += amount;
  }

  function eliminateReserveDeficit(address reserve, uint256 amount) external returns (uint256) {
    MockERC20Permit(_aTokens[reserve]).burn(msg.sender, amount);

    _deficit[reserve] -= amount;
    return amount;
  }

  function setATokenForReserve(address reserve, address aToken) external {
    _aTokens[reserve] = aToken;
  }

  function getReserveDeficit(address reserve) external view returns (uint256) {
    return _deficit[reserve];
  }

  function getConfiguration(
    address
  ) external view returns (DataTypes.ReserveConfigurationMap memory) {
    return DataTypes.ReserveConfigurationMap(deactivateReserve ? 0 : 1);
  }

  function getReserveAToken(address reserve) external view returns (address) {
    return _aTokens[reserve];
  }

  function switchReserve() external {
    deactivateReserve = true;
  }
}
