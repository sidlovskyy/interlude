import * as ethers from 'ethers';

// Turns an abiElement into a signature string, like `"init(bytes4)"`
export function toSignature(abiElement: unknown): string {
  return ethers.Fragment.from(abiElement).format();
}

/* In the form of `[ContractNameMatcher, IgnoredSignature]` */
const signaturesToIgnore = [
  // The SolidState contracts adds a `supportsInterface` function,
  // but we already provide that function through DiamondLoupeFacet
  ['DFArtifactFacet$', 'supportsInterface(bytes4)'],
] as const;

export function isIncluded(contractName: string, signature: string): boolean {
  const isIgnored = signaturesToIgnore.some(([contractNameMatcher, ignoredSignature]) => {
    if (contractName.match(contractNameMatcher)) {
      return signature === ignoredSignature;
    } else {
      return false;
    }
  });

  return !isIgnored;
}

export class AbiCache {
  private readonly cache = new Map<string, boolean>();

  public has(abiItem: any): boolean {
    const key = this.getKey(abiItem);
    return this.cache.has(key);
  }

  public include(abiItem: any): void {
    const key = this.getKey(abiItem);
    this.cache.set(key, true);
  }

  private getKey(abiItem: any): string {
    return `${abiItem.type}:${abiItem.name}`;
  }
}