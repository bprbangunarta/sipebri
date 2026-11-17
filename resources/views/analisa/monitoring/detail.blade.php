@extends('theme.app')
@section('title', 'Monitoring Staff Analis')

@section('content')
    <div class="content-wrapper">

        <section class="content">
            <div class="row">
                <div class="col-md-12">
                    <div class="box box-primary">
                        <div class="box-header with-border">
                            <i class="fa fa-cogs"></i>
                            <h3 class="box-title">DATA {{ $status }}</h3>

                            <div class="box-tools">
                                <form action="{{ route('monitoring.detail') }}" method="GET">
                                    <div class="input-group input-group-sm hidden-xs" style="width: 305px;">
                                        <input type="text" class="form-control text-uppercase pull-right"
                                            style="width: 180px;font-size:11.4px;" name="keyword" id="keyword"
                                            value="{{ request('keyword') }}" placeholder="Nama">
                                        <input type="hidden" name="user" value="{{ request('user', $user ?? '') }}">
                                        <input type="hidden" name="status" value="{{ request('status', $status ?? '') }}">
                                        <input type="hidden" name="name" value="{{ request('name', $name ?? '') }}">

                                        <div class="input-group-btn">
                                            <button type="submit" class="btn bg-blue">
                                                <i class="fa fa-search"></i>
                                            </button>
                                        </div>
                                    </div>
                                </form>
                            </div>
                        </div>

                        <div class="box-body" style="overflow: auto;white-space: nowrap;width: 100%;">
                            <table class="table table-responsive table-bordered text-uppercase" style="font-size: 12px;">
                                <thead>
                                    <tr class="bg-blue">
                                        <th class="text-center" width="3%">#</th>
                                        <th class="text-center">TANGGAL</th>
                                        <th class="text-center">KODE</th>
                                        <th class="text-center">NAMA DEBITUR</th>
                                        <th class="text-center">ALAMAT</th>
                                        <th class="text-center">WIL</th>
                                        <th class="text-center">PDK</th>
                                        <th class="text-center">PLAFON</th>
                                        <th class="text-center">JK</th>
                                        <th class="text-center">RATE</th>
                                        <th class="text-center">SURVEYOR</th>
                                        <th class="text-center">SURVEY</th>
                                        <th class="text-center">ANALISA</th>
                                        <th class="text-center">PUTUSAN</th>
                                        <th class="text-center">TGL NOTIF</th>
                                        <th class="text-center">REALISASI</th>
                                        <th class="text-center">PEND - SURVEI</th>
                                        <th class="text-center">SURVEI - ANALISA</th>
                                        <th class="text-center">ANALISA - PUTUSAN</th>
                                        <th class="text-center">PUTUSAN - NOTIF</th>
                                        <th class="text-center">NOTIF - REALISASI</th>
                                        <th class="text-center">TRACKING</th>
                                        <th class="text-center">STATUS</th>
                                        <th class="text-center">DEVIASI</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    @php
                                        $no = 1;
                                    @endphp
                                    @forelse ($data as $item)
                                        <tr class="text-uppercase">
                                            <td class="text-center">
                                                {{ $loop->iteration + $data->firstItem() - 1 }}
                                            </td>
                                            <td class="text-center">
                                                {{ \Carbon\Carbon::parse($item->tanggal)->format('d-m-Y') }}
                                            </td>
                                            <td class="text-center">{{ $item->kode_pengajuan }}</td>
                                            <td>{{ $item->nama_nasabah }}</td>
                                            <td>{{ $item->alamat_ktp }}</td>
                                            <td class="text-center">{{ $item->kantor_kode }}</td>
                                            <td class="text-center">{{ $item->produk_kode }}</td>
                                            <td class="text-right">{{ number_format($item->plafon, 0, ',', '.') }}</td>
                                            <td class="text-center">{{ $item->jangka_waktu }}</td>
                                            <td class="text-center">{{ $item->suku_bunga }}%</td>
                                            <td>{{ $item->nama_user }}</td>
                                            <td class="text-center">
                                                @if (is_null($item->tgl_survey))
                                                    -
                                                @else
                                                    {{ \Carbon\Carbon::parse($item->tgl_survey)->format('d-m-Y') }}
                                                @endif
                                            </td>
                                            <td class="text-center">
                                                @if (is_null($item->tgl_analisa))
                                                    -
                                                @else
                                                    {{ \Carbon\Carbon::parse($item->tgl_analisa)->format('d-m-Y') }}
                                                @endif
                                            </td>
                                            <td class="text-center">
                                                @if (is_null($item->tgl_persetujuan))
                                                    -
                                                @else
                                                    {{ \Carbon\Carbon::parse($item->tgl_persetujuan)->format('d-m-Y') }}
                                                @endif
                                            </td>
                                            <td class="text-center">
                                                @if (is_null($item->tgl_notif))
                                                    -
                                                @else
                                                    {{ \Carbon\Carbon::parse($item->tgl_notif)->format('d-m-Y') }}
                                                @endif

                                            </td>
                                            <td class="text-center">
                                                @if (is_null($item->tgl_realisasi))
                                                    -
                                                @else
                                                    {{ \Carbon\Carbon::parse($item->tgl_realisasi)->format('d-m-Y') }}
                                                @endif
                                            </td>
                                            <td class="text-center">{{ $item->deviasi_pend_survei }} Hari</td>
                                            <td class="text-center">{{ $item->deviasi_survei_analisa }} Hari</td>
                                            <td class="text-center">{{ $item->deviasi_analisa_persetujuan }} Hari</td>
                                            <td class="text-center">{{ $item->deviasi_persetujuan_notif }} Hari</td>
                                            <td class="text-center">{{ $item->deviasi_notif_realisasi }} Hari</td>
                                            <td class="text-center">
                                                @if (
                                                    $item->tracking == 'Proses Analisa' ||
                                                        $item->tracking == 'Naik Kasi' ||
                                                        $item->tracking == 'Naik Komite I' ||
                                                        $item->tracking == 'Naik Komite II' ||
                                                        $item->tracking == 'Naik Komite III')
                                                    {{ $item->tracking }}
                                                @elseif($item->tracking == 'Selesai' || $item->tracking == 'Realisasi')
                                                    {{ $item->tracking }}
                                                @endif
                                            </td>
                                            <td class="text-center">
                                                @if ($item->status == 'Disetujui' || $item->status == 'Ditolak' || $item->status == 'Dibatalkan')
                                                    {{ $item->status }}
                                                @elseif($item->tracking == 'Realisasi')
                                                    Disetujui
                                                @else
                                                    -
                                                @endif
                                            </td>
                                            <td class="text-center">
                                                {{-- 
                                                @if (in_array($item->deviasi, ['NOTIF EXPIRED', 'REGISTRATION EXPIRED']))
                                                    <b class="text-red">{{ $item->deviasi }}</b>
                                                @else
                                                    {{ $item->deviasi }}
                                                @endif
                                                --}}

                                                @php
                                                    $deviasi = $item->deviasi ?? '-';
                                                @endphp

                                                @if (in_array($deviasi, ['NOTIF EXPIRED', 'REGISTRATION EXPIRED']))
                                                    <b class="text-red">{{ $deviasi }}</b>
                                                @else
                                                    {{ $deviasi }}
                                                @endif

                                                {{-- @if ($item->status == 'Ditolak' || $item->status == 'Dibatalkan')
                                                    @php
                                                        $hari =
                                                            strtotime($item->tgl_persetujuan) -
                                                            strtotime($item->tanggal);
                                                        $hari = floor($hari / (60 * 60 * 24)); // Konversi detik ke hari
                                                    @endphp
                                                    <b class="text-red">{{ $hari }} hari</b>
                                                @elseif(!is_null($item->tgl_realisasi))
                                                    @php
                                                        $hari =
                                                            strtotime($item->tgl_realisasi) - strtotime($item->tanggal);
                                                        $hari = floor($hari / (60 * 60 * 24)); // Konversi detik ke hari
                                                    @endphp
                                                    <b class="text-green">{{ $hari }} hari</b>
                                                @else
                                                    @php
                                                        $hari = strtotime(now()) - strtotime($item->tanggal);
                                                        $hari = floor($hari / (60 * 60 * 24)); // Konversi detik ke hari
                                                    @endphp
                                                    <b class="text-red">{{ $hari }} hari</b>
                                                @endif --}}
                                            </td>
                                        </tr>
                                        @php
                                            $no++;
                                        @endphp
                                    @empty
                                        <tr>
                                            <td class="text-center" colspan="17">TIDAK ADA DATA</td>
                                        </tr>
                                    @endforelse
                            </table>
                        </div>

                        <div class="box-footer clearfix">
                            <div class="pull-left hidden-xs">
                                <button class="btn btn-default btn-sm">
                                    Showing {{ $data->firstItem() }} to {{ $data->lastItem() }} of {{ $data->total() }}
                                    entries
                                </button>
                            </div>

                            {{ $data->withQueryString()->onEachSide(0)->links('vendor.pagination.adminlte') }}
                        </div>

                    </div>
                </div>
            </div>
        </section>

    </div>
@endsection
