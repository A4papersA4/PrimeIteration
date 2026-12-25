function y = cached_concat(n)
persistent cache
if isempty(cache), cache = containers.Map('KeyType','char','ValueType','char'); end
key = char(n);
if isKey(cache,key), y = sym(cache(key)); return; end
y = prime_concat(n);
if cache.Count >= 100000, remove(cache,keys(cache)); end
cache(key) = char(y);
end
