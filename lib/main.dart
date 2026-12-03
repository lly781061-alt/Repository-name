<!DOCTYPE html>
<html lang="ar" dir="rtl">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no" />
  <title>السنبلة — إدارة المحل والديون والإيجارات</title>
  <style>
    :root {
      --bg: #eef2f6;
      --card: #ffffff;
      --primary: #14532d;
      --primary-2: #166534;
      --primary-soft: #dcfce7;
      --blue: #1d4ed8;
      --blue-soft: #dbeafe;
      --red: #b91c1c;
      --red-soft: #fee2e2;
      --amber: #b45309;
      --amber-soft: #fef3c7;
      --text: #0f172a;
      --muted: #475569;
      --border: #cbd5e1;
      --radius: 12px;
      --shadow: 0 2px 10px rgba(15, 23, 42, 0.06);
    }

    * { box-sizing: border-box; font-family: system-ui, -apple-system, "Segoe UI", Tahoma, Arial, sans-serif; }
    body { margin: 0; background: var(--bg); color: var(--text); padding-bottom: 48px; }

    header {
      background: linear-gradient(135deg, #14532d, #15803d);
      color: #fff;
      padding: 14px 16px;
      position: sticky;
      top: 0;
      z-index: 30;
      box-shadow: 0 2px 10px rgba(0,0,0,0.16);
    }
    .header-top { display: flex; align-items: center; justify-content: space-between; gap: 10px; flex-wrap: wrap; }
    header h1 { margin: 0; font-size: 1.2rem; font-weight: 800; }
    header p { margin: 3px 0 0; font-size: 0.8rem; opacity: 0.92; }

    .nav-tabs {
      display: grid;
      grid-template-columns: repeat(4, 1fr);
      gap: 6px;
      margin-top: 12px;
    }
    .nav-btn {
      border: 1px solid rgba(255,255,255,0.25);
      background: rgba(255,255,255,0.12);
      color: #fff;
      padding: 9px 6px;
      border-radius: 9px;
      font-weight: 700;
      font-size: 0.84rem;
      cursor: pointer;
    }
    .nav-btn.active {
      background: #fff;
      color: var(--primary);
      border-color: #fff;
    }

    .container { max-width: 1020px; margin: 14px auto; padding: 0 12px; }
    .section-panel { display: none; }
    .section-panel.active { display: block; }

    .stats-grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
      gap: 10px;
      margin-bottom: 12px;
    }
    .stat-box {
      background: var(--card);
      border-radius: var(--radius);
      padding: 12px;
      box-shadow: var(--shadow);
      border-right: 4px solid var(--primary);
    }
    .stat-box.red { border-right-color: var(--red); }
    .stat-box.blue { border-right-color: var(--blue); }
    .stat-box.amber { border-right-color: var(--amber); }
    .stat-lbl { font-size: 0.76rem; color: var(--muted); }
    .stat-num { font-size: 1.08rem; font-weight: 800; margin-top: 4px; }

    .card {
      background: var(--card);
      border-radius: var(--radius);
      padding: 14px;
      box-shadow: var(--shadow);
      border: 1px solid var(--border);
      margin-bottom: 12px;
    }
    .card-hd {
      font-size: 1rem;
      font-weight: 800;
      margin: 0 0 12px;
      display: flex;
      align-items: center;
      justify-content: space-between;
      flex-wrap: wrap;
      gap: 8px;
    }

    .grid-form {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(155px, 1fr));
      gap: 10px;
      margin-bottom: 10px;
    }
    label { display: block; font-size: 0.78rem; color: var(--muted); margin-bottom: 4px; font-weight: 600; }
    input, select, textarea {
      width: 100%;
      padding: 9px 11px;
      border: 1px solid #cbd5e1;
      border-radius: 8px;
      font-size: 0.9rem;
      background: #fff;
      color: var(--text);
    }
    textarea { min-height: 115px; resize: vertical; }

    .btn {
      border: none;
      border-radius: 8px;
      padding: 8px 13px;
      font-size: 0.85rem;
      font-weight: 700;
      cursor: pointer;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      gap: 5px;
    }
    .btn:active { transform: scale(0.98); }
    .btn-primary { background: var(--primary); color: #fff; }
    .btn-blue { background: var(--blue); color: #fff; }
    .btn-red { background: var(--red); color: #fff; }
    .btn-amber { background: var(--amber); color: #fff; }
    .btn-outline { background: #fff; color: var(--text); border: 1px solid #cbd5e1; }
    .btn-soft-green { background: var(--primary-soft); color: var(--primary); }
    .btn-soft-blue { background: var(--blue-soft); color: var(--blue); }
    .btn-soft-red { background: var(--red-soft); color: var(--red); }

    .bar {
      display: flex;
      flex-wrap: wrap;
      gap: 8px;
      align-items: center;
      justify-content: space-between;
      background: #f8fafc;
      border: 1px solid #e2e8f0;
      border-radius: 10px;
      padding: 10px;
      margin-bottom: 10px;
    }
    .bar-grp { display: flex; flex-wrap: wrap; gap: 8px; align-items: center; }

    .badge {
      background: var(--blue-soft);
      color: var(--blue);
      padding: 4px 10px;
      border-radius: 999px;
      font-size: 0.8rem;
      font-weight: 800;
    }

    .list-stack { display: flex; flex-direction: column; gap: 10px; }
    .item-card {
      border: 1px solid var(--border);
      border-radius: 10px;
      padding: 12px;
      background: #fff;
    }
    .item-card.selected { border-color: var(--blue); background: #eff6ff; }
    .item-top { display: flex; align-items: center; justify-content: space-between; gap: 10px; flex-wrap: wrap; }
    .item-check { display: flex; align-items: center; gap: 9px; font-weight: 800; font-size: 0.98rem; cursor: pointer; }
    .item-check input[type="checkbox"] { width: 20px; height: 20px; accent-color: var(--blue); cursor: pointer; }
    .item-money { font-weight: 800; font-size: 0.98rem; color: var(--red); }
    .item-meta { display: flex; flex-wrap: wrap; gap: 12px; margin-top: 6px; font-size: 0.82rem; color: var(--muted); }
    .item-actions { display: flex; flex-wrap: wrap; gap: 6px; margin-top: 8px; padding-top: 8px; border-top: 1px dashed #e2e8f0; }

    .sub-tabs { display: grid; grid-template-columns: 1fr 1fr; gap: 8px; margin-bottom: 10px; }
    .sub-tab { padding: 10px; border-radius: 8px; border: 1px solid #cbd5e1; background: #f8fafc; font-weight: 700; cursor: pointer; }
    .sub-tab.active { background: var(--primary); color: #fff; border-color: var(--primary); }

    .hint-box {
      background: #f8fafc;
      border: 1px solid #e2e8f0;
      border-radius: 8px;
      padding: 9px 11px;
      font-size: 0.82rem;
      color: var(--muted);
      line-height: 1.55;
      margin-bottom: 10px;
    }
    .preview-box {
      margin-top: 10px;
      border: 1px solid var(--border);
      border-radius: 8px;
      padding: 10px;
      background: #fafafa;
      max-height: 250px;
      overflow: auto;
    }
    table { width: 100%; border-collapse: collapse; font-size: 0.83rem; }
    th, td { border: 1px solid #e2e8f0; padding: 6px 8px; text-align: right; }
    th { background: #f1f5f9; font-weight: 800; }

    .toast {
      position: fixed;
      bottom: 16px;
      left: 50%;
      transform: translateX(-50%);
      background: #0f172a;
      color: #fff;
      padding: 10px 18px;
      border-radius: 999px;
      font-size: 0.86rem;
      font-weight: 700;
      z-index: 999;
      opacity: 0;
      pointer-events: none;
      transition: opacity 0.2s;
    }
    .toast.show { opacity: 1; }
  </style>
</head>
<body>

<header>
  <div class="header-top">
    <div>
      <h1>السنبلة — نظام إدارة المحل والديون والإيجارات</h1>
      <p>إدارة الديون • استعادة شاملة (Excel/CSV + نص بكل الصيغ) • الإيجارات اليومية المستقلة • المبيعات والمخزون</p>
    </div>
  </div>
  <div class="nav-tabs">
    <button class="nav-btn active" id="navDebts" onclick="switchSection('debts')">💳 الديون والاستعادة</button>
    <button class="nav-btn" id="navRentals" onclick="switchSection('rentals')">🛠️ الإيجارات اليومية</button>
    <button class="nav-btn" id="navSales" onclick="switchSection('sales')">🧾 المبيعات</button>
    <button class="nav-btn" id="navStock" onclick="switchSection('stock')">📦 المخزون</button>
  </div>
</header>

<div class="container">

  <!-- ==================== SECTION 1: DEBTS & RESTORE ==================== -->
  <section id="sec-debts" class="section-panel active">
    <div class="stats-grid">
      <div class="stat-box red">
        <div class="stat-lbl">إجمالي الديون المستحقة</div>
        <div class="stat-num" id="debtStatTotal">0 د.ع</div>
      </div>
      <div class="stat-box">
        <div class="stat-lbl">عدد سجلات الديون</div>
        <div class="stat-num" id="debtStatCount">0</div>
      </div>
      <div class="stat-box blue">
        <div class="stat-lbl">المحدد حالياً</div>
        <div class="stat-num" id="debtStatSelected">0 (0 د.ع)</div>
      </div>
    </div>

    <!-- Add / Edit Debt -->
    <div class="card">
      <div class="card-hd">
        <span id="debtFormTitle">إضافة دين جديد</span>
        <button class="btn btn-outline" id="debtCancelEditBtn" style="display:none;" onclick="cancelDebtEdit()">إلغاء التعديل</button>
      </div>
      <div class="grid-form">
        <div>
          <label>اسم الزبون / المدين *</label>
          <input type="text" id="dName" placeholder="مثال: أبو علي الكهربائي" />
        </div>
        <div>
          <label>المبلغ (د.ع) *</label>
          <input type="number" id="dAmount" placeholder="مثال: 250000" min="0" step="any" />
        </div>
        <div>
          <label>رقم الهاتف</label>
          <input type="text" id="dPhone" placeholder="07700000000" />
        </div>
        <div>
          <label>التاريخ</label>
          <input type="date" id="dDate" />
        </div>
      </div>
      <div class="grid-form">
        <div style="grid-column: 1 / -1;">
          <label>ملاحظات / تفاصيل المواد أو الإيجار</label>
          <input type="text" id="dNote" placeholder="مثال: كيبل 2.5 ملم + قواطع" />
        </div>
      </div>
      <button class="btn btn-primary" onclick="saveDebt()">💾 حفظ الدين</button>
    </div>

    <!-- Restore Debts (Excel/CSV All Formats + Text All Formats) -->
    <div class="card">
      <div class="card-hd">
        <span>♻️ استعادة الديون (Excel/CSV بكل الصيغ + نص بكل الصيغ)</span>
      </div>

      <div class="sub-tabs">
        <button class="sub-tab active" id="subTabFile" onclick="switchRestoreSub('file')">📊 استعادة عبر ملف Excel / CSV / TXT / JSON</button>
        <button class="sub-tab" id="subTabText" onclick="switchRestoreSub('text')">📝 استعادة عبر النص (كل الصيغ)</button>
      </div>

      <div id="restoreSubFile">
        <div class="hint-box">
          يدعم ملفات <strong>.csv</strong> و <strong>.tsv</strong> و <strong>.txt</strong> و <strong>.json</strong> و <strong>.xlsx/.xls</strong> (يتعرف تلقائياً على أعمدة الاسم، المبلغ/الدين، الهاتف، التاريخ، الملاحظات).
        </div>
        <div class="grid-form">
          <div>
            <label>اختر ملف الاستعادة</label>
            <input type="file" id="restoreFileInp" accept=".csv,.tsv,.txt,.json,.xlsx,.xls,.ods" onchange="handleRestoreFile(event)" />
          </div>
          <div>
            <label>طريقة الاستعادة</label>
            <select id="restoreModeFile">
              <option value="merge">دمج وتحديث المكرر بالاسم</option>
              <option value="append">إضافة الكل كسجلات جديدة</option>
              <option value="replace">استبدال كافة الديون الحالية</option>
            </select>
          </div>
        </div>
        <div class="bar-grp" style="margin-top:8px;">
          <button class="btn btn-soft-green" onclick="downloadSampleDebtsCsv()">⬇️ تحميل نموذج CSV جاهز</button>
          <button class="btn btn-primary" onclick="applyRestore('file')">✅ تطبيق الاستعادة</button>
        </div>
      </div>

      <div id="restoreSubText" style="display:none;">
        <div class="hint-box">
          يحلل <strong>كل صيغ النصوص</strong>:
          <br>• سطر لكل دين: <code>أبو علي - 150000 - 07701234567 - ملاحظة</code> أو <code>أبو علي: 150,000</code> أو <code>أبو علي | 200000 | 2026-12-01</code>
          <br>• نص عربي حر: <code>دين على محمد 75 الف</code> أو <code>حسين مبلغ 300000</code>
          <br>• مصفوفة <strong>JSON</strong> أو نص <strong>CSV / TSV</strong>.
        </div>
        <textarea id="restoreTextArea" placeholder="ألصق هنا نص الديون بأي صيغة...
مثال:
أحمد محمود - 250000 - 07801112233 - مواد كهربائية
علي حسن: 120,000 دينار - إيجار سقالة
دين على مصطفى 85 الف"></textarea>

        <div class="grid-form" style="margin-top:8px;">
          <div>
            <label>طريقة الاستعادة</label>
            <select id="restoreModeText">
              <option value="merge">دمج وتحديث المكرر بالاسم</option>
              <option value="append">إضافة الكل كسجلات جديدة</option>
              <option value="replace">استبدال كافة الديون الحالية</option>
            </select>
          </div>
          <div class="bar-grp" style="align-items:flex-end;">
            <button class="btn btn-blue" onclick="parseRestoreText()">🔍 تحليل النص ومعاينته</button>
            <button class="btn btn-primary" onclick="applyRestore('text')">✅ تطبيق الاستعادة</button>
          </div>
        </div>

        <div class="bar-grp" style="margin-top:8px;">
          <button class="btn btn-outline" onclick="exportDebtsText()">📄 تصدير كنص</button>
          <button class="btn btn-outline" onclick="exportDebtsJson()">🧩 تصدير كـ JSON</button>
          <button class="btn btn-outline" onclick="exportDebtsCsv()">📊 تصدير كـ CSV/Excel</button>
        </div>
      </div>

      <div id="restorePreviewBox" class="preview-box" style="display:none;">
        <div style="font-weight:800;margin-bottom:6px;" id="restorePreviewTitle">معاينة السجلات:</div>
        <div id="restorePreviewContent"></div>
      </div>
    </div>

    <!-- Debts Register with Select by Name & Select All -->
    <div class="card">
      <div class="card-hd">
        <span>📋 سجل الديون</span>
        <span class="badge" id="debtBadgeSelected">المحدد: 0</span>
      </div>

      <div class="bar">
        <div class="bar-grp" style="flex:1;min-width:210px;">
          <input type="text" id="debtSearchInp" placeholder="🔎 بحث بالاسم، الهاتف، المبلغ، أو الملاحظة..." oninput="renderDebts()" />
        </div>
        <div class="bar-grp">
          <select id="selectDebtByName" onchange="selectDebtsByName(this.value)" style="min-width:190px;">
            <option value="">👤 تحديد بالاسم...</option>
          </select>
          <button class="btn btn-soft-blue" onclick="selectAllDebts(true)">☑️ تحديد الكل</button>
          <button class="btn btn-outline" onclick="selectAllDebts(false)">⬜ إلغاء التحديد</button>
        </div>
      </div>

      <div class="bar" style="background:#fffbeb;">
        <div class="bar-grp">
          <span style="font-size:0.83rem;font-weight:800;">إجراءات المحدد:</span>
          <button class="btn btn-soft-green" onclick="settleSelectedDebts(true)">✔️ تسديد المحدد</button>
          <button class="btn btn-soft-blue" onclick="copySelectedDebtsText()">📤 نسخ المحدد (نص)</button>
          <button class="btn btn-soft-green" onclick="exportSelectedDebtsCsv()">📥 تصدير المحدد (CSV)</button>
          <button class="btn btn-soft-red" onclick="deleteSelectedDebts()">🗑️ حذف المحدد</button>
        </div>
      </div>

      <div class="list-stack" id="debtsList"></div>
    </div>
  </section>

  <!-- ==================== SECTION 2: INDEPENDENT DAILY RENTALS ==================== -->
  <section id="sec-rentals" class="section-panel">
    <div class="stats-grid">
      <div class="stat-box amber">
        <div class="stat-lbl">إجمالي الإيجارات المسجلة</div>
        <div class="stat-num" id="rentalStatTotal">0 د.ع</div>
      </div>
      <div class="stat-box">
        <div class="stat-lbl">عدد عقود الإيجار</div>
        <div class="stat-num" id="rentalStatCount">0</div>
      </div>
      <div class="stat-box blue">
        <div class="stat-lbl">إيجارات نشطة</div>
        <div class="stat-num" id="rentalStatActive">0</div>
      </div>
    </div>

    <div class="card">
      <div class="card-hd">
        <span>إضافة إيجار يومي مستقل (بدون تجميع تواريخ)</span>
      </div>
      <div class="hint-box">
        كل سجل إيجار يُحسب بشكل مستقل تماماً حسب <strong>تاريخ البداية</strong> و<strong>تاريخ النهاية</strong> (أو عدد الأيام المباشر) و<strong>الأجرة اليومية</strong>، دون دمج أو تجميع تواريخ بين السجلات.
      </div>
      <div class="grid-form">
        <div>
          <label>اسم المستأجر *</label>
          <input type="text" id="rCustomer" placeholder="مثال: أبو مصطفى" />
        </div>
        <div>
          <label>المعدة / السقالة / الدريل *</label>
          <input type="text" id="rEquipment" placeholder="مثال: كسار / دريل / سقالة" />
        </div>
        <div>
          <label>الأجرة اليومية (د.ع) *</label>
          <input type="number" id="rRate" placeholder="مثال: 25000" min="0" step="any" oninput="syncRentalDaysFromDates()" />
        </div>
        <div>
          <label>تاريخ البداية</label>
          <input type="date" id="rStart" onchange="syncRentalDaysFromDates()" />
        </div>
        <div>
          <label>تاريخ النهاية</label>
          <input type="date" id="rEnd" onchange="syncRentalDaysFromDates()" />
        </div>
        <div>
          <label>عدد الأيام (مستقل)</label>
          <input type="number" id="rDays" value="1" min="1" step="1" oninput="updateRentalPreviewAmount()" />
        </div>
      </div>
      <div style="display:flex;align-items:center;justify-content:space-between;flex-wrap:wrap;gap:10px;margin-top:8px;">
        <div style="font-weight:800;color:var(--primary);" id="rentalCalcPreview">المبلغ المستقل لهذا الإيجار: 0 د.ع</div>
        <button class="btn btn-primary" onclick="saveIndependentRental()">💾 حفظ الإيجار المستقل</button>
      </div>
    </div>

    <div class="card">
      <div class="card-hd"><span>📋 سجل الإيجارات اليومية المستقلة</span></div>
      <div class="list-stack" id="rentalsList"></div>
    </div>
  </section>

  <!-- ==================== SECTION 3: QUICK SALES ==================== -->
  <section id="sec-sales" class="section-panel">
    <div class="stats-grid">
      <div class="stat-box">
        <div class="stat-lbl">إجمالي المبيعات</div>
        <div class="stat-num" id="salesStatTotal">0 د.ع</div>
      </div>
      <div class="stat-box blue">
        <div class="stat-lbl">عدد فواتير البيع</div>
        <div class="stat-num" id="salesStatCount">0</div>
      </div>
    </div>

    <div class="card">
      <div class="card-hd"><span>تسجيل عملية بيع</span></div>
      <div class="grid-form">
        <div>
          <label>المادة / الصنف *</label>
          <input type="text" id="sItem" placeholder="مثال: كيبل 4 ملم" />
        </div>
        <div>
          <label>الكمية</label>
          <input type="number" id="sQty" value="1" min="1" step="any" />
        </div>
        <div>
          <label>سعر الوحدة (د.ع) *</label>
          <input type="number" id="sPrice" placeholder="مثال: 65000" min="0" step="any" />
        </div>
        <div>
          <label>ملاحظة / زبون</label>
          <input type="text" id="sNote" placeholder="نقد" />
        </div>
      </div>
      <button class="btn btn-primary" onclick="addSale()">➕ إضافة بيع</button>
    </div>

    <div class="card">
      <div class="card-hd"><span>📋 سجل المبيعات</span></div>
      <div class="list-stack" id="salesList"></div>
    </div>
  </section>

  <!-- ==================== SECTION 4: STOCK ==================== -->
  <section id="sec-stock" class="section-panel">
    <div class="stats-grid">
      <div class="stat-box">
        <div class="stat-lbl">عدد المواد في المخزون</div>
        <div class="stat-num" id="stockStatCount">0</div>
      </div>
      <div class="stat-box blue">
        <div class="stat-lbl">قيمة المخزون التقديرية</div>
        <div class="stat-num" id="stockStatValue">0 د.ع</div>
      </div>
    </div>

    <div class="card">
      <div class="card-hd"><span>إضافة / تحديث مادة في المخزون</span></div>
      <div class="grid-form">
        <div>
          <label>اسم المادة *</label>
          <input type="text" id="stName" placeholder="مثال: قاطع دورة 32 أمبير" />
        </div>
        <div>
          <label>الكمية المتوفرة</label>
          <input type="number" id="stQty" value="1" min="0" step="any" />
        </div>
        <div>
          <label>سعر البيع (د.ع)</label>
          <input type="number" id="stPrice" value="0" min="0" step="any" />
        </div>
      </div>
      <button class="btn btn-primary" onclick="addStockItem()">💾 حفظ المادة</button>
    </div>

    <div class="card">
      <div class="card-hd"><span>📋 جرد المخزون</span></div>
      <div class="list-stack" id="stockList"></div>
    </div>
  </section>

</div>

<div class="toast" id="toast"></div>

<script>
(function() {
  const KEYS = {
    debts: "sunbula_full_debts_v1",
    rentals: "sunbula_full_rentals_v1",
    sales: "sunbula_full_sales_v1",
    stock: "sunbula_full_stock_v1"
  };

  let debts = [];
  let rentals = [];
  let sales = [];
  let stock = [];
  let selectedDebtIds = new Set();
  let editingDebtId = null;
  let parsedRestoreList = [];

  function showToast(msg) {
    const el = document.getElementById("toast");
    if (!el) return;
    el.textContent = msg;
    el.classList.add("show");
    clearTimeout(window._toastTimer);
    window._toastTimer = setTimeout(() => el.classList.remove("show"), 2500);
  }

  function loadJson(key, fallback) {
    try {
      const raw = window.localStorage ? window.localStorage.getItem(key) : null;
      const parsed = raw ? JSON.parse(raw) : fallback;
      return Array.isArray(parsed) ? parsed : fallback;
    } catch (e) {
      return fallback;
    }
  }

  function saveJson(key, val) {
    try {
      if (window.localStorage) window.localStorage.setItem(key, JSON.stringify(val));
    } catch (e) {}
  }

  function formatIQD(n) {
    return (Number(n) || 0).toLocaleString("en-US") + " د.ع";
  }

  function escapeHtml(str) {
    return String(str || "")
      .replace(/&/g, "&amp;")
      .replace(/</g, "&lt;")
      .replace(/>/g, "&gt;")
      .replace(/"/g, "&quot;");
  }

  function normalizeDigits(str) {
    return String(str || "")
      .replace(/[٠-٩]/g, d => "0123456789"["٠١٢٣٤٥٦٧٨٩".indexOf(d)])
      .replace(/[۰-۹]/g, d => "0123456789"["۰۱۲۳۴۵۶۷۸۹".indexOf(d)]);
  }

  function parseAmount(raw) {
    if (typeof raw === "number") return isFinite(raw) ? raw : 0;
    let s = normalizeDigits(String(raw || "")).trim();
    let mult = 1;
    if (/ألف|الف|ك|k/i.test(s)) mult = 1000;
    if (/مليون|ملايين|m/i.test(s)) mult = 1000000;
    s = s.replace(/[^\d.]/g, "");
    const num = parseFloat(s);
    if (!isFinite(num)) return 0;
    return (num < 1000 && mult > 1) ? num * mult : num;
  }

  window.switchSection = function(sec) {
    ["debts", "rentals", "sales", "stock"].forEach(id => {
      document.getElementById("sec-" + id).classList.toggle("active", id === sec);
      const btn = document.getElementById("nav" + id.charAt(0).toUpperCase() + id.slice(1));
      if (btn) btn.classList.toggle("active", id === sec);
    });
  };

  // ---------------- DEBTS & RESTORE ----------------
  function saveDebt() {
    const name = document.getElementById("dName").value.trim();
    const amount = parseAmount(document.getElementById("dAmount").value);
    const phone = document.getElementById("dPhone").value.trim();
    const date = document.getElementById("dDate").value || new Date().toISOString().slice(0, 10);
    const note = document.getElementById("dNote").value.trim();

    if (!name) return showToast("أدخل اسم الزبون / المدين");
    if (amount <= 0) return showToast("أدخل مبلغاً صحيحاً");

    if (editingDebtId) {
      debts = debts.map(d => d.id === editingDebtId ? { ...d, name, amount, phone, date, note } : d);
      editingDebtId = null;
      document.getElementById("debtFormTitle").textContent = "إضافة دين جديد";
      document.getElementById("debtCancelEditBtn").style.display = "none";
      showToast("تم تحديث الدين");
    } else {
      debts.unshift({
        id: "d_" + Date.now() + "_" + Math.random().toString(36).slice(2, 6),
        name, amount, phone, date, note, paid: false
      });
      showToast("تمت إضافة الدين");
    }

    document.getElementById("dName").value = "";
    document.getElementById("dAmount").value = "";
    document.getElementById("dPhone").value = "";
    document.getElementById("dNote").value = "";
    saveJson(KEYS.debts, debts);
    renderDebts();
  }
  window.saveDebt = saveDebt;

  window.startDebtEdit = function(id) {
    const d = debts.find(x => x.id === id);
    if (!d) return;
    editingDebtId = id;
    document.getElementById("dName").value = d.name;
    document.getElementById("dAmount").value = d.amount;
    document.getElementById("dPhone").value = d.phone || "";
    document.getElementById("dDate").value = d.date || "";
    document.getElementById("dNote").value = d.note || "";
    document.getElementById("debtFormTitle").textContent = "تعديل دين: " + d.name;
    document.getElementById("debtCancelEditBtn").style.display = "inline-flex";
    window.scrollTo({ top: 0, behavior: "smooth" });
  };

  window.cancelDebtEdit = function() {
    editingDebtId = null;
    document.getElementById("dName").value = "";
    document.getElementById("dAmount").value = "";
    document.getElementById("dPhone").value = "";
    document.getElementById("dNote").value = "";
    document.getElementById("debtFormTitle").textContent = "إضافة دين جديد";
    document.getElementById("debtCancelEditBtn").style.display = "none";
  };

  window.toggleDebtPaid = function(id) {
    debts = debts.map(d => d.id === id ? { ...d, paid: !d.paid } : d);
    saveJson(KEYS.debts, debts);
    renderDebts();
  };

  window.deleteDebtItem = function(id) {
    debts = debts.filter(d => d.id !== id);
    selectedDebtIds.delete(id);
    saveJson(KEYS.debts, debts);
    renderDebts();
    showToast("تم حذف السجل");
  };

  function getFilteredDebts() {
    const q = normalizeDigits(document.getElementById("debtSearchInp").value.trim().toLowerCase());
    if (!q) return debts;
    return debts.filter(d =>
      (d.name || "").toLowerCase().includes(q) ||
      normalizeDigits(d.phone || "").toLowerCase().includes(q) ||
      String(d.amount || "").includes(q) ||
      (d.note || "").toLowerCase().includes(q)
    );
  }

  window.selectDebtsByName = function(name) {
    if (!name) return;
    const matches = debts.filter(d => d.name.trim() === name.trim());
    matches.forEach(d => selectedDebtIds.add(d.id));
    renderDebts();
    showToast(`تم تحديد "${name}" (${matches.length})`);
  };

  window.selectAllDebts = function(state) {
    const list = getFilteredDebts();
    if (state) {
      list.forEach(d => selectedDebtIds.add(d.id));
      showToast(`تم تحديد الكل (${list.length})`);
    } else {
      list.forEach(d => selectedDebtIds.delete(d.id));
      showToast("تم إلغاء التحديد");
    }
    renderDebts();
  };

  window.toggleSelectDebt = function(id) {
    if (selectedDebtIds.has(id)) selectedDebtIds.delete(id);
    else selectedDebtIds.add(id);
    renderDebts();
  };

  window.settleSelectedDebts = function(paidState) {
    if (!selectedDebtIds.size) return showToast("حدد سجلاً واحداً على الأقل");
    debts = debts.map(d => selectedDebtIds.has(d.id) ? { ...d, paid: paidState } : d);
    saveJson(KEYS.debts, debts);
    renderDebts();
    showToast("تم تحديث حالة المحدد");
  };

  window.deleteSelectedDebts = function() {
    if (!selectedDebtIds.size) return showToast("حدد سجلاً واحداً على الأقل");
    const cnt = selectedDebtIds.size;
    debts = debts.filter(d => !selectedDebtIds.has(d.id));
    selectedDebtIds.clear();
    saveJson(KEYS.debts, debts);
    renderDebts();
    showToast(`تم حذف ${cnt} سجل`);
  };

  function formatDebtsAsText(arr) {
    return arr.map((d, i) => {
      const st = d.paid ? "[مسدد]" : "[مستحق]";
      const parts = [`${i + 1}. ${d.name}`, `${Number(d.amount).toLocaleString("en-US")} د.ع`, st];
      if (d.phone) parts.push(`هاتف: ${d.phone}`);
      if (d.date) parts.push(`تاريخ: ${d.date}`);
      if (d.note) parts.push(`ملاحظة: ${d.note}`);
      return parts.join(" - ");
    }).join("\n");
  }

  function copyText(txt) {
    try {
      if (navigator.clipboard && navigator.clipboard.writeText) {
        navigator.clipboard.writeText(txt).catch(() => {});
      }
    } catch (e) {}
  }

  window.copySelectedDebtsText = function() {
    const items = debts.filter(d => selectedDebtIds.has(d.id));
    if (!items.length) return showToast("حدد سجلاً واحداً على الأقل");
    copyText(formatDebtsAsText(items));
    showToast("تم نسخ نص الديون المحددة");
  };

  function exportCsvFile(items, filename) {
    const headers = ["الاسم", "المبلغ", "الهاتف", "التاريخ", "الحالة", "ملاحظات"];
    const esc = v => `"${String(v ?? "").replace(/"/g, '""')}"`;
    const lines = [headers.map(esc).join(",")];
    items.forEach(d => {
      lines.push([d.name, d.amount, d.phone || "", d.date || "", d.paid ? "مسدد" : "مستحق", d.note || ""].map(esc).join(","));
    });
    const csv = "\uFEFF" + lines.join("\n");
    try {
      const blob = new Blob([csv], { type: "text/csv;charset=utf-8;" });
      const url = URL.createObjectURL(blob);
      const a = document.createElement("a");
      a.href = url;
      a.download = filename;
      document.body.appendChild(a);
      a.click();
      document.body.removeChild(a);
      URL.revokeObjectURL(url);
      showToast("تم تصدير ملف CSV بنجاح");
    } catch (e) {
      copyText(csv);
      showToast("تم نسخ CSV إلى الحافظة");
    }
  }

  window.exportSelectedDebtsCsv = function() {
    const items = debts.filter(d => selectedDebtIds.has(d.id));
    if (!items.length) return showToast("حدد سجلاً واحداً على الأقل");
    exportCsvFile(items, "ديون_محددة_السنبلة.csv");
  };

  window.exportDebtsCsv = function() {
    if (!debts.length) return showToast("لا توجد ديون لتصديرها");
    exportCsvFile(debts, "ديون_السنبلة.csv");
  };

  window.downloadSampleDebtsCsv = function() {
    exportCsvFile([
      { name: "أحمد محمود", amount: 250000, phone: "07701112233", date: "2026-12-03", paid: false, note: "مواد كهربائية" },
      { name: "علي حسين", amount: 180000, phone: "07804445566", date: "2026-12-03", paid: false, note: "كيبل ومفاتيح" }
    ], "نموذج_ديون_السنبلة.csv");
  };

  window.exportDebtsText = function() {
    if (!debts.length) return showToast("لا توجد ديون");
    const t = formatDebtsAsText(debts);
    document.getElementById("restoreTextArea").value = t;
    copyText(t);
    showToast("تم تصدير النص ونسخه");
  };

  window.exportDebtsJson = function() {
    if (!debts.length) return showToast("لا توجد ديون");
    const j = JSON.stringify(debts, null, 2);
    document.getElementById("restoreTextArea").value = j;
    copyText(j);
    showToast("تم تصدير JSON ونسخه");
  };

  window.switchRestoreSub = function(mode) {
    document.getElementById("subTabFile").classList.toggle("active", mode === "file");
    document.getElementById("subTabText").classList.toggle("active", mode === "text");
    document.getElementById("restoreSubFile").style.display = mode === "file" ? "block" : "none";
    document.getElementById("restoreSubText").style.display = mode === "text" ? "block" : "none";
  };

  function mapObjToDebt(obj) {
    const keys = Object.keys(obj || {});
    const pick = pats => {
      for (const k of keys) {
        const kl = k.toLowerCase().trim();
        if (pats.some(p => kl.includes(p))) return obj[k];
      }
      return "";
    };
    const name = String(pick(["اسم", "زبون", "مدين", "name", "client", "customer"]) || "").trim();
    const amount = parseAmount(pick(["مبلغ", "دين", "amount", "debt", "balance", "total", "قيمة"]));
    const phone = String(pick(["هاتف", "موبايل", "جوال", "رقم", "phone", "mobile", "tel"]) || "").trim();
    const dateRaw = pick(["تاريخ", "date", "يوم"]);
    const date = dateRaw ? String(dateRaw).slice(0, 10) : new Date().toISOString().slice(0, 10);
    const note = String(pick(["ملاحظ", "تفاصيل", "بيان", "note", "notes", "desc"]) || "").trim();
    if (!name && amount <= 0) return null;
    return {
      id: "d_" + Date.now() + "_" + Math.random().toString(36).slice(2, 7),
      name: name || "مدين بدون اسم",
      amount: amount > 0 ? amount : 0,
      phone, date, note, paid: false
    };
  }

  function parseAnyTextFormat(raw) {
    const norm = normalizeDigits(raw || "").trim();
    if (!norm) return [];
    const out = [];

    if (norm.startsWith("[") || norm.startsWith("{")) {
      try {
        const j = JSON.parse(norm);
        const arr = Array.isArray(j) ? j : (j.debts || [j]);
        arr.forEach(o => {
          const m = mapObjToDebt(o);
          if (m && m.amount > 0) out.push(m);
        });
        if (out.length) return out;
      } catch (e) {}
    }

    const lines = norm.split(/\r?\n/).map(l => l.trim()).filter(Boolean);
    if (!lines.length) return [];

    const delim = lines[0].includes("\t") ? "\t" : (lines[0].includes(",") ? "," : null);
    if (delim) {
      const headers = lines[0].split(delim).map(h => h.replace(/^"|"$/g, "").trim());
      if (headers.some(h => /اسم|مبلغ|دين|name|amount|debt|هاتف|phone/i.test(h))) {
        for (let i = 1; i < lines.length; i++) {
          const cells = lines[i].split(delim).map(c => c.replace(/^"|"$/g, "").trim());
          const row = {};
          headers.forEach((h, idx) => { row[h] = cells[idx] || ""; });
          const m = mapObjToDebt(row);
          if (m && m.amount > 0) out.push(m);
        }
        return out;
      }
    }

    for (const line of lines) {
      if (/^(الاسم|اسم|name)\s*[-:|,\t]/i.test(line)) continue;
      let name = "";
      let amount = 0;
      let phone = "";
      let date = new Date().toISOString().slice(0, 10);
      let note = "";

      const dm = line.match(/\b(20\d{2}-\d{2}-\d{2})\b/);
      if (dm) date = dm[1];

      const pm = line.match(/\b(07\d{8,9}|\+9647\d{8,9})\b/);
      if (pm) phone = pm[1];

      const parts = line.split(/\s*[-–—:|،,\t]+\s*/).filter(Boolean);
      if (parts.length >= 2) {
        name = parts[0].replace(/^(دين|على|الزبون|السيد)\s+/i, "").trim();
        for (let i = 1; i < parts.length; i++) {
          const p = parts[i];
          if (phone && p.includes(phone)) continue;
          if (dm && p.includes(dm[1])) continue;
          const a = parseAmount(p);
          if (a > 0 && amount === 0) amount = a;
          else note = note ? (note + " | " + p) : p;
        }
      } else {
        const am = line.match(/(\d[\d,\.]*\s*(?:ألف|الف|مليون)?)/);
        if (am) {
          amount = parseAmount(am[1]);
          name = line.replace(am[0], "").replace(/دين\s*على|مبلغ|د\.ع|دينار/g, "").trim();
        }
      }

      if (amount > 0) {
        out.push({
          id: "d_" + Date.now() + "_" + Math.random().toString(36).slice(2, 7),
          name: name || "مدين بدون اسم",
          amount, phone, date, note, paid: false
        });
      }
    }
    return out;
  }

  function renderRestorePreview(items, title) {
    const box = document.getElementById("restorePreviewBox");
    const titleEl = document.getElementById("restorePreviewTitle");
    const contentEl = document.getElementById("restorePreviewContent");
    box.style.display = "block";
    titleEl.textContent = title;

    if (!items.length) {
      contentEl.innerHTML = `<div style="color:var(--muted);font-size:0.84rem;">لم يتم العثور على سجلات صالحة.</div>`;
      return;
    }

    const rows = items.slice(0, 30).map((it, i) => `
      <tr>
        <td>${i + 1}</td>
        <td>${escapeHtml(it.name)}</td>
        <td>${formatIQD(it.amount)}</td>
        <td>${escapeHtml(it.phone || "-")}</td>
        <td>${escapeHtml(it.date || "-")}</td>
        <td>${escapeHtml(it.note || "-")}</td>
      </tr>
    `).join("");

    contentEl.innerHTML = `
      <table>
        <thead><tr><th>#</th><th>الاسم</th><th>المبلغ</th><th>الهاتف</th><th>التاريخ</th><th>ملاحظات</th></tr></thead>
        <tbody>${rows}</tbody>
      </table>
    `;
  }

  window.handleRestoreFile = function(ev) {
    const file = ev.target.files && ev.target.files[0];
    if (!file) return;
    const reader = new FileReader();
    reader.onload = function(e) {
      const txt = String(e.target.result || "");
      const items = parseAnyTextFormat(txt);
      parsedRestoreList = items;
      renderRestorePreview(items, `معاينة (${file.name}) — ${items.length} سجل`);
      showToast(`تم قراءة ${items.length} سجل`);
    };
    reader.readAsText(file, "UTF-8");
  };

  window.parseRestoreText = function() {
    const txt = document.getElementById("restoreTextArea").value;
    const items = parseAnyTextFormat(txt);
    parsedRestoreList = items;
    renderRestorePreview(items, `معاينة النص — ${items.length} سجل`);
    showToast(`تم استخراج ${items.length} سجل`);
  };

  window.applyRestore = function(sourceMode) {
    if (sourceMode === "text" && document.getElementById("restoreTextArea").value.trim()) {
      parsedRestoreList = parseAnyTextFormat(document.getElementById("restoreTextArea").value);
    }
    if (!parsedRestoreList.length) return showToast("لا توجد سجلات جاهزة للاستعادة");

    const mode = sourceMode === "text"
      ? document.getElementById("restoreModeText").value
      : document.getElementById("restoreModeFile").value;

    if (mode === "replace") {
      debts = parsedRestoreList.map(x => ({ ...x }));
    } else if (mode === "append") {
      debts = [...parsedRestoreList.map(x => ({ ...x })), ...debts];
    } else {
      for (const inc of parsedRestoreList) {
        const idx = debts.findIndex(d => d.name.trim() === inc.name.trim());
        if (idx >= 0) {
          debts[idx] = {
            ...debts[idx],
            amount: inc.amount,
            phone: inc.phone || debts[idx].phone,
            date: inc.date || debts[idx].date,
            note: inc.note || debts[idx].note
          };
        } else {
          debts.unshift({ ...inc });
        }
      }
    }

    const cnt = parsedRestoreList.length;
    parsedRestoreList = [];
    document.getElementById("restorePreviewBox").style.display = "none";
    saveJson(KEYS.debts, debts);
    renderDebts();
    showToast(`تمت استعادة ${cnt} سجل بنجاح`);
  };

  function renderDebts() {
    const sel = document.getElementById("selectDebtByName");
    const names = [...new Set(debts.map(d => d.name.trim()).filter(Boolean))].sort((a, b) => a.localeCompare(b, "ar"));
    const cur = sel.value;
    sel.innerHTML = `<option value="">👤 تحديد بالاسم...</option>` + names.map(n => `<option value="${escapeHtml(n)}">${escapeHtml(n)}</option>`).join("");
    if (names.includes(cur)) sel.value = cur;

    const list = getFilteredDebts();
    const listEl = document.getElementById("debtsList");

    if (!list.length) {
      listEl.innerHTML = `<div style="text-align:center;color:var(--muted);padding:18px;">لا توجد سجلات ديون.</div>`;
    } else {
      listEl.innerHTML = list.map(d => {
        const isSel = selectedDebtIds.has(d.id);
        return `
          <div class="item-card ${isSel ? "selected" : ""}">
            <div class="item-top">
              <label class="item-check">
                <input type="checkbox" ${isSel ? "checked" : ""} onchange="toggleSelectDebt('${d.id}')" />
                <span>${escapeHtml(d.name)}</span>
                <span style="font-size:0.74rem;padding:2px 8px;border-radius:999px;background:${d.paid ? "var(--primary-soft)" : "var(--amber-soft)"};color:${d.paid ? "var(--primary)" : "var(--amber)"};">
                  ${d.paid ? "مسدد" : "مستحق"}
                </span>
              </label>
              <div class="item-money" style="color:${d.paid ? "var(--primary)" : "var(--red)"};">${formatIQD(d.amount)}</div>
            </div>
            <div class="item-meta">
              ${d.phone ? `<span>📞 ${escapeHtml(d.phone)}</span>` : ""}
              ${d.date ? `<span>📅 ${escapeHtml(d.date)}</span>` : ""}
              ${d.note ? `<span>📝 ${escapeHtml(d.note)}</span>` : ""}
            </div>
            <div class="item-actions">
              <button class="btn btn-soft-green" onclick="toggleDebtPaid('${d.id}')">${d.paid ? "إلغاء التسديد" : "✔️ تسديد"}</button>
              <button class="btn btn-soft-blue" onclick="startDebtEdit('${d.id}')">✏️ تعديل</button>
              <button class="btn btn-soft-red" onclick="deleteDebtItem('${d.id}')">🗑️ حذف</button>
            </div>
          </div>
        `;
      }).join("");
    }

    const unpaidSum = debts.filter(d => !d.paid).reduce((s, d) => s + (Number(d.amount) || 0), 0);
    const selItems = debts.filter(d => selectedDebtIds.has(d.id));
    const selSum = selItems.reduce((s, d) => s + (Number(d.amount) || 0), 0);

    document.getElementById("debtStatTotal").textContent = formatIQD(unpaidSum);
    document.getElementById("debtStatCount").textContent = String(debts.length);
    document.getElementById("debtStatSelected").textContent = `${selItems.length} (${formatIQD(selSum)})`;
    document.getElementById("debtBadgeSelected").textContent = `المحدد: ${selItems.length}`;
  }

  // ---------------- INDEPENDENT DAILY RENTALS ----------------
  window.syncRentalDaysFromDates = function() {
    const s = document.getElementById("rStart").value;
    const e = document.getElementById("rEnd").value;
    if (s && e) {
      const d1 = new Date(s + "T00:00:00");
      const d2 = new Date(e + "T00:00:00");
      const diff = Math.round((d2 - d1) / 86400000);
      if (diff >= 0) {
        document.getElementById("rDays").value = String(diff === 0 ? 1 : diff);
      }
    }
    updateRentalPreviewAmount();
  };

  window.updateRentalPreviewAmount = function() {
    const rate = parseAmount(document.getElementById("rRate").value);
    const days = Math.max(1, parseInt(document.getElementById("rDays").value || "1", 10));
    document.getElementById("rentalCalcPreview").textContent = `المبلغ المستقل لهذا الإيجار (${days} يوم): ${formatIQD(rate * days)}`;
  };

  window.saveIndependentRental = function() {
    const customer = document.getElementById("rCustomer").value.trim();
    const equipment = document.getElementById("rEquipment").value.trim();
    const rate = parseAmount(document.getElementById("rRate").value);
    const startDate = document.getElementById("rStart").value || new Date().toISOString().slice(0, 10);
    const endDate = document.getElementById("rEnd").value || startDate;
    const days = Math.max(1, parseInt(document.getElementById("rDays").value || "1", 10));

    if (!customer || !equipment) return showToast("أدخل اسم المستأجر والمعدة");
    if (rate <= 0) return showToast("أدخل أجرة يومية صحيحة");

    const total = rate * days;
    rentals.unshift({
      id: "r_" + Date.now() + "_" + Math.random().toString(36).slice(2, 6),
      customer, equipment, rate, startDate, endDate, days, total, active: true
    });

    document.getElementById("rCustomer").value = "";
    document.getElementById("rEquipment").value = "";
    document.getElementById("rRate").value = "";
    document.getElementById("rDays").value = "1";
    updateRentalPreviewAmount();
    saveJson(KEYS.rentals, rentals);
    renderRentals();
    showToast("تم حفظ الإيجار المستقل");
  };

  window.toggleRentalActive = function(id) {
    rentals = rentals.map(r => r.id === id ? { ...r, active: !r.active } : r);
    saveJson(KEYS.rentals, rentals);
    renderRentals();
  };

  window.deleteRental = function(id) {
    rentals = rentals.filter(r => r.id !== id);
    saveJson(KEYS.rentals, rentals);
    renderRentals();
    showToast("تم حذف الإيجار");
  };

  function renderRentals() {
    const el = document.getElementById("rentalsList");
    if (!rentals.length) {
      el.innerHTML = `<div style="text-align:center;color:var(--muted);padding:18px;">لا توجد إيجارات مسجلة.</div>`;
    } else {
      el.innerHTML = rentals.map(r => `
        <div class="item-card">
          <div class="item-top">
            <div class="item-check">
              <span>${escapeHtml(r.customer)} — ${escapeHtml(r.equipment)}</span>
              <span style="font-size:0.74rem;padding:2px 8px;border-radius:999px;background:${r.active ? "var(--blue-soft)" : "var(--primary-soft)"};color:${r.active ? "var(--blue)" : "var(--primary)"};">
                ${r.active ? "قيد الإيجار" : "مكتمل"}
              </span>
            </div>
            <div class="item-money" style="color:var(--primary);">${formatIQD(r.total)}</div>
          </div>
          <div class="item-meta">
            <span>📅 من ${escapeHtml(r.startDate)} إلى ${escapeHtml(r.endDate)}</span>
            <span>⏱️ ${r.days} يوم × ${formatIQD(r.rate)}</span>
          </div>
          <div class="item-actions">
            <button class="btn btn-soft-green" onclick="toggleRentalActive('${r.id}')">${r.active ? "✔️ إنهاء الإيجار" : "إعادة تفعيل"}</button>
            <button class="btn btn-soft-red" onclick="deleteRental('${r.id}')">🗑️ حذف</button>
          </div>
        </div>
      `).join("");
    }

    const tot = rentals.reduce((s, r) => s + (Number(r.total) || 0), 0);
    const act = rentals.filter(r => r.active).length;
    document.getElementById("rentalStatTotal").textContent = formatIQD(tot);
    document.getElementById("rentalStatCount").textContent = String(rentals.length);
    document.getElementById("rentalStatActive").textContent = String(act);
  }

  // ---------------- SALES ----------------
  window.addSale = function() {
    const item = document.getElementById("sItem").value.trim();
    const qty = Math.max(1, parseFloat(document.getElementById("sQty").value || "1"));
    const price = parseAmount(document.getElementById("sPrice").value);
    const note = document.getElementById("sNote").value.trim();
    if (!item || price <= 0) return showToast("أدخل المادة وسعر الوحدة");

    sales.unshift({
      id: "s_" + Date.now(),
      item, qty, price, total: qty * price,
      date: new Date().toISOString().slice(0, 10),
      note
    });
    document.getElementById("sItem").value = "";
    document.getElementById("sQty").value = "1";
    document.getElementById("sPrice").value = "";
    document.getElementById("sNote").value = "";
    saveJson(KEYS.sales, sales);
    renderSales();
    showToast("تم تسجيل البيع");
  };

  window.deleteSale = function(id) {
    sales = sales.filter(s => s.id !== id);
    saveJson(KEYS.sales, sales);
    renderSales();
  };

  function renderSales() {
    const el = document.getElementById("salesList");
    if (!sales.length) {
      el.innerHTML = `<div style="text-align:center;color:var(--muted);padding:18px;">لا توجد مبيعات مسجلة.</div>`;
    } else {
      el.innerHTML = sales.map(s => `
        <div class="item-card">
          <div class="item-top">
            <div class="item-check"><span>${escapeHtml(s.item)} (${s.qty})</span></div>
            <div class="item-money" style="color:var(--primary);">${formatIQD(s.total)}</div>
          </div>
          <div class="item-meta">
            <span>📅 ${escapeHtml(s.date)}</span>
            <span>💵 سعر الوحدة: ${formatIQD(s.price)}</span>
            ${s.note ? `<span>📝 ${escapeHtml(s.note)}</span>` : ""}
          </div>
          <div class="item-actions">
            <button class="btn btn-soft-red" onclick="deleteSale('${s.id}')">🗑️ حذف</button>
          </div>
        </div>
      `).join("");
    }
    const sum = sales.reduce((a, b) => a + (Number(b.total) || 0), 0);
    document.getElementById("salesStatTotal").textContent = formatIQD(sum);
    document.getElementById("salesStatCount").textContent = String(sales.length);
  }

  // ---------------- STOCK ----------------
  window.addStockItem = function() {
    const name = document.getElementById("stName").value.trim();
    const qty = Math.max(0, parseFloat(document.getElementById("stQty").value || "0"));
    const price = parseAmount(document.getElementById("stPrice").value);
    if (!name) return showToast("أدخل اسم المادة");

    const idx = stock.findIndex(x => x.name.trim() === name);
    if (idx >= 0) {
      stock[idx] = { ...stock[idx], qty, price };
      showToast("تم تحديث المادة في المخزون");
    } else {
      stock.unshift({ id: "st_" + Date.now(), name, qty, price });
      showToast("تمت إضافة المادة للمخزون");
    }
    document.getElementById("stName").value = "";
    document.getElementById("stQty").value = "1";
    document.getElementById("stPrice").value = "0";
    saveJson(KEYS.stock, stock);
    renderStock();
  };

  window.deleteStockItem = function(id) {
    stock = stock.filter(x => x.id !== id);
    saveJson(KEYS.stock, stock);
    renderStock();
  };

  function renderStock() {
    const el = document.getElementById("stockList");
    if (!stock.length) {
      el.innerHTML = `<div style="text-align:center;color:var(--muted);padding:18px;">المخزون فارغ.</div>`;
    } else {
      el.innerHTML = stock.map(x => `
        <div class="item-card">
          <div class="item-top">
            <div class="item-check"><span>${escapeHtml(x.name)}</span></div>
            <div class="item-money" style="color:var(--blue);">الكمية: ${x.qty}</div>
          </div>
          <div class="item-meta">
            <span>💵 سعر البيع: ${formatIQD(x.price)}</span>
            <span>📦 القيمة: ${formatIQD((x.qty || 0) * (x.price || 0))}</span>
          </div>
          <div class="item-actions">
            <button class="btn btn-soft-red" onclick="deleteStockItem('${x.id}')">🗑️ حذف</button>
          </div>
        </div>
      `).join("");
    }
    const valSum = stock.reduce((a, b) => a + ((Number(b.qty) || 0) * (Number(b.price) || 0)), 0);
    document.getElementById("stockStatCount").textContent = String(stock.length);
    document.getElementById("stockStatValue").textContent = formatIQD(valSum);
  }

  function init() {
    const today = new Date().toISOString().slice(0, 10);
    document.getElementById("dDate").value = today;
    document.getElementById("rStart").value = today;
    document.getElementById("rEnd").value = today;

    debts = loadJson(KEYS.debts, [
      { id: "d1", name: "أبو علي الكهربائي", amount: 250000, phone: "07701234567", date: today, note: "كيبل 2.5 ملم وقواطع", paid: false },
      { id: "d2", name: "حسين محمود", amount: 140000, phone: "07809876543", date: today, note: "مواد إنشائية", paid: false }
    ]);
    rentals = loadJson(KEYS.rentals, []);
    sales = loadJson(KEYS.sales, []);
    stock = loadJson(KEYS.stock, []);

    updateRentalPreviewAmount();
    renderDebts();
    renderRentals();
    renderSales();
    renderStock();
  }

  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", init);
  } else {
    init();
  }
})();
</script>
</body>
</html>
