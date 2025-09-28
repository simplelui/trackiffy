// useAuth hook
import { useState } from 'react';
const useAuth = () => {
  const [user, setUser] = useState(null);
  // Add Supabase auth logic here
  return { user, setUser };
};
export default useAuth;
