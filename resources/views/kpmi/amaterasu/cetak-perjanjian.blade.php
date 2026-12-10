<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Surat Perjanjian Kredit KPMI Amaterasu</title>
    <style>
        @page {
            size: A4;
            margin-top: 1.0cm;
            margin-bottom: 1.5cm;
            margin-left: 0cm;
            margin-right: 0cm;
        }

        body {
            margin: 0;
            /* font-family: 'Calibri', serif; */
            font-family: "Times New Roman", Times, serif;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            /* border: 1px solid #000000; */
            /* Menambahkan border ke seluruh tabel */
        }

        th,
        td {
            padding: 1px;
            text-align: left;
            /* Menambahkan border pada sisi kanan sel */
        }

        .br-1 {
            border-bottom: 1px solid #000000;
            border-right: 1px solid #000000;
        }

        th:last-child,
        td:last-child {
            border-right: none;
            /* Menghapus border kanan pada sel terakhir setiap baris */
        }

        th {
            background-color: #f2f2f2;
        }

        input {
            border: none;
        }

        .text-center {
            text-align: center;
        }

        .text-hg {
            background-color: #f4ff81;
            color: #000;
            display: inline;
        }

        .content {
            width: 100%;
            max-width: 100%;
            padding: 20px;
            box-sizing: border-box;
            text-align: justify;
        }

        @media print {
            body {
                font-size: 10pt;
            }

            .header {
                width: 80%;
                margin-top: 0cm;
                margin-left: 2cm;
            }

            hr {
                position: relative;
                z-index: 5;
                border: 1px solid #161717;
                border-style: double;
                width: 100%;
                margin-left: 0cm;
            }

            .content {
                margin-top: -2cm;
                padding-top: 1.5cm;
                padding-bottom: 1.5cm;
                padding-left: 2cm;
                padding-right: 2cm;
            }
        }
    </style>
</head>

