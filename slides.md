---
marp: true
theme: pens-pa1
paginate: true
size: 16:9
header: '![Logo PENS](assets/branding/logo_pens.png)'
footer: 'Proyek Akhir 1 | D4 Teknologi Rekayasa Internet — PENS'
title: 'Sidang PA 1 — Qrypta: Dompet Digital QR-Blockchain'
author: 'Ganendra Wishnu Wardhana'
---

<!-- _class: lead -->
<!-- _paginate: false -->

<div class="cover-wrap">
  <img class="cover-logo" src="assets/branding/logo_pens.png" alt="Logo PENS" />
  <div class="cover-kicker">Sidang Proyek Akhir 1 (PA 1)</div>
  <h1 class="cover-title">Qrypta: Inovasi Dompet Digital QR-Blockchain untuk Inklusi Keuangan Terdesentralisasi yang Aman Menuju Indonesia Berdaya Saing Global</h1>
  <div class="cover-rule"></div>
  <div class="cover-author">Ganendra Wishnu Wardhana</div>
  <div class="cover-nrp">NRP. 2423600032</div>
  <div class="cover-inst">D4 Teknologi Rekayasa Internet — Politeknik Elektronika Negeri Surabaya</div>
  <div class="cover-advisors">
    <div class="cover-advisor-item">
      <div class="cover-advisor-label">Pembimbing I</div>
      <div class="cover-advisor-name">Ahmad Zainudin, S.ST., MT., Ph.D.</div>
    </div>
    <div class="cover-advisor-item">
      <div class="cover-advisor-label">Pembimbing II</div>
      <div class="cover-advisor-name">Prof. Amang Sudarsono, ST., Ph.D.</div>
    </div>
  </div>
</div>

---

## Latar Belakang & Rumusan Masalah

<div class="grid-2 mt-sm">
  <div class="card">
    <h3>3 Masalah Inti</h3>
    <ul>
      <li><strong>Integritas Log:</strong> RDBMS rentan manipulasi internal tanpa bukti kriptografis.</li>
      <li><strong>Latensi Konsensus:</strong> Transaksi sinkron ke blockchain memicu <em>bottleneck</em> aplikasi.</li>
      <li><strong>Privasi vs KYC:</strong> Dompet pseudo-anonim bentrok dengan aturan <em>Zero-PII</em>.</li>
    </ul>
  </div>
  <div class="card gold">
    <h3>3 Tujuan PA 1</h3>
    <ul>
      <li><strong>Pipeline Asinkron:</strong> Pisahkan API <code>ezSign</code> dan <code>Besu</code> via <code>RabbitMQ</code>.</li>
      <li><strong>Klien Web 2.5:</strong> Dompet <code>Qrypta</code> terikat BTID &amp; e-Paspor lokal.</li>
      <li><strong>Kontrak <em>Dual-Path</em>:</strong> Validasi <code>ecrecover</code> + <em>guarantor</em> <code>EIP-712</code> tanpa gas.</li>
    </ul>
  </div>
</div>

<div class="note-bar mt-md">
  <strong>Lingkup:</strong> Konsorsium privat <strong>Hyperledger Besu QBFT</strong> (bukan mainnet publik) dengan ekosistem <code>ezsign-core</code>, <code>QrypScan</code>, dan purwarupa <code>Qrypta</code>.
</div>

---

## Arsitektur Sistem End-to-End

<div class="visual-full vf-465">
  <img src="assets/diagrams/fig_01_master_architecture.png" alt="Arsitektur Master Qrypta, ezSign, dan QrypScan" />
  <div class="takeaway-strip">
    <div class="takeaway-item"><strong><code>ezsign-core</code> (<code>:3000</code>):</strong> Fastify API, WS Hub, <code>RabbitMQ</code>, <code>TX-Worker</code>, Vault &amp; Redis.</div>
    <div class="takeaway-item"><strong><code>QrypScan</code> (<code>:4000</code>/<code>:3001</code>):</strong> Indexer WS, TimescaleDB 2 skema, GraphQL &amp; <code>/monitor</code>.</div>
    <div class="takeaway-item gold"><strong><code>Qrypta</code> (Flutter):</strong> OCR/NFC e-Paspor, BTID, <em>Dynamic QR</em>, &amp; QRIS/Levy <code>IDRT</code>.</div>
  </div>
