const express = require('express');
const router = express.Router();
const pool = require('../config/database');

// GET /api/waste - Ambil semua data dengan filter opsional
router.get('/', async (req, res) => {
  try {
    const { tanggal, shift, mesin, produk } = req.query;
    
    let query = 'SELECT * FROM waste_log WHERE 1=1';
    const params = [];
    let paramIndex = 1;

    if (tanggal && tanggal !== 'ALL') {
      query += ` AND tanggal = $${paramIndex}`;
      params.push(tanggal);
      paramIndex++;
    }

    if (shift && shift !== 'ALL') {
      query += ` AND shift = $${paramIndex}`;
      params.push(shift);
      paramIndex++;
    }

    if (mesin && mesin !== 'ALL') {
      query += ` AND mesin = $${paramIndex}`;
      params.push(mesin);
      paramIndex++;
    }

    if (produk && produk !== 'ALL') {
      query += ` AND produk = $${paramIndex}`;
      params.push(produk);
      paramIndex++;
    }

    query += ' ORDER BY tanggal ASC, shift ASC';

    const result = await pool.query(query, params);
    res.json({
      success: true,
      data: result.rows,
      count: result.rows.length
    });
  } catch (error) {
    console.error('Error fetching data:', error);
    res.status(500).json({
      success: false,
      error: error.message
    });
  }
});

// GET /api/waste/filters - Ambil data untuk filter dropdown
router.get('/filters', async (req, res) => {
  try {
    // Ambil daftar tanggal unik
    const tanggalResult = await pool.query(
      'SELECT DISTINCT tanggal FROM waste_log ORDER BY tanggal ASC'
    );

    // Ambil daftar produk unik
    const produkResult = await pool.query(
      'SELECT DISTINCT produk FROM waste_log ORDER BY produk ASC'
    );

    res.json({
      success: true,
      data: {
        tanggal: tanggalResult.rows.map(r => r.tanggal),
        produk: produkResult.rows.map(r => r.produk),
        shift: ['PAGI', 'MALAM'],
        mesin: ['SPIRAL 1', 'SPIRAL 2', 'ISHIDA', 'AUTONIC']
      }
    });
  } catch (error) {
    console.error('Error fetching filters:', error);
    res.status(500).json({
      success: false,
      error: error.message
    });
  }
});

// GET /api/waste/kpi - Ambil data KPI
router.get('/kpi', async (req, res) => {
  try {
    const { tanggal, shift, mesin, produk } = req.query;
    
    let baseQuery = 'SELECT * FROM waste_log WHERE 1=1';
    const params = [];
    let paramIndex = 1;

    if (tanggal && tanggal !== 'ALL') {
      baseQuery += ` AND tanggal = $${paramIndex}`;
      params.push(tanggal);
      paramIndex++;
    }

    if (shift && shift !== 'ALL') {
      baseQuery += ` AND shift = $${paramIndex}`;
      params.push(shift);
      paramIndex++;
    }

    if (mesin && mesin !== 'ALL') {
      baseQuery += ` AND mesin = $${paramIndex}`;
      params.push(mesin);
      paramIndex++;
    }

    if (produk && produk !== 'ALL') {
      baseQuery += ` AND produk = $${paramIndex}`;
      params.push(produk);
      paramIndex++;
    }

    const dataResult = await pool.query(baseQuery, params);
    const data = dataResult.rows;

    // Hitung Total KG
    const totalKg = data.reduce((sum, item) => sum + parseFloat(item.kg), 0);

    // Hitung Mesin Paling Bermasalah
    const machineMap = {};
    data.forEach(item => {
      machineMap[item.mesin] = (machineMap[item.mesin] || 0) + parseFloat(item.kg);
    });
    
    let topMachine = null;
    let topMachineKg = 0;
    Object.entries(machineMap).forEach(([key, value]) => {
      if (value > topMachineKg) {
        topMachine = key;
        topMachineKg = value;
      }
    });

    // Hitung Produk Terbanyak Jatuh
    const productMap = {};
    data.forEach(item => {
      productMap[item.produk] = (productMap[item.produk] || 0) + parseFloat(item.kg);
    });
    
    let topProduct = null;
    let topProductKg = 0;
    Object.entries(productMap).forEach(([key, value]) => {
      if (value > topProductKg) {
        topProduct = key;
        topProductKg = value;
      }
    });

    // Hitung Tanggal Puncak
    const dateMap = {};
    data.forEach(item => {
      dateMap[item.tanggal] = (dateMap[item.tanggal] || 0) + parseFloat(item.kg);
    });
    
    let peakDate = null;
    let peakKg = 0;
    Object.entries(dateMap).forEach(([key, value]) => {
      if (value > peakKg) {
        peakDate = key;
        peakKg = value;
      }
    });

    res.json({
      success: true,
      data: {
        totalKg: totalKg.toFixed(2),
        topMachine: topMachine || 'N/A',
        topMachineKg: topMachineKg.toFixed(2),
        topProduct: topProduct || 'N/A',
        topProductKg: topProductKg.toFixed(2),
        peakDate: peakDate || 'N/A',
        peakKg: peakKg.toFixed(2)
      }
    });
  } catch (error) {
    console.error('Error fetching KPI:', error);
    res.status(500).json({
      success: false,
      error: error.message
    });
  }
});

