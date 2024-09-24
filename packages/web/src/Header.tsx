import React from 'react';

import './Header.css';

import { OnAccountChanged } from './types';
import ConnectWallet from './ConnectWallet';

type Props = {
  onAccountChanged: OnAccountChanged;
};

const Header: React.FC<Props> = ({ onAccountChanged }: Props) => {
  return (
    <div className="header-row">
      <div>
        <h2>Interlude Survivor</h2>
      </div>
      <div>
        <ConnectWallet onAccountChanged={onAccountChanged} />
      </div>
    </div>
  );
};

export default Header;