</div>

---

## Topologi Infrastruktur & Isolasi Jaringan

<div class="visual-full vf-465">
  <img src="assets/diagrams/fig_11_cloudflare_topology_isolation.png" alt="Topologi Cloudflare Tunnel dan Isolasi ganen-vm" />
  <div class="takeaway-strip cols-4">
    <div class="takeaway-item"><strong>Cloudflare Tunnel:</strong> <code>*.nenorae.my.id</code>, TLSv1.3 &amp; HSTS aktif.</div>
    <div class="takeaway-item"><strong>Isolasi <code>ganen-vm</code>:</strong> Bind <code>127.0.0.1</code>, UFW <em>deny</em> &amp; <code>DOCKER-USER DROP</code>.</div>
    <div class="takeaway-item ok"><strong>Akses Uji:</strong> Tailscale khusus admin; <code>sinen</code> &amp; HP non-Tailscale.</div>
    <div class="takeaway-item gold"><strong>Legacy Dihapus:</strong> <code>Caddyfile</code> (<code>*.qrypta.id</code>) nonaktif.</div>
  </div>
</div>

---

## Desain Backend & Blockchain

<div class="visual-stack">
  <img class="vs-top" src="assets/diagrams/fig_02a_async_pipeline.png" alt="Pipeline Asinkron TX-Worker" />
  <img class="vs-bot" src="assets/diagrams/fig_03_smart_contract_eip1967.png" alt="Smart Contract Modular EIP-1967" />
  <div class="takeaway-strip cols-4">
    <div class="takeaway-item"><strong>6-Node Besu QBFT:</strong> Naik dari <strong>N=4</strong> Bab 3 (4/6 lanjut konsensus).</div>
    <div class="takeaway-item"><strong>Vault KMS:</strong> 10 akun worker (<code>gasPrice: 0</code>, EIP-155).</div>
    <div class="takeaway-item"><strong>Redis + RabbitMQ:</strong> Nonce atomik <code>HINCRBY</code> &amp; <em>dual-queue</em>.</div>
    <div class="takeaway-item gold"><strong>Kontrak EIP-1967:</strong> Proxy, <code>LogicV1</code>, RBAC, Nonce &amp; <code>IDRT</code>.</div>
  </div>
</div>

---

## Klien Mobile (Qrypta) & Explorer (QrypScan)

<div class="grid-visual">
  <div class="card compact">
    <ul>
      <li><strong><code>Qrypta</code> APK:</strong> Flutter, QRIS <code>IDRT</code>, <code>EIP-712</code> &amp; <em>Dynamic QR</em>.</li>
      <li><strong>e-Paspor Lokal:</strong> NFC <code>DG1/DG2/SOD</code> tanpa unggah foto.</li>
      <li><strong><code>QrypScan</code>:</strong> Indexer WS <code>:8546</code> &amp; TimescaleDB.</li>
      <li><strong>Monitoring:</strong> GraphQL <code>:4000</code>, <code>/audits</code> &amp; <code>/monitor</code>.</li>
    </ul>
  </div>
  <div class="fig-frame">
    <img class="fig-h-490" src="assets/diagrams/fig_04_qrypscan_indexing_monitoring.png" alt="Arsitektur QrypScan Indexing dan Monitoring" />
  </div>
</div>

---

## Lingkungan & Cakupan Pengujian

