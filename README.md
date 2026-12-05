# sirius-parts

`beta` from `sploiter777/SiriusBETA` split into 7 chunks of 200000 bytes
(part07 is 183509 bytes) because Roblox `HttpService` caps a single HTTP
response at about 1 MB and the original file is 1,383,509 bytes.

Concatenate `part01` .. `part07` in order to get the original file byte-for-byte.

Use `loader.lua` to fetch all parts and run the result.

Original source: https://raw.githubusercontent.com/sploiter777/SiriusBETA/refs/heads/main/beta
