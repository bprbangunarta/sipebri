@extends('theme.app')
@section('title', 'Analisa KPMI - ' . trim($pengajuan->resort->nama_resort ?? $pengajuan->resort_kode))

@section('content')
<div class="content-wrapper">
   <section class="content">
      @include('kpmi.amaterasu._style')

      @if (session('success'))
         <div class="alert alert-success alert-dismissible" style="margin-bottom: 15px;">
            <button type="button" class="close" data-dismiss="alert" aria-hidden="true">&times;</button>
            <i class="fa fa-check"></i> {{ session('success') }}
         </div>
      @endif

      @if ($errors->any())
         <div class="alert alert-danger" style="margin-bottom: 15px;">
            <b>Data belum tersimpan.</b> Lengkapi isian berikut:
            <ul style="margin: 5px 0 0 18px; padding: 0;">
               @foreach ($errors->all() as $pesan)
                  <li>{{ $pesan }}</li>
               @endforeach
            </ul>
         </div>
      @endif

      @include('kpmi.amaterasu._data_pengajuan')

      {{-- ===================== TAHAP ANALISA ===================== --}}
      @php
         // nomor tab mengikuti urutan tahap; tab Agunan hanya ada pada resort yang memakai agunan
         $nomor = array_flip(array_column($tahap, 'id'));
         $nomor = array_map(fn($i) => $i + 1, $nomor) + ['tab-komite' => count($tahap) + 1];
      @endphp
      <div class="nav-tabs-custom kpmi-tahap">
         <ul class="nav nav-tabs">
            <li class="active">
               <a href="#tab-analisa" data-tab>
                  {{ $nomor['tab-analisa'] }}. Analisa Kredit
                  @if ($analisa) <i class="fa fa-check-circle text-green" title="Analisa sudah tersimpan"></i> @endif
               </a>
            </li>
            <li>
               <a href="#tab-dokumen" data-tab>
                  {{ $nomor['tab-dokumen'] }}. Analisa Dokumen
                  <span class="label label-default" id="tab-dokumen-jumlah">0/{{ count($dokumen['daftar']) }}</span>
               </a>
            </li>
            @if ($pakaiAgunan)
               <li>
                  <a href="#tab-agunan" data-tab>
                     {{ $nomor['tab-agunan'] }}. Agunan
                     @if ($statusAgunan['kurang'])
                        <i class="fa fa-exclamation-circle text-yellow" title="Agunan belum lengkap"></i>
                     @else
                        <i class="fa fa-check-circle text-green" title="Agunan lengkap"></i>
                     @endif
                  </a>
               </li>
            @endif
            <li>
               <a href="#tab-memorandum" data-tab>{{ $nomor['tab-memorandum'] }}. Memorandum</a>
            </li>
            <li>
               <a href="#tab-administrasi" data-tab>{{ $nomor['tab-administrasi'] }}. Biaya Administrasi</a>
            </li>
            <li>
               <a href="#tab-komite" data-tab>
                  {{ $nomor['tab-komite'] }}. Pengajuan Komite
                  @if ($pengajuan->tracking === 'Persetujuan Komite') <i class="fa fa-check-circle text-green" title="Sudah dikirim ke Komite"></i> @endif
               </a>
            </li>
         </ul>

         <div class="tab-content">
            <div class="tab-pane active" id="tab-analisa">
               @include('kpmi.amaterasu.tab.analisa')
            </div>

            <div class="tab-pane" id="tab-dokumen">
               @include('kpmi.amaterasu.tab.dokumen')
            </div>

            @if ($pakaiAgunan)
               <div class="tab-pane" id="tab-agunan">
                  @include('kpmi.amaterasu.tab.agunan')
               </div>
            @endif

            <div class="tab-pane" id="tab-memorandum">
               @include('kpmi.amaterasu.tab.memorandum')
            </div>

            <div class="tab-pane" id="tab-administrasi">
               @include('kpmi.amaterasu.tab.administrasi')
            </div>

            <div class="tab-pane" id="tab-komite">
               @include('kpmi.amaterasu.tab.komite')
            </div>
         </div>
      </div>

      <form id="form-komite" method="POST" action="{{ route('kpmi.amaterasi.komite', $kodeRoute) }}">
         @csrf
      </form>
   </section>
</div>
@endsection

@push('myscript')
<script src="{{ asset('assets/js/myscript/kpmi_amaterasu.js') }}"></script>
@endpush