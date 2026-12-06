# LKP 4A — REST API Express (CRUD in-memory)

## Menjalankan
```bash
npm install
npm run dev     # atau: npm start
```
Server: `http://localhost:3000`

## Dokumentasi Endpoint

| Method | Endpoint | Body (JSON) | Sukses | Gagal |
|---|---|---|---|---|
| GET | `/api/items` | – | 200 | – |
| GET | `/api/items/:id` | – | 200 | 404 |
| POST | `/api/items` | `{ "nama": "Keyboard", "harga": 300000 }` | 201 | 400 |
| PUT | `/api/items/:id` | `{ "nama"?, "harga"? }` | 200 | 404 |
| DELETE | `/api/items/:id` | – | 200 | 404 |

Format respons: `{ "sukses": true|false, "data": ..., "pesan": "..." }`

## Contoh Pengujian (curl)
```bash
curl http://localhost:3000/api/items
curl http://localhost:3000/api/items/1
curl -X POST http://localhost:3000/api/items -H "Content-Type: application/json" -d '{"nama":"Keyboard","harga":300000}'
curl -X PUT  http://localhost:3000/api/items/1 -H "Content-Type: application/json" -d '{"harga":7500000}'
curl -X DELETE http://localhost:3000/api/items/2
```
Atau jalankan semuanya sekaligus: `bash test-api.sh`

> Catatan: data disimpan di array (memori), sehingga hilang saat server di-restart. Ini diselesaikan di LKP 4B (MongoDB).