// GET /api/waste/chart/trend - Data untuk Line Chart
router.get('/chart/trend', async (req, res) => {
  try {
    const { tanggal, shift, mesin, produk } = req.query;
    
    let baseQuery = 'SELECT * FROM waste_log WHERE 1=1';
    const params = [];
    let paramIndex = 1;

    if (tanggal && tanggal !== 'ALL') {
      baseQuery += ` AND tanggal = $${paramIndex}`;
      params.push(tanggal);
      paramIndex++;
    }

    if (shift && shift !== 'ALL') {
      baseQuery += ` AND shift = $${paramIndex}`;
      params.push(shift);
      paramIndex++;
    }

    if (mesin && mesin !== 'ALL') {
      baseQuery += ` AND mesin = $${paramIndex}`;
      params.push(mesin);
      paramIndex++;
    }

    if (produk && produk !== 'ALL') {
      baseQuery += ` AND produk = $${paramIndex}`;
      params.push(produk);
      paramIndex++;
    }

    const dataResult = await pool.query(baseQuery, params);
    const data = dataResult.rows;

    // Ambil daftar tanggal unik
    const datesResult = await pool.query(
      'SELECT DISTINCT tanggal FROM waste_log ORDER BY tanggal ASC'
    );
    const tanggalUnik = datesResult.rows.map(r => r.tanggal);

    // Siapkan data per mesin
    const machines = ['SPIRAL 1', 'SPIRAL 2', 'ISHIDA', 'AUTONIC'];
    const trendData = {};
    
    machines.forEach(m => {
      trendData[m] = tanggalUnik.map(tgl => {
        const filtered = data.filter(item => {
          // Normalize tanggal untuk perbandingan
          const itemDate = new Date(item.tanggal).toISOString().split('T')[0];
          const compareDate = new Date(tgl).toISOString().split('T')[0];
          return item.mesin === m && itemDate === compareDate;
        });
        return filtered.reduce((sum, item) => sum + parseFloat(item.kg), 0);
      });
    });

    res.json({
      success: true,
      data: {
        labels: tanggalUnik,
        datasets: trendData
      }
    });
  } catch (error) {
    console.error('Error fetching trend chart:', error);
    res.status(500).json({
      success: false,
      error: error.message
    });
  }
});

// GET /api/waste/chart/machine - Data untuk Donut Chart
router.get('/chart/machine', async (req, res) => {
  try {
    const { tanggal, shift, mesin, produk } = req.query;
    
    let baseQuery = 'SELECT mesin, SUM(kg) as total FROM waste_log WHERE 1=1';
    const params = [];
    let paramIndex = 1;

    if (tanggal && tanggal !== 'ALL') {
      baseQuery += ` AND tanggal = $${paramIndex}`;
      params.push(tanggal);
      paramIndex++;
    }

    if (shift && shift !== 'ALL') {
      baseQuery += ` AND shift = $${paramIndex}`;
      params.push(shift);
      paramIndex++;
    }

    if (mesin && mesin !== 'ALL') {
      baseQuery += ` AND mesin = $${paramIndex}`;
      params.push(mesin);
      paramIndex++;
    }

    if (produk && produk !== 'ALL') {
      baseQuery += ` AND produk = $${paramIndex}`;
      params.push(produk);
      paramIndex++;
    }

    baseQuery += ' GROUP BY mesin ORDER BY mesin';

    const result = await pool.query(baseQuery, params);

    res.json({
      success: true,
      data: {
        labels: result.rows.map(r => r.mesin),
        values: result.rows.map(r => parseFloat(r.total).toFixed(2))
      }
    });
  } catch (error) {
    console.error('Error fetching machine chart:', error);
    res.status(500).json({
      success: false,
      error: error.message
    });
  }
});