<table class="tbl-env mb-md">
  <thead>
    <tr>
      <th>Perangkat</th>
      <th>Spesifikasi Utama</th>
      <th>Peran Uji</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td><strong><code>ganen-vm</code></strong></td>
      <td>8 vCPU Xeon, 15 GiB RAM, Besu 6-node, TimescaleDB, Redis, RMQ, Vault</td>
      <td>Unit, 1.000 tx, <em>chaos</em>, <code>SEC-01</code></td>
    </tr>
    <tr>
      <td><strong><code>sinen</code></strong></td>
      <td>WiFi publik non-Tailscale (IPv4, POP <code>SIN</code>/<code>CGK</code>)</td>
      <td><em>Black-box</em> Cloudflare</td>
    </tr>
    <tr>
      <td><strong>Android 16</strong></td>
      <td><code>Redmi 24094RAD4G</code> (NFC) &amp; 1 e-Paspor RI fisik</td>
      <td>Uji fisik <em>Fase 3B</em></td>
    </tr>
  </tbody>
</table>

<div class="grid-visual top">
  <div class="card compact">
    <ul>
      <li><strong>6 Kode Bab 3:</strong> <code>FUN-01</code>–<code>FUN-04</code>, <code>PERF-01</code>, <code>SEC-01</code>.</li>
      <li><strong><code>SEC-01+</code>:</strong> DB hardening, HSTS, port &amp; <code>429</code>.</li>
      <li><strong><em>Fase 3B</em>:</strong> <code>E1</code>–<code>E24</code> (uji ulang 24 Des).</li>
    </ul>
  </div>
  <div class="fig-frame">
    <img class="fig-h-300" src="assets/screenshots/terminal_ezsign_ctl_all_up.png" alt="Status ezsign-ctl semua layer RUNNING" />
  </div>
</div>

---

## Hasil Uji Fungsional (`FUN-01`–`FUN-04`)

<div class="metric-row">
  <div class="metric-box ok">
    <div class="metric-val">13/13</div>
    <div class="metric-label">Unit Node.js</div>
  </div>
  <div class="metric-box ok">
    <div class="metric-val">117/117</div>
    <div class="metric-label">Smart Contract</div>
  </div>
  <div class="metric-box ok">
    <div class="metric-val">309/309</div>
    <div class="metric-label">Flutter <code>qrypta</code></div>
  </div>
  <div class="metric-box gold">
    <div class="metric-val">8/8</div>
    <div class="metric-label">Bypass Ditolak</div>
  </div>
</div>

