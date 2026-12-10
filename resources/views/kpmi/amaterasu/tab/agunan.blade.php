{{-- Tab Agunan (resort yang memakai agunan). Agunan diinput pada pendaftaran pengajuan atau ditambahkan analis, dan
     ditaksasi, lewat halaman taksasi alur lama. Hanya informasi: tidak memengaruhi skor, syarat wajib, maupun rekomendasi.
     Variabel: $agunan, $statusAgunan, $kodeRoute. --}}
@php
   $rp = fn($n) => 'Rp ' . number_format((int) $n, 0, ',', '.');
@endphp

<div class="box box-primary">
   <div class="box-header with-border">
      <h3 class="box-title">Agunan</h3>
      <span class="label {{ $statusAgunan['kurang'] ? 'label-warning' : 'label-success' }} pull-right" style="margin-top: 6px;">
         {{ $statusAgunan['kurang'] ? 'Belum lengkap' : 'Lengkap' }}
      </span>
   </div>

   <div class="box-body no-padding">
      <div style="padding: 10px 10px 0;">
         <span class="kpmi-hint">Tambah agunan:</span>
         @foreach (['Tanah' => 'fa-map-o', 'Kendaraan' => 'fa-car', 'Lainnya' => 'fa-cube'] as $jenis => $ikon)
            <a href="{{ route(\App\Http\Controllers\KPMI\AmaterasuController::routeTaksasi($jenis), ['pengajuan' => $kodeRoute]) }}"
               target="_blank" rel="noopener" class="btn btn-default btn-sm" title="Buka halaman agunan {{ strtolower($jenis) }} di tab baru">
               <i class="fa {{ $ikon }}"></i> {{ $jenis }}
            </a>
         @endforeach
      </div>
      <p class="kpmi-hint" style="padding: 8px 10px 0;">
         Agunan dari pendaftaran tampil di bawah. Agunan juga bisa ditambahkan saat analisa lewat tombol di atas
         (agunan tambahan analis langsung terotorisasi). Taksasi diisi lewat tombol <b>Taksasi</b>, lalu muat ulang halaman ini.
         Agunan hanya informasi dan tidak memengaruhi skor analisa kredit.
         Syarat kirim ke Komite: agunan ada, sudah diotorisasi, dan sudah ditaksasi.
      </p>

      <table class="table table-condensed kpmi-dokumen" style="margin-bottom: 0;">
         <thead>
            <tr>
               <th style="padding-left: 15px; width: 40px;">No</th>
               <th>Agunan</th>
               <th class="text-right">Nilai Pasar</th>
               <th class="text-right">Nilai Taksasi</th>
               <th class="text-center">Otorisasi</th>
               <th class="text-right" style="padding-right: 10px;">Aksi</th>
            </tr>
         </thead>
         <tbody>
            @forelse ($agunan as $a)
               <tr class="kpmi-row">
                  <td style="padding-left: 15px;">{{ $loop->iteration }}</td>
                  <td>
                     <b>{{ $a->jenis_jaminan }}</b>
                     @if ($a->jenis_agunan) &middot; {{ $a->jenis_agunan }} @endif
                     @if ($a->jenis_dokumen) &middot; {{ $a->jenis_dokumen }} @endif
                     <br><small class="text-muted">{{ $a->catatan ?: trim($a->no_dokumen . ' ' . $a->atas_nama) }}</small>
                  </td>
                  <td class="text-right">{{ (int) $a->nilai_pasar > 0 ? $rp($a->nilai_pasar) : '-' }}</td>
                  <td class="text-right">
                     @if ((int) $a->nilai_taksasi > 0)
                        {{ $rp($a->nilai_taksasi) }}
                     @else
                        <span class="text-yellow">Belum ditaksasi</span>
                     @endif
                  </td>
                  <td class="text-center">
                     @if ($a->otorisasi === 'A')
                        <span class="text-green"><i class="fa fa-check"></i> Sudah</span>
                     @else
                        <span class="text-yellow"><i class="fa fa-times"></i> Belum</span>
                     @endif
                  </td>
                  <td class="text-right" style="padding-right: 10px;">
                     <a href="{{ route(\App\Http\Controllers\KPMI\AmaterasuController::routeTaksasi($a->jenis_jaminan), ['pengajuan' => $kodeRoute]) }}"
                        target="_blank" rel="noopener" class="btn btn-default btn-sm" title="Buka halaman taksasi di tab baru">
                        <i class="fa fa-pencil"></i> Taksasi
                     </a>
                  </td>
               </tr>
            @empty
               <tr>
                  <td colspan="6" class="text-center text-yellow" style="padding: 15px;">
                     <i class="fa fa-exclamation-circle"></i> Belum ada agunan. Tambahkan lewat tombol <b>Tambah agunan</b> di atas.
                  </td>
               </tr>
            @endforelse
         </tbody>
         @if ($agunan->isNotEmpty())
            <tfoot>
               <tr>
                  <th colspan="2" style="padding-left: 15px;">Total</th>
                  <th class="text-right">{{ $rp($statusAgunan['total_pasar']) }}</th>
                  <th class="text-right">{{ $rp($statusAgunan['total_taksasi']) }}</th>
                  <th colspan="2"></th>
               </tr>
            </tfoot>
         @endif
      </table>

      @if ($statusAgunan['kurang'])
         <p class="text-yellow" style="padding: 10px 15px 0; margin: 0;">
            <i class="fa fa-exclamation-circle"></i> {{ ucfirst(implode('; ', $statusAgunan['kurang'])) }}.
         </p>
      @endif
      <p class="text-muted" style="padding: 6px 15px 10px; margin: 0; font-size: 12px;">
         Agunan dari pendaftaran diotorisasi pada tahap otorisasi pengajuan, bukan di halaman ini.
      </p>
   </div>
</div>
