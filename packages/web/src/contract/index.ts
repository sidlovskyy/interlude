import { ethers } from 'ethers';
import abi from '../abi/interlude-diamond.json';
import { Adventurer, decodeAdventurer, formatArgs } from '../utils';

export class GameContract {
  private readonly contract: ethers.Contract;

  constructor(address: string, signer: ethers.JsonRpcSigner) {
    console.log(`Diamond address: ${address}`);
    this.contract = new ethers.Contract(address, abi, signer);
  }

  async getGameCount(): Promise<bigint> {
    return this.contract.getGameCount();
  }

  async getAdventurer(id: bigint): Promise<Adventurer> {
    return decodeAdventurer(await this.contract.getAdventurer(id));
  }

  async newGame(address: string, startedWeaponId: number, name: string, delayReveal: boolean): Promise<void> {
    console.log(`Creating new game for ${address}`);
    const tx = await this.contract.newGame(address, startedWeaponId, name, delayReveal);
    console.log(`Transaction: ${tx.hash}`);
    await tx.wait();
  }

  async attack(adventurerId: bigint, toTheDeath: boolean): Promise<void> {
    console.log(`Attacking, adventurer ID: ${adventurerId}`);
    const tx = await this.contract.attack(adventurerId, toTheDeath);

    console.log(`Transaction: ${tx.hash}`);
    await tx.wait();
  }

  async upgrade(adventurerId: bigint, potions: number, statUpgrades: any, items: any[]): Promise<void> {
    console.log(`Upgrading, adventurer ID: ${adventurerId}`);
    const tx = await this.contract.upgrade(adventurerId, potions, statUpgrades, items);

    console.log(`Transaction: ${tx.hash}`);
    await tx.wait();
  }

  async explore(adventurerId: bigint, tillBeast: boolean): Promise<void> {
    console.log(`Exploring, adventurer ID: ${adventurerId}`);
    const tx = await this.contract.explore(adventurerId, tillBeast);

    console.log(`Transaction: ${tx.hash}`);
    await tx.wait();
  }

  async getPastEvents(): Promise<any[]> {
    const pastEvents = await this.contract.queryFilter("*", 0, 'latest');
    return pastEvents.reverse().map((event: any) => ({
      name: event.eventName,
      args: formatArgs(event.args)
    }));
  }

  async onEvent(callback: (event: any) => void) {
    await this.contract.on("*", (event) => {
      console.log(`Event: ${event.eventName}`, event);
      callback({
        name: event.eventName,
        args: formatArgs(event.args)
      });
    });
  }
}