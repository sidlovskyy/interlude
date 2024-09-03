import fs from 'fs';
import path from 'path';

export function copyAbi(srcFile: string, destFile: string) {
  const artifactContent = fs.readFileSync(srcFile, 'utf8');
  const abi = JSON.parse(artifactContent).abi;

  const destDirectory = path.dirname(destFile);
  fs.mkdirSync(destDirectory, { recursive: true });
  fs.writeFileSync(destFile, JSON.stringify(abi, null, 2), 'utf8');
}