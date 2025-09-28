// CRUD for subscriptions
import { supabase } from './supabaseclient';
export const fetchSubscriptions = async (userId: string) => {
  return supabase.from('subscriptions').select('*').eq('user_id', userId);
};
export const addSubscription = async (data: any) => {
  return supabase.from('subscriptions').insert([data]);
};
export const updateSubscription = async (id: string, data: any) => {
  return supabase.from('subscriptions').update(data).eq('id', id);
};
export const deleteSubscription = async (id: string) => {
  return supabase.from('subscriptions').delete().eq('id', id);
};
