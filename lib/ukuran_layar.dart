/// Lebar jendela memakai NavigationRail (expanded M3)
const double batasLayarLebar = 840;

/// Lebar area konten grid: 2 kolom.
const double batasGridSedang = 600;

/// Lebar area konten grid: 4 kolom, di antaranya 3 kolom.
const double batasGridLebar = 900;

/// Lebar area detail mulai dari sini memakai susunan berdampingan.
const double batasDetailLebar = 700;

/// Tinggi tetap kartu destinasi di grid.
const double tinggiKartu = 220;

/// Menentukan jumlah kolom grid dari lebar area yang tersedia.
int jumlahKolom(double lebar) => switch (lebar) {
  < batasGridSedang => 2,
  < batasGridLebar => 3,
  _ => 4,
};