<table class="tbl-fun">
  <thead>
    <tr>
      <th>Suite Pengujian</th>
      <th>Skor</th>
      <th>Bukti Utama (SSOT Bab 4)</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td>Unit Node (<code>test:unit</code>)</td>
      <td><span class="badge badge-ok">13/13</span></td>
      <td><code>EIP-712</code>, <code>piiGuard</code>, <code>429</code>, &amp; <code>GapResolver</code></td>
    </tr>
    <tr>
      <td>Smart Contract (Hardhat)</td>
      <td><span class="badge badge-ok">117/117</span></td>
      <td>Suites <code>01..06</code> (102) + <code>GoldToken</code> (15)</td>
    </tr>
    <tr>
      <td>Coverage Solidity</td>
      <td><span class="badge badge-navy">94,36%</span></td>
      <td>Stmt 94,36% · Br 81,20% · <code>SignatureValidator</code> 100%</td>
    </tr>
    <tr>
      <td>Verifikasi Deployment</td>
      <td><span class="badge badge-ok">12/12</span></td>
      <td>Proxy/modul aktif v<code>1.0.0</code>, <code>maxBatchSize=50</code></td>
    </tr>
    <tr>
      <td>Live RPC Bypass (<code>FUN-03</code>)</td>
      <td><span class="badge badge-ok">8/8</span></td>
      <td>Ditolak <code>EZL_NotWorker</code> (<code>#3652</code>, 0 mutasi)</td>
    </tr>
    <tr>
      <td><code>QrypScan</code> API/SQL/Lag</td>
      <td><span class="badge badge-ok">9/9</span></td>
      <td>SQL <code>1,059 ms</code> · live lag <code>212,67 ms</code></td>
    </tr>
    <tr>
      <td>Flutter Unit &amp; Widget</td>
      <td><span class="badge badge-ok">309/309</span></td>
      <td><code>flutter test</code> 14 detik, 0 gagal</td>
    </tr>
    <tr>
      <td>Handshake <code>Qrypta</code> (Publik)</td>
      <td><span class="badge badge-ok">13/13</span></td>
      <td>WSS push <code>83,76 ms</code> · replay <code>409</code></td>
    </tr>
    <tr>
      <td>Audit Explorer (Publik)</td>
      <td><span class="badge badge-ok">11/11</span></td>
      <td>6/6 SSR <code>200</code> · <code>6/6 UP</code> (<code>syncLag=0</code>)</td>
    </tr>
  </tbody>
</table>

---

## Hasil Uji Beban, Nonce & Chaos (`PERF-01`)

<div class="visual-full vf-445">
  <img src="assets/charts/grafik_perf01_final.png" alt="Grafik Ketuntasan dan Latensi PERF-01" />
  <div class="takeaway-strip cols-4">
    <div class="takeaway-item ok"><strong>1.000/1.000 <code>CONFIRMED</code>:</strong> 500 Web2 + 500 Web3 (<code>conc. 60</code>).</div>
    <div class="takeaway-item"><strong>121,26 req/s (2,01 tx/s):</strong> Web2 avg <code>223 ms</code> · Web3 avg <code>725 ms</code>.</div>
    <div class="takeaway-item ok"><strong>Nonce &amp; Chaos:</strong> <code>0</code> <em>drift</em>, 4/6 QBFT lanjut, <code>SIGKILL</code> <strong>20/20</strong>.</div>
    <div class="takeaway-item gold"><strong>Poison Pill (25/25):</strong> Ke DLQ via <em>policy</em> broker manual.</div>
  </div>
</div>

---

## Hasil Uji Keamanan & Hardening (`SEC-01` & `SEC-01+`)

<div class="visual-full vf-445">
  <img src="assets/charts/grafik_sec01_final.png" alt="Grafik Burst Rate-Limit dan SSR QrypScan" />
  <div class="takeaway-strip cols-4">
    <div class="takeaway-item ok"><strong>PII Guard (17/17):</strong> Ditolak <code>HTTP 400</code> (<code>0 byte</code> ke DB/RMQ).</div>
    <div class="takeaway-item"><strong>9 Vektor Web3 (18/18):</strong> <code>5.194</code> burst → <code>429=249</code>, <code>5xx=0</code>.</div>
    <div class="takeaway-item ok"><strong>DB &amp; Hash (6/6, 11/11):</strong> AES-GCM 100% · pulih <code>22,99 ms</code>.</div>
    <div class="takeaway-item gold"><strong>Perimeter (69/69):</strong> HSTS aktif, IPv4 <code>TIMEOUT</code>, IPv6 <code>SKIP</code>.</div>
  </div>
</div>

---

## Hasil Uji Lapangan Android Fase 3B (`E1`–`E24`)

<div class="metric-row">
  <div class="metric-box ok">
    <div class="metric-val">5/5</div>
    <div class="metric-label"><code>E18e</code> (24 Des)</div>
  </div>
  <div class="metric-box ok">
    <div class="metric-val">6/6</div>
    <div class="metric-label"><code>E22</code> <code>ecrecover</code></div>
  </div>
  <div class="metric-box ok">
    <div class="metric-val">5/5</div>
    <div class="metric-label">ERC-20 <code>IDRT</code></div>
  </div>
  <div class="metric-box gold">
    <div class="metric-val">1/1</div>
    <div class="metric-label"><code>E20</code> Pulih ERC-20</div>
  </div>
</div>

<div class="grid-2">
  <div class="card ok">
    <ul>
      <li><strong>Akses &amp; QRIS:</strong> <code>E2/E3/E4/E23</code> &amp; <code>E8/E9/E19</code> lulus penuh.</li>
      <li><strong>NFC Paspor:</strong> <code>DG1/DG2/SOD</code> &amp; <code>PACE-GM</code> (<code>E18/b/d</code>).</li>
      <li><strong>Uji 24 Des:</strong> <code>E18e</code> <strong>5/5</strong> &amp; <code>E20</code> pulih (blok <code>3669</code>).</li>
    </ul>
  </div>
  <div class="card err">
    <ul>
      <li><strong>Bug P0:</strong> <code>E1</code> Backup, <code>E6</code> <code>EIP-55</code>, <code>E12</code> <code>sig</code>/<code>0x</code>.</li>
      <li><strong>Bug P1:</strong> <code>E7</code> <code>502</code>, <code>E10/11</code> kamera, <code>E15/E20</code> audit.</li>
      <li><strong>P2 / HW:</strong> <code>E5</code> PIN, <code>GL mtrack</code>, <code>E18c</code> (belum ada).</li>
    </ul>
  </div>
</div>

<div class="note-bar mt-md">
  <strong>Catatan:</strong> Seluruh bug P0/P1 terisolasi di <strong>klien <code>Qrypta</code></strong>; backend &amp; buku besar <em>on-chain</em> tetap <strong>100% konsisten</strong>.
</div>

---

## Alur Demo Sistem

<div class="step-grid">
  <div class="step-card">
    <div class="step-num">Langkah 1</div>
    <div class="step-title">Scan QRIS / Sign</div>
    <div class="step-desc">Pindai QRIS <code>MCH-3311</code> &amp; tanda tangan <code>EIP-712</code> di <code>Qrypta</code>.</div>
  </div>
  <div class="step-card">
    <div class="step-num">Langkah 2</div>
    <div class="step-title">TX-Worker &amp; Besu</div>
    <div class="step-desc"><code>HTTP 202</code> → RabbitMQ → nonce Redis → Besu (<code>SUBMITTED</code>).</div>
  </div>
  <div class="step-card">
    <div class="step-num">Langkah 3</div>
    <div class="step-title">Verifikasi QrypScan</div>
    <div class="step-desc">Indexer WS <code>:8546</code> → <code>CONFIRMED</code> di <code>/audits</code> &amp; <code>/monitor</code>.</div>
  </div>
  <div class="step-card">
    <div class="step-num">Langkah 4</div>
    <div class="step-title">Bukti Audit</div>
    <div class="step-desc">Oracle <code>ecrecover</code> cocok &amp; tercatat di <code>EzSignLoggingProxy</code>.</div>
  </div>
</div>

<div class="fig-frame">
  <img class="fig-h-390" src="assets/screenshots/qrypscan_monitor_all_up.png" alt="Dashboard Monitoring QrypScan 6/6 UP" />
</div>

---

## Evaluasi Jujur: Capaian PA 1 vs Rencana PA 2

<table class="tbl-eval">
  <thead>
    <tr>
      <th>Domain</th>
      <th>Selesai di PA 1</th>
      <th>Rencana PA 2 (16 Minggu)</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td><strong><code>ezsign-core</code></strong></td>
      <td><span class="badge badge-ok">OK</span> 6-node QBFT, Vault 10 akun, <code>1.000/1.000</code>, <code>117/117</code>, <code>8/8</code> bypass.</td>
      <td><strong><code>PA2-2</code>:</strong> DLQ kode, Auth API, <code>piiGuard</code> BTID, ganti <em>mock</em>/stub.</td>
    </tr>
    <tr>
      <td><strong><code>QrypScan</code></strong></td>
      <td><span class="badge badge-ok">OK</span> Cloudflare <code>69/69</code>, DB <code>6/6</code>, <code>SEC-01</code> <code>11/11</code>, API <code>9/9</code>.</td>
      <td><strong><code>PA2-2/3</code>:</strong> <em>Auto-reconnect</em>, <code>SAVEPOINT</code>, 5 GQL, <strong>cron</strong> <code>SEC-01</code>.</td>
    </tr>
    <tr>
      <td><strong><code>Qrypta</code></strong></td>
      <td><span class="badge badge-ok">OK</span> <code>309/309</code> Flutter, QRIS <code>IDRT</code>, <code>E18e</code> 5/5, <code>E22</code> 6/6.</td>
      <td><strong><code>PA2-1</code>:</strong> Tambal P0/P1/P2 (<code>E1, E5–E7, E10–E15, E20</code>), <code>E18c</code>.</td>
    </tr>
    <tr>
      <td><strong>Mitra &amp; Net</strong></td>
      <td><span class="badge badge-ok">OK</span> NFC lokal <code>DG1/DG2/SOD</code> &amp; IPv4 <code>TIMEOUT</code>.</td>
      <td><strong><code>PA2-4/5</code>:</strong> <code>CSCA</code> RI, <em>liveness</em>, PJP, FCM, <strong>probe IPv6</strong>.</td>
    </tr>
  </tbody>
</table>

<div class="note-bar gold mt-md">
  <strong>Urutan Eksekusi:</strong> <code>PA2-1</code> &amp; <code>PA2-2</code> (Bulan 1–2) → <code>PA2-3</code> &amp; <code>PA2-4</code> (Bulan 2–3) → <code>PA2-5</code> &amp; <code>PA2-6</code> (Bulan 3–4).
</div>

---

## Kesimpulan & Tautan Repositori

<div class="card mb-md">
  <ol>
    <li><strong>Web 2.5 Terbukti:</strong> <code>1.000/1.000</code> tx <code>CONFIRMED</code>, <code>0</code> <em>drift</em>, &amp; <code>13/13</code> <em>chaos</em> pada 6-node QBFT.</li>
    <li><strong>Keamanan Terukur:</strong> PII <code>17/17</code>, bypass <code>8/8</code>, <code>SEC-01</code> <code>11/11</code>, &amp; Cloudflare HSTS <code>69/69</code>.</li>
    <li><strong>Fokus PA 2:</strong> Tambal P0/P1/P2 <code>Qrypta</code>, <em>cron</em> <code>SEC-01</code>, <code>CSCA</code> RI, &amp; uji IPv6.</li>
  </ol>
</div>

<div class="grid-4">
  <div class="repo-card">
    <div class="repo-name">ezsign-core</div>
    <div class="repo-desc">API, Worker &amp; Contract</div>
    <div class="repo-link"><a href="[ISI_LINK_GITHUB]">[ISI_LINK_GITHUB]</a></div>
  </div>
  <div class="repo-card">
    <div class="repo-name">qrypscan</div>
    <div class="repo-desc">Indexer, API &amp; Explorer</div>
    <div class="repo-link"><a href="[ISI_LINK_GITHUB]">[ISI_LINK_GITHUB]</a></div>
  </div>
  <div class="repo-card">
    <div class="repo-name">qrypta</div>
    <div class="repo-desc">Flutter Mobile Wallet</div>
    <div class="repo-link"><a href="[ISI_LINK_GITHUB]">[ISI_LINK_GITHUB]</a></div>
  </div>
  <div class="repo-card">
    <div class="repo-name">buku-pa-pens</div>
    <div class="repo-desc">Buku PA &amp; Lampiran</div>
    <div class="repo-link"><a href="[ISI_LINK_GITHUB]">[ISI_LINK_GITHUB]</a></div>
  </div>
</div>

<div class="closing-bar">
  <span>Terima kasih atas perhatian Bapak/Ibu Dosen Penguji &amp; Pembimbing.</span>
  <span>Sesi Tanya Jawab</span>
</div>
