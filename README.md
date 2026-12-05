# sirius-parts

`beta` from `sploiter777/SiriusBETA` split into 40 chunks of 34588 bytes
(last chunk is smaller) because Roblox `HttpService` caps a single HTTP
response at about 1 MB and the original file is 1,383,509 bytes.

`loader.lua` fetches all 40 parts with a 0.3s delay between requests, then
concatenates and runs them. Concatenating `part01` .. `part40` in order gives
the original file byte-for-byte (SHA-256 verified).

Original source: https://raw.githubusercontent.com/sploiter777/SiriusBETA/refs/heads/main/beta