<body>

    <table>
        <thead>
            <tr>
                <td>
                    <div class="header">
                        <img src="{{ asset('assets/img/pba.png') }}" style="width:200px;">
                        <hr>
                    </div>
                </td>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td>
                    <div class="content">

                        <h4 style="text-align: center;font-size: 12pt;">
                            <u>PERJANJIAN KREDIT</u> <br>
                            No. <font class="text-hg">{{ $data->no_spk }}</font>
                        </h4>

                        Pada hari ini {{ $data->hari }}, tanggal {{ $data->tgl_bln_thn }} telah disepakati Perjanjian
                        Kredit oleh dan
                        antara :

                        <table>
                            <tr>
                                <td width="2%">I. </td>
                                <td width="15%">Nama</td>
                                <td class="text-center" width="1%"> : </td>
                                <td class="text-hg">{{ $data->nama_nasabah }}</td>
                            </tr>
                            <tr>
                                <td></td>
                                <td>Pekerjaan</td>
                                <td class="text-center" width="1%"> : </td>
                                <td>{{ $data->nama_pekerjaan }}</td>
                            </tr>
                            <tr>
                                <td></td>
                                <td>Tanda Pengenal</td>
                                <td class="text-center"> : </td>
                                <td>KTP Nomor : <font class="text-hg">{{ $data->no_identitas }}</font>
                                </td>
                            </tr>
                            <tr>
                                <td></td>
                                <td style="vertical-align: text-top;">Alamat</td>
                                <td class="text-center" style="vertical-align: text-top;"> : </td>
                                <td class="text-hg">{{ $data->alamat_ktp }}</td>
                            </tr>
                            <tr>
                                <td></td>
                                <td colspan="3" style="text-align: justify;">
                                    Dalam melakukan tindakan hukum tersebut dibawah ini telah mendapat persetujuan dari
                                    <font class="text-hg">{{ $data->status_pendamping }}</font> bernama
                                    <font class="text-hg">{{ $data->nama_pendamping }}</font> yang ikut serta
                                    menandatangani perjanjian
                                    ini. Untuk selanjutnya disebut PEMINJAM.
                                </td>
                            </tr>

                            <tr>
                                <td style="vertical-align: text-top;">II. </td>
                                <td colspan="3" style="text-align: justify;">
                                    MOHAMAD MUKSIN dalam hal ini bertindak dalam jabatannya selaku Direktur Utama
                                    berdasarkan Anggaran
                                    Dasar Perseroan Terbatas Bank Perekonomian Rakyat Bangunarta beserta
                                    perubahan-perubahannya
                                    dan yang terakhir termaktub dalam Akta Penegasan Pernyataan Keputusan Rapat
                                    Perseroan Terbatas “PT.
                                    Bank Perekonomian Rakyat Bangunarta” tanggal 03-06-2026 ( tiga juni dua
                                    ribu dua puluh enam
                                    ) nomor 01, yang dibuat dihadapan NANA SAPTUNAH ZUHRI, S.H., M.Kn, Notaris Kabupaten
                                    Subang, yang
                                    telah mendapat persetujuan Kementrian Hukum Republik Indonesia
                                    tanggal 08-06-2026
                                    ( delapan juni dua ribu dua puluh enam ) nomor: AHU-AH.01.03.0160462
                                    Tahun 2026,
                                    karenanya untuk dan atas nama serta sah mewakili Perseroan Terbatas Bank
                                    Perekonomian Rakyat
                                    Bangunarta berkantor pusat di Pamanukan, dengan alamat di Jl. Haji Iksan No. 89,
                                    Desa Mulyasari,
                                    Kecamatan Pamanukan, Kabupaten Subang. Untuk selanjutnya disebut BANK.
                                </td>
                            </tr>
                        </table>

                        <p style="text-align: justify;">
                            PEMINJAM dan BANK secara bersama-sama selanjutnya disebut PARA PIHAK.
                        </p>

                        <p style="text-align: justify;">
                            Bahwa guna keperluan {{ $data->penggunaan_debitur }} PEMINJAM telah mengajukan permohonan
                            pinjam uang
                            secara tertulis kepada BANK tanggal {{ $data->tgl_pengajuan }} dan BANK telah memberi
                            persetujuan secara
                            tertulis pada tanggal {{ $data->keputusan_komite }} dengan ketentuan pokok yang telah
                            disetujui PEMINJAM.
                            Ketentuan pokok tersebut akan diuraikan lebih lanjut dalam ketentuan dan syarat-syarat
                            perjanjian kredit
                            dalam pasal-pasal sebagai berikut :
                        </p>

                        <p style="text-align: justify;">
                            <center>
                                Pasal 1 <br>
                                FASILITAS PINJAMAN
                            </center>
                            BANK setuju untuk memberikan fasilitas pinjaman kepada PEMINJAM berupa pinjaman uang sebesar
                            <font class="text-hg">{{ 'Rp. ' . ' ' . number_format($data->plafon, 0, ',', '.') }}</font>
                            ( <font class="text-hg" style="text-transform: capitalize;">
                                {{ Riskihajar\Terbilang\Facades\Terbilang::make($data->plafon) }}</font> Rupiah) yang
                            akan
                            dipindah
                            bukukan kedalam Rekening Tabungan PEMINJAM yang ada di BANK.
                        </p>

                        <p style="text-align: justify;">
                            <center>
                                Pasal 2 <br>
                                BUNGA
                            </center>
                            Atas pinjaman tersebut diatas, PEMINJAM wajib membayar kepada BANK :
                        <ol style="text-align: justify;margin-top:-1px;margin-left: -25px;">
                            <li>
                                Bunga sebesar <font class="text-hg">{{ $data->suku_bunga }} % </font> pertahun dihitung
                                secara merata setiap bulannya.
                            </li>
                            <li>
                                <font class="text-hg">Provisi sebesar
                                    {{ 'Rp. ' . ' ' . number_format($data->provisi, 0, ',', '.') }},-
                                </font> ( <font class="text-hg" style="text-transform: capitalize;">
                                    {{ Riskihajar\Terbilang\Facades\Terbilang::make($data->provisi) }}</font> Rupiah)
                                <font class="text-hg">
                                    dan Biaya Administrasi
                                    sebesar {{ 'Rp. ' . ' ' . number_format($data->administrasi, 0, ',', '.') }},
                                </font>- ( <font class="text-hg" style="text-transform: capitalize;">
                                    {{ Riskihajar\Terbilang\Facades\Terbilang::make($data->administrasi) }}</font>
                                Rupiah) didebetkan
                                dari
                                Rekening Tabungan PEMINJAM yang ada pada BANK.
                            </li>
                        </ol>

                        </p>

                        @php
                            $total_jwt = $data->jangka_waktu ?? ((int)$data->jwt + (int)$data->grace_period);
                            $grace_period = (int)$data->grace_period;
                            $mulai_bulan_pokok = $grace_period + 1;
                        @endphp
                        <p style="text-align: justify;">
                            <center>
                                Pasal 3 <br>
                                JANGKA WAKTU DAN ANGSURAN PINJAMAN
                            </center>
                        <ol style="text-align: justify;margin-top:-1px;margin-left: -25px;">
                            <li>
                                Pembayaran angsuran pokok dan bunga atas jumlah pinjaman yang terutang oleh PEMINJAM kepada BANK (selanjutnya disebut “Angsuran”) dilakukan selama jangka waktu kredit <font class="text-hg">{{ $total_jwt }}</font> ( <font class="text-hg" style="text-transform: capitalize;">{{ Riskihajar\Terbilang\Facades\Terbilang::make($total_jwt) }}</font> ) bulan, dengan ketentuan diberikan masa tenggang pembayaran angsuran pokok (grace period) selama <font class="text-hg">12</font> ( <font class="text-hg">{{ Riskihajar\Terbilang\Facades\Terbilang::make(12) }}</font> ) bulan pertama sejak tanggal pencairan kredit. Selama masa tenggang tersebut, PEMINJAM tetap wajib membayar bunga kredit setiap tanggal <font class="text-hg">{{ $data->tgl_jth }}</font> ( selanjutnya disebut tanggal angsuran ). Selanjutnya, mulai bulan ke-<font class="text-hg">13</font> ( <font class="text-hg"> ketiga belas </font> ) sampai dengan berakhirnya jangka waktu kredit pada bulan ke-<font class="text-hg">{{ $total_jwt }}</font> ( <font class="text-hg">ke{{ Riskihajar\Terbilang\Facades\Terbilang::make($total_jwt) }}</font> ), PEMINJAM wajib membayar angsuran pokok dan bunga secara bulanan sampai dengan seluruh kewajiban kredit PEMINJAM kepada BANK dinyatakan lunas.
                            </li>
                            <li>
                                Jumlah kewajiban angsuran pokok dan bunga diuraikan dalam Rincian Jadwal Angsuran sebagaimana terlampir, yang merupakan suatu kesatuan yang tidak terpisahkan dengan Perjanjian Kredit ini.
                            </li>
                            <li>
                                Semua pembayaran dapat dilakukan PEMINJAM dikantor BANK dengan menunjukkan kartu angsuran dan PEMINJAM akan memperoleh bukti pembayaran dari BANK atau pembayaran dilakukan melalui transfer ke Rekening milik BANK yang tercantum dalam kartu angsuran pinjaman melalui mekanisme <i>virtual account</i>. Apabila PEMINJAM melakukan pembayaran angsuran pinjaman melalui transfer ke rekening Bank yang tercantum dalam kartu angsuran pinjaman maka setelah dana diterima direkening Bank baru dapat diakui sebagai pembayaran angsuran pinjaman dan bukti transfer yang sah dapat diakui sebagai bukti pembayaran angsuran pinjaman.
                            </li>
                            <li>
                                PEMINJAM menyetujui bahwa pembukuan BANK selalu menjadi dasar untuk menetapkan jumlah hutang yang wajib dibayar oleh PEMINJAM kepada BANK berdasarkan Perjanjian Kredit ini, baik jumlah pokok, bunga, denda, provisi, biaya teguran/peringatan akibat PEMINJAM ingkar janji, biaya penafsiran, penyimpanan, pemeliharaan serta biaya pemeriksaan barang-barang jaminan, dan PEMINJAM akan menerima baik perhitungan yang dibuat dan diberikan oleh BANK diatas dengan tanpa mengurangi hak PEMINJAM untuk membuktikan sebaliknya, dan apabila ada catatan BANK yang tidak benar, BANK akan melakukan pembetulan.
                            </li>
                        </ol>
                        </p>

                        <p style="text-align: justify;">
                            <center>
                                Pasal 4 <br>
                                TANGGUNG JAWAB DAN KEWAJIBAN PEMINJAM
                            </center>
                        <ol style="text-align: justify;margin-top:-1px;margin-left: -25px;">
                            <li>
                                PEMINJAM bertanggung jawab sepenuhnya atas pembayaran kembali seluruh kewajiban pinjaman kepada BANK, yang meliputi pokok pinjaman, bunga, dan biaya-biaya lain yang sah sesuai dengan ketentuan dalam Perjanjian Kredit ini.
                            </li>
                            <li>
                                PEMINJAM menyatakan bahwa fasilitas pinjaman yang diberikan oleh BANK merupakan pinjaman tanpa agunan, sehingga tidak terdapat penyerahan atau pengikatan jaminan kebendaan dalam Perjanjian Kredit ini. Pemberian fasilitas pinjaman tanpa agunan tidak menghapus kewajiban PEMINJAM untuk membayar dan melunasi seluruh kewajibannya kepada BANK sesuai dengan jangka waktu dan ketentuan yang telah disepakati.
                            </li>
                            <li>
                                PEMINJAM wajib menjaga komunikasi dan memberikan informasi yang benar kepada BANK selama kewajiban kredit belum dinyatakan lunas, termasuk informasi mengenai alamat tempat tinggal, nomor kontak, status pekerjaan, dan perubahan data lain yang relevan terhadap pelaksanaan kewajiban pembayaran kredit.
                            </li>
                            <li>
                                Apabila PEMINJAM mengalami perubahan status pekerjaan, pemutusan hubungan kerja, kepulangan ke Indonesia, atau keadaan lain yang berpotensi memengaruhi kemampuan pembayaran angsuran, PEMINJAM wajib memberitahukan secara tertulis kepada BANK dalam waktu yang wajar sejak terjadinya perubahan tersebut.
                            </li>
                            <li>
                                Dalam hal PEMINJAM tidak memenuhi kewajiban pembayaran sesuai dengan Perjanjian Kredit ini, BANK berhak melakukan penagihan dan menempuh upaya penyelesaian kredit sesuai dengan ketentuan Perjanjian Kredit dan peraturan perundang-undangan yang berlaku.
                            </li>
                            <li>
                                PEMINJAM tetap berkewajiban menyelesaikan seluruh kewajiban kredit sampai dengan dinyatakan lunas oleh BANK, meskipun terjadi perubahan status pekerjaan, berakhirnya kontrak kerja, kepulangan ke Indonesia, atau keadaan lainnya yang memengaruhi penghasilan PEMINJAM.
                            </li>
                        </ol>
                        </p>

                        <p style="text-align: justify;">
                            <center>
                                Pasal 5 <br>
                                DENDA
                            </center>
                            Dalam hal PEMINJAM tidak membayar angsuran dan setoran bunga tepat pada waktunya sebagaimana telah ditentukan dalam Pasal 2 perjanjian kredit ini, oleh sebab itu PEMINJAM dikenakan denda sebesar <font class="text-hg">{{ $data->b_denda }} %</font> perhari keterlambatan dari jumlah angsuran dan setoran bunga yang menjadi kewajibannya.
                        </p>

                        <p style="text-align: justify;">
                            <center>
                                Pasal 6 <br>
                                PELUNASAN SEBELUM JATUH TEMPO
                            </center>
                            PEMINJAM berhak untuk melunasi pinjaman sewaktu-waktu sebelum jatuh tempo pada hari dan jam kerja, melunasi baik pokok, bunga, hutang denda dan biaya-biaya yang sudah terjadi yang timbul karena adanya perjanjian ini, sesuai jadwal angsuran pinjaman ditambah dengan penalti pelunasan sebesar 1 bulan bunga bulan berikutnya dari fasilitas kredit / plafon kredit.
                        </p>

                        <p style="text-align: justify;">
                            <center>
                                Pasal 7 <br>
                                KEWENANGAN BANK
                            </center>
                            PEMINJAM karena sebab apapun juga masih berhutang kepada BANK, dengan ini menyetujui dan mengizinkan BANK:
                        <ol style="text-align: justify;margin-top:-1px;margin-left: -25px;">
                            <li>
                                Memeriksa keadaan PEMINJAM dan memantau perkembangan proses pendidikan, pelatihan, serta persiapan keberangkatan Pekerja Migran Indonesia (PMI), termasuk melakukan verifikasi kepada lembaga pendidikan atau pelatihan dan/atau pihak terkait lainnya apabila dianggap perlu oleh BANK.
                            </li>
                            <li>
                                Menelepon dan/atau mengunjungi PEMINJAM atau pasangan PEMINJAM tanpa pembatasan jam/waktu dan hari pada nomor telepon PEMINJAM atau pasangan PEMINJAM pada domisili yang telah ditetapkan dalam Perjanjian Kredit ini, atau pada tempat/domisili senyatanya PEMINJAM atau pengganti PEMINJAM atau pada tempat tinggal lain yang diketahui oleh BANK.
                            </li>
                            <li>
                                Apabila PEMINJAM sulit dihubungi atau sulit ditemui pada nomor telepon PEMINJAM/pasangan PEMINJAM atau pada domisili yang telah dipilih dalam Perjanjian Kredit ini atau domisili nyata PEMINJAM yang diketahui oleh BANK, BANK dapat menghubungi dan/atau menemui PEMINJAM/pasangan PEMINJAM pada nomor atau pada tempat kerja/perusahaan PEMINJAM/pasangan PEMINJAM, satu dan lain untuk menjaga kesinambungan komunikasi atau efektivitas pemberitahuan/penyampaian informasi yang berkaitan dengan pinjaman, pengelolaan pinjaman dan/atau jaminan/agunan, atau proses penyelesaian pinjaman/agunan.
                            </li>
                        </ol>
                        </p>

                        <p style="text-align: justify;">
                            <center>
                                Pasal 8 <br>
                                KEADAAN INGKAR JANJI
                            </center>
                            PEMINJAM dengan ini mengijinkan kepada BANK bahwa selama PEMINJAM karena sebab apapun juga masih berhutang kepada BANK maka PEMINJAM :
                        <ol style="text-align: justify;margin-top:-1px;margin-left: -25px;">
                            <li>
                                PEMINJAM menyatakan semua data dan informasi yang diberikannya pada Bank adalah benar dan PEMINJAM benjanji untuk melaksanakan semua kewajibannya terkait pinjamannya ini dengan baik, namun apabila ternyata :
                                <ol type="a" style="margin-left: -25px;">
                                    <li>
                                        PEMINJAM tidak membayar baik pokok dan atau bunga sesuai jadwal angsuran,
                                    </li>
                                    <li>
                                        PEMINJAM tidak bisa melunasi seluruh pinjamannya tepat pada waktunya,
                                    </li>
                                    <li>
                                        PEMINJAM memberikan data, dokumen, atau informasi yang tidak benar atau menyesatkan yang memengaruhi pemberian kredit; dan/atau
                                    </li>
                                    <li>
                                        PEMINJAM melanggar dan atau tidak melaksanakan kewajiban yang disyaratkan dalam perjanjian ini. Maka PARA PIHAK sepakat menyatakan PEMINJAM dalam keadaan ingkar janji.
                                    </li>
                                </ol>
                            </li>
                            <li>
                                Dalam hal PEMINJAM melakukan ingkar janji, BANK berhak melakukan upaya penagihan secara patut dan sesuai ketentuan yang berlaku, antara lain melalui telepon, pesan tertulis, kunjungan kepada PEMINJAM, serta penyampaian surat pemberitahuan, surat teguran, surat peringatan, atau somasi sesuai kebutuhan dan prosedur internal BANK.
                            </li>
                            <li>
                                Dalam hal terjadi ingkar janji, BANK berhak meminta PEMINJAM untuk segera menyelesaikan kewajiban yang telah jatuh tempo dan/atau seluruh kewajiban pinjaman sesuai dengan ketentuan dalam Perjanjian Kredit ini dan peraturan perundang-undangan yang berlaku.
                            </li>
                            <li>
                                Karena fasilitas pinjaman ini diberikan tanpa agunan, PEMINJAM tetap bertanggung jawab secara pribadi atas seluruh kewajiban pembayaran kredit, termasuk pokok, bunga, dan biaya lain yang sah sesuai Perjanjian Kredit. Apabila PEMINJAM tidak memenuhi kewajibannya, BANK berhak menempuh upaya penyelesaian dan/atau langkah hukum yang tersedia berdasarkan ketentuan yang berlaku.
                            </li>
                            <li>
                                Pelaksanaan hak BANK sebagaimana dimaksud dalam Pasal ini tidak menghapus kewajiban PEMINJAM untuk melunasi seluruh kewajiban kreditnya sampai dinyatakan lunas oleh BANK.
                            </li>
                        </ol>
                        </p>

                        <p style="text-align: justify;">
                            <center>
                                Pasal 9 <br>
                                ASURANSI DAN SUBROGASI
                            </center>
                        <ol style="text-align: justify;margin-top:-1px;margin-left: -25px;">
                            <li>
                                PEMINJAM mengetahui dan setuju bahwa penutupan asuransi terkait dengan pinjaman ini, pada polisnya akan dipasangsyarat <i>BANKER’s Clouse</i> yaitu apabila ada pembayaran dari asuransi akan diterima terlebih dahulu oleh BANK untuk membayar jumlah seluruh hutang PEMINJAM, apabila ada kelebihan akan dikembalikan pada PEMINJAM, apabila terjadi kekurangan maka BANK berhak menagih kekurangannya pada PEMINJAM.
                            </li>
                            <li>
                                PEMINJAM mengetahui dan menyetujui bahwa BANK berhak, sesuai dengan ketentuan peraturan perundang-undangan yang berlaku, untuk melakukan pengalihan piutang dan/atau hak tagih atas kewajiban kredit PEMINJAM kepada pihak lain, termasuk melalui mekanisme <i>cessie</i>, subrogasi apabila memenuhi persyaratan hukum atau mekanisme pengalihan hak lainnya yang sah. Pengalihan tersebut dapat dilakukan antara lain dalam rangka penyelesaian kredit, restrukturisasi, kerja sama pembiayaan, atau tindakan lain yang sah menurut hukum. Sehubungan dengan pengalihan tersebut, PEMINJAM wajib memenuhi kewajiban pembayaran kepada pihak yang berhak menerima pengalihan piutang setelah pengalihan diberitahukan atau diakui sesuai dengan ketentuan hukum yang berlaku. Pengalihan piutang tidak menghapus atau mengurangi kewajiban PEMINJAM yang masih terutang, dan pelaksanaannya wajib memperhatikan hak PEMINJAM serta ketentuan peraturan perundang-undangan yang berlaku.
                            </li>
                        </ol>
                        </p>


                        <p style="text-align: justify;">
                            <center>
                                Pasal 10 <br>
                                DOMISILI DAN PEMBERITAHUAN
                            </center>
                            Para PIHAK dengan ini menyatakan bahwa :
                        <ol style="text-align: justify;margin-top:-1px;margin-left: -25px;">
                            <li>
                                Alamat BANK dan PEMINJAM sebagaimana tercantum pada awal Perjanjian Kredit ini merupakan
                                alamat tetap
                                bagi masing-masing PIHAK, dan secara sah dipergunakan untuk segala surat menyurat atau
                                komunikasi
                                diantara PARA PIHAK.
                            </li>
                            <li>
                                Apabila ada perubahan alamat maka para PIHAK wajib memberitahukan secara tertulis alamat
                                barunya kepada
                                pihak lainnya paling lambat 7 ( Tujuh ) hari sejak terjadinya perubahan alamat.
                            </li>
                            <li>
                                Selama tidak terdapat pemberitahuan tentang perubahan alamat sebagaimana dimaksud pada
                                ayat 2 pasal ini,
                                maka untuk surat menyurat atau komunikasi yang dilakukan ke alamat yang tercantum pada
                                awal Perjanjian
                                Kredit dianggap sah menurut hukum.
                            </li>
                        </ol>
                        </p>

                        <p style="text-align: justify;">
                            <center>
                                Pasal 11 <br>
                                DOMISILI HUKUM YANG BERLAKU
                            </center>
                        <ol style="text-align: justify;margin-top:-1px;margin-left: -25px;">
                            <li>
                                Dalam hal terjadi perbedaan pendapat dalam memahami atau menafsirkan bagian-bagian dari
                                isi perjanjian
                                atau terjadi perselisihan dalam melaksanakan perjanjian ini, maka para PIHAK sepakat
                                untuk menyelesaikan
                                secara musyawarah dan mufakat.
                            </li>
                            <li>
                                Apabila penyelesaian secara musyawarah dan mufakat tidak dapat menyelesaikan
                                permasalahan maka para
                                PIHAK sepakat untuk memilih domisili hukum di kantor Panitera Pengadilan Negeri Subang.
                            </li>
                        </ol>
                        </p>

                        <p style="text-align: justify;">
                            <center>
                                Pasal 12 <br>
                                KETENTUAN PASAL PENUTUP
                            </center>
                        <ol style="text-align: justify;margin-top:-1px;margin-left: -25px;">
                            <li>
                                Perjanjian kredit ini merupakan perjanjian yang tidak dapat dipisahkan dengan perjanjian
                                yang dibuat
                                dikemudian hari oleh PARA PIHAK baik berupa penambahan, perpanjangan maupun
                                perubahan-perubahan lainnya
                                dan kuasa-kuasa yang dibuat tersendiri dari perjanjian kredit ini adalah merupakan
                                bagian terpenting dan
                                tidak dapat dipisah-pisahkan dari perjanjian ini yang tidak akan dibuat tanpa adanya
                                kuasa-kuasa
                                tersebut. Dan karenanya kuasa-kuasa tersebut dan kuasa yang ada dalam surat perjanjian
                                ini tidak dapat
                                dicabut kembali dan tidak akan berakhir karena sebab-sebab apapun juga, selama
                                perjanjian ini
                                berlangsung dan selama PEMINJAM belum melunasi seluruh hutangnya kepada BANK.
                            </li>
                            <li>
                                PEMINJAM telah membaca dan memahami seluruh ketentuan yang ada dalam Perjanjian Kredit
                                dan Syarat dan
                                Ketentuan Umum Pemberian Fasilitas Kredit serta PEMINJAM memperoleh informasi yang jelas
                                dan benar
                                tentang Fasilitas kredit yang diberikan oleh BANK kepada PEMINJAM.
                            </li>
                            <li>
                                Perjanjian kredit ini telah disesuaikan dengan Ketentuan Perundangan-undangan termasuk
                                Ketentuan
                                Peraturan Otorisasi Jasa Keuangan.
                            </li>
                        </ol>
                        </p>

                        <p style="text-align: justify;">
                            Demikian perjanjian kredit ini dibuat, disetujui dan ditandatangani dalam keadaan sadar,
                            sehat jasmani dan
                            rohani dengan sebenar-benarnya tanpa ada paksaan dari pihak manapun oleh PARA PIHAK di
                            Pamanukan serta
                            dibuat salinan perjanjian ini bagi kedua belah pihak.
                        </p>

                        <table style="margin-top: -25px;">
                            <tr>
                                <td class="text-center" width="40%">
                                    B&nbsp;A&nbsp;N&nbsp;K
                                    <p style="margin-top:72px;"></p>
                                    MOHAMAD MUKSIN
                                    <br>
                                    &nbsp;
                                </td>
                                <td></td>
                                <td class="text-center" width="40%">
                                    <br>
                                    <br>
                                    P&nbsp;E&nbsp;M&nbsp;I&nbsp;N&nbsp;J&nbsp;A&nbsp;M
                                    <p style="margin-top:72px;"></p>
                                    <u style="text-transform: uppercase;">
                                        <font style="text-transform: uppercase;">{{ $data->nama_nasabah }}</font>
                                    </u>
                                    <br>
                                    <br>
                                    <br>
                                    M&nbsp;E&nbsp;N&nbsp;Y&nbsp;E&nbsp;T&nbsp;U&nbsp;J&nbsp;U&nbsp;I
                                </td>
                            </tr>

                            <tr>
                                <td class="text-center" width="40%">
                                    <p style="margin-top:72px;"></p>
                                    &nbsp;
                                    <br>
                                    SAKSI 2, <br>
                                    <p style="margin-top:60px;"></p>
                                    (<u>...........................................</u>)
                                </td>
                                <td></td>
                                <td class="text-center" width="40%">
                                    <p style="margin-top:72px;"></p>
                                    <u style="text-transform: uppercase;">
                                        <font style="text-transform: uppercase;">{{ $data->nama_pendamping }}</font>
                                    </u>
                                    <br>
                                    SAKSI 1, <br>
                                    <p style="margin-top:65px;"></p>
                                    (<u>...........................................</u>)
                                </td>
                            </tr>
                        </table>

                    </div>
                </td>
            </tr>
        </tbody>
    </table>

    <script>
        window.print();
    </script>
</body>

</html>
