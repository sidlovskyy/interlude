import React from 'react';

import './Row.css';

const Row: React.FC<{ label: string; value: string }> = ({ label, value }) => (
  <div className='row'>
    <div>{label}:</div>
    <div>{value}</div>
  </div>
);

export default React.memo(Row);