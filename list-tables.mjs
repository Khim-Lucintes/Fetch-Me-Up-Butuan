import { readFileSync } from 'fs';

// Manually parse .env.local
const env = Object.fromEntries(
  readFileSync('.env.local', 'utf-8')
    .split('\n')
    .filter(l => l.includes('='))
    .map(l => {
      const [key, ...rest] = l.trim().split('=');
      return [key, rest.join('=')];
    })
);

const SUPABASE_URL = env['NEXT_PUBLIC_SUPABASE_URL'];
const SUPABASE_ANON_KEY = env['NEXT_PUBLIC_SUPABASE_ANON_KEY'];

async function getTables() {
  try {
    const response = await fetch(`${SUPABASE_URL}/rest/v1/`, {
      headers: {
        'apikey': SUPABASE_ANON_KEY,
        'Authorization': `Bearer ${SUPABASE_ANON_KEY}`
      }
    });

    if (!response.ok) {
      throw new Error(`HTTP error! status: ${response.status}`);
    }

    const data = await response.json();
    
    // The OpenAPI spec returns schemas in definitions
    const tables = Object.keys(data.definitions || {})
      .filter(key => !data.definitions[key].description?.includes('pg_stat')); // Filter out internal pg tables if any
      
    console.log('\n📊 Tables found in your Supabase project (Public Schema):');
    console.log('---------------------------------------------------------');
    tables.forEach(table => {
      const props = data.definitions[table].properties;
      const columns = props ? Object.keys(props).join(', ') : 'no columns visible (check permissions)';
      console.log(`- ${table}`);
      console.log(`  Columns: ${columns}\n`);
    });

  } catch (error) {
    console.error('Error fetching tables:', error);
  }
}

getTables();
