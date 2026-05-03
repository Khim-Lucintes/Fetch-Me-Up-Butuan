import { readFileSync } from 'fs';
import { createClient } from '@supabase/supabase-js';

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

console.log('🔗 Supabase URL:', SUPABASE_URL);
console.log('🔑 Anon Key (first 20 chars):', SUPABASE_ANON_KEY?.slice(0, 20) + '...');
console.log('');

if (!SUPABASE_URL || !SUPABASE_ANON_KEY) {
  console.error('❌ Missing environment variables!');
  process.exit(1);
}

const supabase = createClient(SUPABASE_URL, SUPABASE_ANON_KEY);

// Test 1: Basic connectivity — query the profiles table
console.log('📡 Test 1: Querying profiles table...');
const { data: profiles, error: profilesError } = await supabase
  .from('profiles')
  .select('count')
  .limit(1);

if (profilesError) {
  console.log('⚠️  profiles query error:', profilesError.message, `(code: ${profilesError.code})`);
} else {
  console.log('✅ profiles table reachable! Response:', JSON.stringify(profiles));
}

// Test 2: Query rides table
console.log('\n📡 Test 2: Querying rides table...');
const { data: rides, error: ridesError } = await supabase
  .from('rides')
  .select('count')
  .limit(1);

if (ridesError) {
  console.log('⚠️  rides query error:', ridesError.message, `(code: ${ridesError.code})`);
} else {
  console.log('✅ rides table reachable! Response:', JSON.stringify(rides));
}

// Test 3: Auth service ping
console.log('\n📡 Test 3: Checking auth service...');
const { data: session, error: authError } = await supabase.auth.getSession();

if (authError) {
  console.log('⚠️  Auth error:', authError.message);
} else {
  console.log('✅ Auth service reachable! Session:', session?.session ? 'Active session' : 'No active session (expected for anon)');
}

console.log('\n✅ Supabase connection test complete!');
