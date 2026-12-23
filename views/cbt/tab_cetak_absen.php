<?php
declare(strict_types=1);

$kelasList = $cbtAdminData['kelas'] ?? [];
$siswaAll = $cbtAdminData['siswa'] ?? [];
$filterCtx = cbtBuildFilterContext($kelasList, $_GET['tingkat'] ?? null, $_GET['kelas'] ?? null);
$activeKelas = (string)$filterCtx['activeKelas'];
$selectedKelasLabel = (string)$filterCtx['selectedKelasLabel'];

$filteredSiswa = $activeKelas !== ''
    ? array_values(array_filter($siswaAll, static fn(array $sw): bool => (string)($sw['XKodeKelas'] ?? '') === $activeKelas))
    : [];

$ujAbsen = ($cbtAdminData['ujian'] ?? [])[0] ?? [];
$pengawasName = trim((string)($ujAbsen['XPengawas'] ?? ($cbtAdminData['school']['XPengawas'] ?? '')));
$pengawasNip = trim((string)($ujAbsen['XNIPPengawas'] ?? ($cbtAdminData['school']['XNIPPengawas'] ?? '')));

$rowsHtml = '';
foreach ($filteredSiswa as $idx => $sw) {
    $align = ($idx % 2 === 0) ? 'text-left' : 'text-right';
    $rowsHtml .= '<tr>' .
        '<td class="px-4 py-3 text-center text-slate-500 tabular-nums">' . ($idx + 1) . '</td>' .
        '<td class="px-4 py-3 font-mono text-xs font-semibold text-indigo-700 tabular-nums">' . e((string)($sw['XNomerUjian'] ?? '')) . '</td>' .
        '<td class="px-4 py-3 font-medium text-slate-900">' . e((string)($sw['XNamaSiswa'] ?? '')) . '</td>' .
        '<td class="px-4 py-3 text-slate-600">' . e((string)($sw['XKodeKelas'] ?? '')) . '</td>' .
        '<td class="px-4 py-3 text-xs text-slate-400"><div class="' . $align . '">' . ($idx + 1) . '. ....................</div></td>' .
        '</tr>';
}

$ctx = $cbtKopCtx;
?>
<div class="mb-4 pb-4 border-b border-slate-100 flex flex-wrap items-center justify-between gap-3 no-print">
  <div class="flex flex-wrap items-center gap-3">
    <?= cbtRenderTingkatKelasControls($filterCtx, 'Tingkat Kelas') ?>
    <span class="text-xs text-slate-400">Kop mengikuti pengaturan Cetak Rapor STS</span>
  </div>
  <button type="button" onclick="window.print()" <?= count($filteredSiswa) === 0 ? 'disabled' : '' ?> class="px-4 py-2 bg-indigo-600 hover:bg-indigo-700 disabled:opacity-50 text-white text-xs font-semibold rounded-xl transition-colors cursor-pointer">Cetak Daftar Hadir</button>
</div>

<div class="no-print mb-5 bg-slate-100/80 border border-slate-200/80 rounded-2xl p-4 flex flex-wrap items-center justify-between gap-4">
  <div>
    <div class="flex items-center gap-2">
      <span class="text-xs font-bold text-slate-700 uppercase tracking-wide">Data Pengawas Ruang</span>
      <span class="text-[11px] font-semibold text-amber-700">Terkunci &middot; Mengikuti Berita Acara Ujian</span>
    </div>
    <p class="text-[11px] text-slate-500 mt-0.5">Nama dan NIP Pengawas Ruang dikunci otomatis mengikuti data pada menu Berita Acara Ujian.</p>
  </div>
  <div class="grid sm:grid-cols-2 gap-3 w-full md:w-auto md:min-w-[420px]">
    <div>
      <label class="block text-[11px] font-medium text-slate-500 mb-1">Nama Pengawas Ruang</label>
      <input type="text" value="<?= e($pengawasName !== '' ? $pengawasName : '-') ?>" readonly disabled class="w-full bg-white/80 border border-slate-200 rounded-xl px-3 py-1.5 text-xs font-medium text-slate-600 cursor-not-allowed">
    </div>
    <div>
      <label class="block text-[11px] font-medium text-slate-500 mb-1">NIP Pengawas Ruang</label>
      <input type="text" value="<?= e($pengawasNip !== '' ? $pengawasNip : '-') ?>" readonly disabled class="w-full bg-white/80 border border-slate-200 rounded-xl px-3 py-1.5 text-xs font-medium text-slate-600 tabular-nums cursor-not-allowed">
    </div>
  </div>
</div>

<div class="max-w-4xl mx-auto space-y-5">
  <?= cbtRenderFullKop($ctx) ?>
  <div class="text-center">
    <h3 class="font-bold text-base text-slate-900 uppercase">Daftar Hadir Peserta Ujian CBT</h3>
    <p class="text-xs text-slate-600 mt-1 tabular-nums">
      Tahun Pelajaran <?= e((string)($ctx['academicYear'] ?? '2026/2027')) ?>
      <span class="mx-2 text-slate-300">&middot;</span>
      Kelas: <?= e($selectedKelasLabel) ?>
    </p>
  </div>

  <?= cbtRenderTableHtml(['No', 'No. Ujian', 'Nama Peserta', 'Kelas', 'Tanda Tangan'], $rowsHtml, 'Belum ada peserta ujian pada kelas yang dipilih.') ?>

  <div class="pt-6 grid grid-cols-2 gap-8 text-center text-xs text-slate-600">
    <div>
      <div>Pengawas Ruang</div>
      <div class="h-14"></div>
      <div class="font-semibold text-slate-900 underline"><?= e($pengawasName !== '' ? $pengawasName : '( ................................ )') ?></div>
      <div class="tabular-nums">NIP. <?= e($pengawasNip !== '' ? $pengawasNip : '-') ?></div>
    </div>
    <div>
      <div><?= e((string)($ctx['schoolCity'] ?? 'Tulungagung')) ?>, ....................</div>
      <div>Kepala Sekolah</div>
      <div class="h-10"></div>
      <div class="font-semibold text-slate-900 underline"><?= e((string)($ctx['principalName'] ?? '-')) ?></div>
      <div class="tabular-nums">NIP. <?= e((string)($ctx['principalNip'] ?? '-')) ?></div>
    </div>
  </div>
</div>

<script>
(function () {
  window.CBT_APP.bindTingkatKelasNav();
})();
</script>
