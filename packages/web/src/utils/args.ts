import { ethers } from 'ethers';

export const formatArgs = (args: any[]) => {
  return args.map(arg => {
    if (ethers.isAddress(arg)) {
      return ethers.getAddress(arg); // Format Ethereum address
    } else if (typeof arg === 'bigint') {
      return arg.toString(); // Convert to string
    } else if (typeof arg === 'string') {
      return arg; // Keep string as is
    } else if (typeof arg === 'number') {
      return arg; // Keep number as is
    } else {
      try {
        return JSON.stringify(arg); // Fallback for other types
      } catch (error) {
        return arg.toString();
      }
    }
  });
};