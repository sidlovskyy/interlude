import fs from 'fs';

export function updateEnvFile(envFilePath: string, updates: Record<any, string>) {
  let content = fs.existsSync(envFilePath) ? fs.readFileSync(envFilePath, 'utf-8') : '';

  const lines = content.split('\n');
  const updatedLines = lines.map(line => {
    const [key] = line.split('=');
    if (updates[key]) {
      return `${key}=${updates[key]}`;
    }
    return line;
  });

  // Add any new keys that weren't in the original .env file
  Object.entries(updates).forEach(([key, value]) => {
    if (!updatedLines.some(line => line.startsWith(`${key}=`))) {
      updatedLines.push(`${key}=${value}`);
    }
  });

  const updatedContent = updatedLines.join('\n');
  fs.writeFileSync(envFilePath, updatedContent);
}