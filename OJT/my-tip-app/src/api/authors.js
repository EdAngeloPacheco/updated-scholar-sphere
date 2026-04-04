import { apiRequest } from './client';

export const getAuthors = async ({ search = '', skip = 0, limit = 100 } = {}) => {
  const params = new URLSearchParams();
  if (search) params.set('search', search);
  params.set('skip', String(skip));
  params.set('limit', String(limit));
  return apiRequest(`/authors?${params.toString()}`);
};
