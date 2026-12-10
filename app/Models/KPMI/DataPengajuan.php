<?php

namespace App\Models\KPMI;

use Illuminate\Database\Eloquent\Model;

class DataPengajuan extends Model
{
    protected $table   = 'data_pengajuan';
    protected $guarded = ['id'];

    /** Resort LPK yang kreditnya tanpa agunan; resort LPK lain memakai agunan. */
    public const RESORT_TANPA_AGUNAN = ['LPK01'];

    /**
     * Analisa kredit KPMI (scoring) dipakai produk KPM yang terdaftar pada resort LPK.
     * KPM tanpa resort tetap memakai alur analisa lama.
     */
    public static function pakaiAnalisaKpmi(?string $produk, ?string $resort): bool
    {
        return $produk === 'KPM' && trim((string) $resort) !== '';
    }

    /** Resort tanpa agunan memakai cetak notifikasi dan perjanjian kredit khusus KPMI. */
    public static function tanpaAgunan(?string $resort): bool
    {
        return in_array(trim((string) $resort), self::RESORT_TANPA_AGUNAN, true);
    }

    static function getPengajuan(string $kode_pengajuan)
    {
        return self::with('nasabah', 'produk', 'resort', 'pendamping')
            ->where('kode_pengajuan', $kode_pengajuan)
            ->first();
    }

    public function nasabah()
    {
        return $this->belongsTo(DataNasabah::class, 'nasabah_kode', 'kode_nasabah');
    }

    public function produk()
    {
        return $this->belongsTo(DataProduk::class, 'produk_kode', 'kode_produk');
    }

    public function resort()
    {
        return $this->belongsTo(DataResort::class, 'resort_kode', 'kode_resort');
    }

    public function analisa()
    {
        return $this->hasOne(DataAnalisa::class, 'pengajuan_kode', 'kode_pengajuan');
    }

    public function kebutuhanDana()
    {
        return $this->hasOne(DataKebutuhanDana::class, 'pengajuan_kode', 'kode_pengajuan');
    }

    public function memorandum()
    {
        return $this->hasOne(DataMemorandum::class, 'pengajuan_kode', 'kode_pengajuan');
    }

    public function administrasi()
    {
        return $this->hasOne(DataAdministrasi::class, 'pengajuan_kode', 'kode_pengajuan');
    }

    public function dokumen()
    {
        return $this->hasMany(DataDokumen::class, 'pengajuan_kode', 'kode_pengajuan');
    }

    public function pendamping()
    {
        return $this->belongsTo(DataPendamping::class, 'kode_pengajuan', 'pengajuan_kode');
    }
}