// GET /api/waste/chart/product - Data untuk Bar Chart (Top 5 Products)
router.get('/chart/product', async (req, res) => {
  try {
    const { tanggal, shift, mesin, produk, limit = 5 } = req.query;
    
    let baseQuery = 'SELECT produk, SUM(kg) as total FROM waste_log WHERE 1=1';
    const params = [];
    let paramIndex = 1;

    if (tanggal && tanggal !== 'ALL') {
      baseQuery += ` AND tanggal = $${paramIndex}`;
      params.push(tanggal);
      paramIndex++;
    }

    if (shift && shift !== 'ALL') {
      baseQuery += ` AND shift = $${paramIndex}`;
      params.push(shift);
      paramIndex++;
    }

    if (mesin && mesin !== 'ALL') {
      baseQuery += ` AND mesin = $${paramIndex}`;
      params.push(mesin);
      paramIndex++;
    }

    if (produk && produk !== 'ALL') {
      baseQuery += ` AND produk = $${paramIndex}`;
      params.push(produk);
      paramIndex++;
    }

    baseQuery += ` GROUP BY produk ORDER BY total DESC LIMIT ${parseInt(limit)}`;

    const result = await pool.query(baseQuery, params);

    res.json({
      success: true,
      data: {
        labels: result.rows.map(r => r.produk),
        values: result.rows.map(r => parseFloat(r.total).toFixed(2))
      }
    });
  } catch (error) {
    console.error('Error fetching product chart:', error);
    res.status(500).json({
      success: false,
      error: error.message
    });
  }
});

// POST /api/waste - Tambah data baru
router.post('/', async (req, res) => {
  try {
    const { tanggal, shift, mesin, produk, kg } = req.body;

    // Validasi input
    if (!tanggal || !shift || !mesin || !produk || !kg) {
      return res.status(400).json({
        success: false,
        error: 'Semua field harus diisi'
      });
    }

    const query = `
      INSERT INTO waste_log (tanggal, shift, mesin, produk, kg, created_at)
      VALUES ($1, $2, $3, $4, $5, NOW())
      RETURNING *
    `;

    const result = await pool.query(query, [tanggal, shift, mesin, produk, kg]);

    res.status(201).json({
      success: true,
      message: 'Data berhasil ditambahkan',
      data: result.rows[0]
    });
  } catch (error) {
    console.error('Error adding data:', error);
    res.status(500).json({
      success: false,
      error: error.message
    });
  }
});

// POST /api/waste/bulk - Import data massal
router.post('/bulk', async (req, res) => {
  try {
    const { data } = req.body;

    if (!Array.isArray(data) || data.length === 0) {
      return res.status(400).json({
        success: false,
        error: 'Data harus berupa array dan tidak kosong'
      });
    }

    const client = await pool.connect();
    try {
      await client.query('BEGIN');

      for (const item of data) {
        await client.query(
          'INSERT INTO waste_log (tanggal, shift, mesin, produk, kg, created_at) VALUES ($1, $2, $3, $4, $5, NOW())',
          [item.Tanggal || item.tanggal, item.Shift || item.shift, item.Mesin || item.mesin, item.Produk || item.produk, item.KG || item.kg]
        );
      }

      await client.query('COMMIT');

      res.status(201).json({
        success: true,
        message: `${data.length} data berhasil diimport`
      });
    } catch (error) {
      await client.query('ROLLBACK');
      throw error;
    } finally {
      client.release();
    }
  } catch (error) {
    console.error('Error bulk import:', error);
    res.status(500).json({
      success: false,
      error: error.message
    });
  }
});

// PUT /api/waste/:id - Update data
router.put('/:id', async (req, res) => {
  try {
    const { id } = req.params;
    const { tanggal, shift, mesin, produk, kg } = req.body;

    const query = `
      UPDATE waste_log 
      SET tanggal = $1, shift = $2, mesin = $3, produk = $4, kg = $5, updated_at = NOW()
      WHERE id = $6
      RETURNING *
    `;

    const result = await pool.query(query, [tanggal, shift, mesin, produk, kg, id]);

    if (result.rows.length === 0) {
      return res.status(404).json({
        success: false,
        error: 'Data tidak ditemukan'
      });
    }

    res.json({
      success: true,
      message: 'Data berhasil diupdate',
      data: result.rows[0]
    });
  } catch (error) {
    console.error('Error updating data:', error);
    res.status(500).json({
      success: false,
      error: error.message
    });
  }
});

// DELETE /api/waste/:id - Hapus data
router.delete('/:id', async (req, res) => {
  try {
    const { id } = req.params;

    const result = await pool.query('DELETE FROM waste_log WHERE id = $1 RETURNING *', [id]);

    if (result.rows.length === 0) {
      return res.status(404).json({
        success: false,
        error: 'Data tidak ditemukan'
      });
    }

    res.json({
      success: true,
      message: 'Data berhasil dihapus'
    });
  } catch (error) {
    console.error('Error deleting data:', error);
    res.status(500).json({
      success: false,
      error: error.message
    });
  }
});

module.exports = router;
