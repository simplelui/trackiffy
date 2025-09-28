// useSubscriptions hook
import { useState } from 'react';
const useSubscriptions = () => {
  const [subscriptions, setSubscriptions] = useState([]);
  // Add Supabase fetch logic here
  return { subscriptions, setSubscriptions };
};
export default useSubscriptions;
