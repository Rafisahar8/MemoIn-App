class Memo {
  final String id;
  final String tanggalMemo, nomorMemo, idPelanggan, namaPelanggan, jenisPelanggan, tarif, daya;
  final String nomorMeterLama;
  final String jenisGangguan, kondisi, sisaToken, tokenBelumDiEntry, jenisMemo;
  final String petugas, nomorTelepon, nomorAgenda, nomorMeterBaru, petugasPemasangan, tanggalPasang, status;
  const Memo({this.id='', this.tanggalMemo='', this.nomorMemo='', this.idPelanggan='', this.namaPelanggan='', this.jenisPelanggan='Pascabayar', this.tarif='', this.daya='', this.nomorMeterLama='', this.jenisGangguan='', this.kondisi='', this.sisaToken='', this.tokenBelumDiEntry='', this.jenisMemo='Meter', this.petugas='', this.nomorTelepon='', this.nomorAgenda='', this.nomorMeterBaru='', this.petugasPemasangan='', this.tanggalPasang='', this.status='Belum Selesai'});
  factory Memo.fromMap(Map<String, dynamic> m) => Memo(
    id: '${m['id'] ?? ''}', tanggalMemo: '${m['tanggal_memo'] ?? ''}', nomorMemo: '${m['nomor_memo'] ?? ''}', idPelanggan: '${m['id_pelanggan'] ?? ''}', namaPelanggan: '${m['nama_pelanggan'] ?? ''}', jenisPelanggan: '${m['jenis_pelanggan'] ?? 'Pascabayar'}', tarif: '${m['tarif'] ?? ''}', daya: '${m['daya'] ?? ''}', nomorMeterLama: '${m['nomor_meter_lama'] ?? ''}', jenisGangguan: '${m['jenis_gangguan'] ?? ''}', kondisi: '${m['kondisi'] ?? ''}', sisaToken: '${m['sisa_token'] ?? ''}', tokenBelumDiEntry: '${m['token_belum_di_entry'] ?? ''}', jenisMemo: '${m['jenis_memo'] ?? 'Meter'}', petugas: '${m['petugas'] ?? ''}', nomorTelepon: '${m['nomor_telepon'] ?? ''}', nomorAgenda: '${m['nomor_agenda'] ?? ''}', nomorMeterBaru: '${m['nomor_meter_baru'] ?? ''}', petugasPemasangan: '${m['petugas_pemasangan'] ?? ''}', tanggalPasang: '${m['tanggal_pasang'] ?? ''}', status: '${m['tanggal_pasang'] ?? ''}'.trim().isNotEmpty ? 'Selesai' : '${m['status'] ?? 'Belum Selesai'}',
  );
  Map<String, dynamic> toMap() => {
    'id_pelanggan': idPelanggan, 'nama_pelanggan': namaPelanggan, 'jenis_pelanggan': jenisPelanggan, 'tarif': tarif, 'daya': daya,
    'nomor_meter_lama': nomorMeterLama,
    'tanggal_memo': tanggalMemo, 'nomor_memo': nomorMemo, 'jenis_gangguan': jenisGangguan, 'kondisi': kondisi,
    'sisa_token': sisaToken, 'token_belum_di_entry': tokenBelumDiEntry,
    'jenis_memo': jenisMemo, 'petugas': petugas, 'nomor_telepon': nomorTelepon, 'nomor_agenda': nomorAgenda,
    'nomor_meter_baru': nomorMeterBaru, 'petugas_pemasangan': petugasPemasangan.isEmpty ? null : petugasPemasangan,
    'tanggal_pasang': tanggalPasang.isEmpty ? null : tanggalPasang, 'status': tanggalPasang.isNotEmpty ? 'Selesai' : 'Belum Selesai',
  };
  Memo copyWith({String? id, String? tanggalMemo, String? nomorMemo, String? idPelanggan, String? namaPelanggan, String? jenisPelanggan, String? tarif, String? daya, String? nomorMeterLama, String? jenisGangguan, String? kondisi, String? sisaToken, String? tokenBelumDiEntry, String? jenisMemo, String? petugas, String? nomorTelepon, String? nomorAgenda, String? nomorMeterBaru, String? petugasPemasangan, String? tanggalPasang, String? status}) => Memo(id:id??this.id, tanggalMemo:tanggalMemo??this.tanggalMemo, nomorMemo:nomorMemo??this.nomorMemo, idPelanggan:idPelanggan??this.idPelanggan, namaPelanggan:namaPelanggan??this.namaPelanggan, jenisPelanggan:jenisPelanggan??this.jenisPelanggan, tarif:tarif??this.tarif, daya:daya??this.daya, nomorMeterLama:nomorMeterLama??this.nomorMeterLama, jenisGangguan:jenisGangguan??this.jenisGangguan, kondisi:kondisi??this.kondisi, sisaToken:sisaToken??this.sisaToken, tokenBelumDiEntry:tokenBelumDiEntry??this.tokenBelumDiEntry, jenisMemo:jenisMemo??this.jenisMemo, petugas:petugas??this.petugas, nomorTelepon:nomorTelepon??this.nomorTelepon, nomorAgenda:nomorAgenda??this.nomorAgenda, nomorMeterBaru:nomorMeterBaru??this.nomorMeterBaru, petugasPemasangan:petugasPemasangan??this.petugasPemasangan, tanggalPasang:tanggalPasang??this.tanggalPasang, status:status??this.status);
}
