#!/usr/bin/env bash
# Uji 5 endpoint LKP 4A (server harus sudah jalan di port 3000)
B=http://localhost:3000/api/items
H='Content-Type: application/json'
echo "== a. GET semua";   curl -s $B; echo
echo "== b. GET id 1";    curl -s $B/1; echo
echo "== c. POST";        curl -s -X POST $B -H "$H" -d '{"nama":"Keyboard","harga":300000}'; echo
echo "== d. PUT id 1";    curl -s -X PUT $B/1 -H "$H" -d '{"harga":7500000}'; echo
echo "== e. DELETE id 2"; curl -s -X DELETE $B/2; echo
echo "== validasi 404";   curl -s -w ' [HTTP %{http_code}]' $B/999; echo
echo "== validasi 400";   curl -s -w ' [HTTP %{http_code}]' -X POST $B -H "$H" -d '{"nama":"Tanpa harga"}'; echo
