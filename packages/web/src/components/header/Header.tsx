import React from 'react';
import { ethers } from 'ethers';

import './Header.css';

import { OnAccountChanged } from '../../types';
import ConnectWallet from '../connect/ConnectWallet';

type Props = {
  block: number | null;
  balance?: bigint | null;
  onAccountChanged: OnAccountChanged;
};

const Header: React.FC<Props> = ({ block, balance, onAccountChanged }: Props) => {
  return (
    <div className="header-row">
      <div>
        <h2>Interlude Survivor</h2>
      </div>
      <div>
        {block && (
          <span>Block #: {block}</span>
        )}
      </div>
      <div>
        {(!!balance) && (
          <span>
            Balance: {ethers.formatEther(balance.toString())} ETH
          </span>
        )}
      </div>
      <div>
        <ConnectWallet onAccountChanged={onAccountChanged} />
      </div>
    </div>
  );
};

export default Header;