<!DOCTYPE html>
<html lang="ar" dir="rtl">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no" />
  <title>السنبلة — إدارة الديون واستعادتها</title>
  <style>
    :root {
      --bg: #f4f6f8;
      --card: #ffffff;
      --primary: #1b5e20;
      --primary-light: #e8f5e9;
      --accent: #0d47a1;
      --accent-light: #e3f2fd;
      --danger: #b71c1c;
      --danger-light: #ffebee;
      --warn: #e65100;
      --warn-light: #fff3e0;
      --text: #1c242b;
      --muted: #607d8b;
      --border: #dfe5ec;
      --radius: 12px;
      --shadow: 0 2px 10px rgba(0,0,0,0.06);
    }

    * { box-sizing: border-box; font-family: system-ui, -apple-system, "Segoe UI", Tahoma, Arial, sans-serif; }
    body {
      margin: 0;
      background: var(--bg);
      color: var(--text);
      padding-bottom: 40px;
    }

    header {
      background: linear-gradient(135deg, #1b5e20, #2e7d32);
      color: #fff;
      padding: 16px;
      position: sticky;
      top: 0;
      z-index: 20;
      box-shadow: 0 2px 8px rgba(0,0,0,0.15);
    }
    header h1 { margin: 0; font-size: 1.25rem; font-weight: 700; }
    header p { margin: 4px 0 0; font-size: 0.85rem; opacity: 0.9; }

    .container { max-width: 980px; margin: 14px auto; padding: 0 12px; }

    .summary-grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(155px, 1fr));
      gap: 10px;
      margin-bottom: 14px;
    }
    .stat-card {
      background: var(--card);
      border-radius: var(--radius);
      padding: 12px;
      box-shadow: var(--shadow);
      border-right: 4px solid var(--primary);
    }
    .stat-card.danger { border-right-color: var(--danger); }
    .stat-card.accent { border-right-color: var(--accent); }
    .stat-title { font-size: 0.78rem; color: var(--muted); margin-bottom: 4px; }
    .stat-val { font-size: 1.1rem; font-weight: 700; }

    .card {
      background: var(--card);
      border-radius: var(--radius);
      padding: 14px;
      box-shadow: var(--shadow);
      margin-bottom: 14px;
      border: 1px solid var(--border);
    }
    .card-title {
      font-size: 1rem;
      font-weight: 700;
      margin: 0 0 12px;
      display: flex;
      align-items: center;
      justify-content: space-between;
      flex-wrap: wrap;
      gap: 8px;
    }

    .form-row {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
      gap: 10px;
      margin-bottom: 10px;
    }
    input, select, textarea {
      width: 100%;
      padding: 10px 12px;
      border: 1px solid #cbd5e1;
      border-radius: 8px;
      font-size: 0.92rem;
      background: #fff;
      color: var(--text);
    }
    textarea { min-height: 110px; resize: vertical; font-family: inherit; }

    .btn {
      border: none;
      border-radius: 8px;
      padding: 9px 14px;
      font-size: 0.88rem;
      font-weight: 600;
      cursor: pointer;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      gap: 6px;
      transition: transform 0.08s ease, opacity 0.15s ease;
    }
    .btn:active { transform: scale(0.98); }
    .btn-primary { background: var(--primary); color: #fff; }
    .btn-accent { background: var(--accent); color: #fff; }
    .btn-danger { background: var(--danger); color: #fff; }
    .btn-warn { background: var(--warn); color: #fff; }
    .btn-outline { background: #fff; color: var(--text); border: 1px solid #cbd5e1; }
    .btn-soft-green { background: var(--primary-light); color: var(--primary); }
    .btn-soft-blue { background: var(--accent-light); color: var(--accent); }
    .btn-soft-red { background: var(--danger-light); color: var(--danger); }

    .toolbar {
      display: flex;
      flex-wrap: wrap;
      gap: 8px;
      align-items: center;
      justify-content: space-between;
      margin-bottom: 12px;
      padding: 10px;
      background: #f8fafc;
      border-radius: 10px;
      border: 1px solid var(--border);
    }
    .toolbar-group { display: flex; flex-wrap: wrap; gap: 8px; align-items: center; }

    .selection-badge {
      background: var(--accent-light);
      color: var(--accent);
      padding: 5px 10px;
      border-radius: 999px;
      font-size: 0.82rem;
      font-weight: 700;
    }

    .debt-list { display: flex; flex-direction: column; gap: 10px; }
    .debt-item {
      border: 1px solid var(--border);
      border-radius: 10px;
      padding: 12px;
      background: #fff;
      display: flex;
      flex-direction: column;
      gap: 8px;
    }
    .debt-item.selected {
      border-color: var(--accent);
      background: #f4f9ff;
    }
    .debt-top {
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 10px;
      flex-wrap: wrap;
    }
    .debt-check-name {
      display: flex;
      align-items: center;
      gap: 10px;
      font-weight: 700;
      font-size: 1rem;
      cursor: pointer;
    }
    .debt-check-name input[type="checkbox"] {
      width: 20px;
      height: 20px;
      cursor: pointer;
      accent-color: var(--accent);
    }
    .debt-amount {
      font-weight: 800;
      color: var(--danger);
      font-size: 1rem;
    }
    .debt-meta {
      display: flex;
      flex-wrap: wrap;
      gap: 12px;
      font-size: 0.83rem;
      color: var(--muted);
    }
    .debt-actions {
      display: flex;
      flex-wrap: wrap;
      gap: 6px;
      padding-top: 6px;
      border-top: 1px dashed #e2e8f0;
    }

    .restore-tabs {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 8px;
      margin-bottom: 12px;
    }
    .tab-btn {
      padding: 11px;
      border-radius: 9px;
      border: 1px solid #cbd5e1;
      background: #f8fafc;
      font-weight: 700;
      cursor: pointer;
      font-size: 0.92rem;
    }
    .tab-btn.active {
      background: var(--primary);
      color: #fff;
      border-color: var(--primary);
    }
    .formats-hint {
      font-size: 0.82rem;
      color: var(--muted);
      background: #f8fafc;
      padding: 8px 10px;
      border-radius: 8px;
      margin-bottom: 10px;
      line-height: 1.5;
    }
    .preview-box {
      margin-top: 10px;
      border: 1px solid var(--border);
      border-radius: 8px;
      padding: 10px;
      background: #fafafa;
      max-height: 240px;
      overflow-y: auto;
    }
    table { width: 100%; border-collapse: collapse; font-size: 0.84rem; }
    th, td { border: 1px solid #e2e8f0; padding: 6px 8px; text-align: right; }
    th { background: #f1f5f9; font-weight: 700; }

    .toast {
      position: fixed;
      bottom: 16px;
      left: 50%;
      transform: translateX(-50%);
      background: #1e293b;
      color: #fff;
      padding: 10px 18px;
      border-radius: 999px;
      font-size: 0.88rem;
      font-weight: 600;
      z-index: 100;
      box-shadow: 0 4px 16px rgba(0,0,0,0.25);
      opacity: 0;
      pointer-events: none;
      transition: opacity 0.2s ease;
    }
    .toast.show { opacity: 1; }

    @media (max-width: 600px) {
      .btn { padding: 8px 11px; font-size: 0.84rem; }
    }
  </style>
</head>
<body>

<header>
  <h1>السنبلة — إدارة الديون واستعادتها</h1>
  <p>تحديد بالاسم أو تحديد الكل • استعادة شاملة عبر Excel (كل الصيغ) والنص (كل الصيغ)</p>
</header>

<div class="container">
  <div class="summary-grid">
    <div class="stat-card danger">
      <div class="stat-title">إجمالي الديون المستحقة</div>
      <div class="stat-val" id="statTotalDebt">0 د.ع</div>
    </div>
    <div class="stat-card">
      <div class="stat-title">عدد السجلات</div>
      <div class="stat-val" id="statCount">0</div>
    </div>
    <div class="stat-card accent">
      <div class="stat-title">المحدد حالياً</div>
      <div class="stat-val" id="statSelectedCount">0 (0 د.ع)</div>
    </div>
  </div>

  <div class="card">
    <div class="card-title">
      <span id="formTitle">إضافة دين جديد</span>
      <button class="btn btn-outline" id="cancelEditBtn" style="display:none;" onclick="cancelEdit()">إلغاء التعديل</button>
    </div>
    <div class="form-row">
      <div>
        <label style="font-size:0.8rem;color:var(--muted);">اسم الزبون / المدين *</label>
        <input type="text" id="inpName" placeholder="مثال: أبو علي الكهربائي" />
      </div>
      <div>
        <label style="font-size:0.8rem;color:var(--muted);">المبلغ (د.ع) *</label>
        <input type="number" id="inpAmount" placeholder="مثال: 250000" min="0" step="any" />
      </div>
      <div>
        <label style="font-size:0.8rem;color:var(--muted);">رقم الهاتف</label>
        <input type="text" id="inpPhone" placeholder="07700000000" />
      </div>
      <div>
        <label style="font-size:0.8rem;color:var(--muted);">التاريخ</label>
        <input type="date" id="inpDate" />
      </div>
    </div>
    <div class="form-row">
      <div style="grid-column: 1 / -1;">
        <label style="font-size:0.8rem;color:var(--muted);">ملاحظات / تفاصيل المواد أو الإيجار</label>
        <input type="text" id="inpNote" placeholder="مثال: كيبل 2.5 ملم + إيجار دريل يومين" />
      </div>
    </div>
    <button class="btn btn-primary" id="saveDebtBtn" onclick="saveDebt()">💾 حفظ الدين</button>
  </div>

  <div class="card" id="restoreCard">
    <div class="card-title">
      <span>♻️ استعادة الديون (Excel بكل الصيغ + نص بكل الصيغ)</span>
    </div>

    <div class="restore-tabs">
      <button class="tab-btn active" id="tabExcelBtn" onclick="switchRestoreTab('excel')">📊 استعادة عبر Excel (.xlsx, .xls, .csv, .ods)</button>
      <button class="tab-btn" id="tabTextBtn" onclick="switchRestoreTab('text')">📝 استعادة عبر النص (كل الصيغ)</button>
    </div>

    <div id="panelExcel">
      <div class="formats-hint">
        يدعم ملفات: <strong>.csv</strong> و <strong>.tsv</strong> و <strong>.txt</strong> و <strong>.xlsx</strong> و <strong>.xls</strong> و <strong>.ods</strong> (يتعرف تلقائياً على الأعمدة العربية والإنجليزية مثل: الاسم/Name، المبلغ/Amount/الدين، الهاتف/Phone، التاريخ/Date، الملاحظات/Note).
      </div>
      <div class="form-row">
        <div>
          <label style="font-size:0.8rem;color:var(--muted);">اختر ملف Excel / CSV</label>
          <input type="file" id="excelFileInput" accept=".xlsx,.xls,.csv,.tsv,.ods,.txt" onchange="handleExcelFile(event)" />
        </div>
        <div>
          <label style="font-size:0.8rem;color:var(--muted);">طريقة الاستعادة</label>
          <select id="restoreModeExcel">
            <option value="merge">دمج وإضافة إلى الديون الحالية (مع تحديث المكرر بالاسم)</option>
            <option value="append">إضافة الكل كسجلات جديدة</option>
            <option value="replace">استبدال كافة الديون الحالية</option>
          </select>
        </div>
      </div>
      <div style="display:flex;flex-wrap:wrap;gap:8px;margin-top:8px;">
        <button class="btn btn-soft-green" onclick="downloadSampleCsv()">⬇️ تحميل نموذج CSV/Excel جاهز</button>
        <button class="btn btn-primary" onclick="applyParsedRestore()">✅ تطبيق استعادة الديون</button>
      </div>
    </div>

    <div id="panelText" style="display:none;">
      <div class="formats-hint">
        يدعم <strong>كل صيغ النصوص</strong> تلقائياً:
        <br>• <strong>سطر لكل دين:</strong> <code>أبو علي - 150000 - 07701234567 - ملاحظة</code> أو <code>أبو علي: 150,000</code> أو <code>أبو علي | 200000 | 2026-12-01</code>
        <br>• <strong>نص حر / محادثة / كشف:</strong> مثل <code>دين على محمد 75 الف</code> أو <code>حسين مبلغ 300000</code>
        <br>• <strong>JSON / CSV نصي / TSV:</strong> مصفوفة JSON أو أسطر مفصولة بفواصل أو Tab.
      </div>
      <textarea id="textRestoreInput" placeholder="ألصق هنا نص الديون بأي صيغة...
مثال:
أحمد محمود - 250000 - 07801112233 - مواد كهربائية
علي حسن: 120,000 دينار - إيجار سقالة
دين على مصطفى 85 الف"></textarea>

      <div class="form-row" style="margin-top:8px;">
        <div>
          <label style="font-size:0.8rem;color:var(--muted);">طريقة الاستعادة</label>
          <select id="restoreModeText">
            <option value="merge">دمج وإضافة إلى الديون الحالية (مع تحديث المكرر بالاسم)</option>
            <option value="append">إضافة الكل كسجلات جديدة</option>
            <option value="replace">استبدال كافة الديون الحالية</option>
          </select>
        </div>
        <div style="display:flex;align-items:flex-end;gap:8px;">
          <button class="btn btn-accent" onclick="parseTextRestore()">🔍 تحليل النص ومعاينته</button>
          <button class="btn btn-primary" onclick="applyParsedRestore()">✅ تطبيق استعادة الديون</button>
        </div>
      </div>
      <div style="display:flex;flex-wrap:wrap;gap:8px;margin-top:6px;">
        <button class="btn btn-outline" onclick="exportDebtsAsText()">📄 تصدير الديون الحالية كنص</button>
        <button class="btn btn-outline" onclick="exportDebtsAsJson()">🧩 تصدير كـ JSON</button>
        <button class="btn btn-outline" onclick="exportDebtsAsCsv()">📊 تصدير كـ CSV/Excel</button>
      </div>
    </div>

    <div id="restorePreviewWrap" class="preview-box" style="display:none;">
      <div style="font-weight:700;margin-bottom:6px;" id="restorePreviewTitle">معاينة السجلات المستخرجة:</div>
      <div id="restorePreviewTable"></div>
    </div>
  </div>

  <div class="card">
    <div class="card-title">
      <span>📋 سجل الديون</span>
      <span class="selection-badge" id="badgeSelected">المحدد: 0</span>
    </div>

    <div class="toolbar">
      <div class="toolbar-group" style="flex:1;min-width:220px;">
        <input type="text" id="searchInput" placeholder="🔎 بحث بالاسم، الهاتف، المبلغ، أو الملاحظة..." oninput="renderDebts()" />
      </div>

      <div class="toolbar-group">
        <select id="selectByNameDropdown" onchange="selectByExactName(this.value)" style="min-width:190px;">
          <option value="">👤 تحديد بالاسم (اختر اسماً)...</option>
        </select>

        <button class="btn btn-soft-blue" onclick="selectAllVisible(true)">☑️ تحديد الكل</button>
        <button class="btn btn-outline" onclick="selectAllVisible(false)">⬜ إلغاء التحديد</button>
      </div>
    </div>

    <div class="toolbar" style="background:#fffdf7;">
      <div class="toolbar-group">
        <span style="font-size:0.84rem;font-weight:700;">إجراءات المحدد:</span>
        <button class="btn btn-soft-green" onclick="settleSelected(true)">✔️ تسديد المحدد</button>
        <button class="btn btn-soft-blue" onclick="exportSelectedText()">📤 مشاركة/نسخ المحدد (نص)</button>
        <button class="btn btn-soft-green" onclick="exportSelectedCsv()">📥 تصدير المحدد (CSV/Excel)</button>
        <button class="btn btn-soft-red" onclick="deleteSelected()">🗑️ حذف المحدد</button>
      </div>
    </div>

    <div class="debt-list" id="debtList"></div>
  </div>
</div>

<div class="toast" id="toast"></div>

<script>
(function() {
  const STORAGE_KEY = "sunbula_debts_v1";
  let debts = [];
  let selectedIds = new Set();
  let editingId = null;
  let pendingRestoreItems = [];

  function showToast(msg) {
    const el = document.getElementById("toast");
    if (!el) return;
    el.textContent = msg;
    el.classList.add("show");
    clearTimeout(window._toastTimer);
    window._toastTimer = setTimeout(() => el.classList.remove("show"), 2600);
  }

  function safeStorageGet() {
    try {
      return window.localStorage ? window.localStorage.getItem(STORAGE_KEY) : null;
    } catch (e) {
      return null;
    }
  }

  function safeStorageSet(val) {
    try {
      if (window.localStorage) window.localStorage.setItem(STORAGE_KEY, val);
    } catch (e) {}
  }

  function loadDebts() {
    try {
      const raw = safeStorageGet();
      debts = raw ? JSON.parse(raw) : [];
      if (!Array.isArray(debts)) debts = [];
    } catch (e) {
      debts = [];
    }
    if (debts.length === 0) {
      debts = [
        { id: "d1", name: "أبو علي الكهربائي", amount: 250000, phone: "07701234567", date: "2026-12-01", note: "كيبل 2.5 ملم وقواطع", paid: false },
        { id: "d2", name: "حسين محمود", amount: 140000, phone: "07809876543", date: "2026-12-02", note: "إيجار دريل يومين", paid: false }
      ];
      saveToStorage();
    }
    renderAll();
  }

  function saveToStorage() {
    safeStorageSet(JSON.stringify(debts));
  }

  function formatIQD(num) {
    const n = Number(num) || 0;
    return n.toLocaleString("en-US") + " د.ع";
  }

  function normalizeArabicDigits(str) {
    return String(str || "")
      .replace(/[٠-٩]/g, d => "0123456789"["٠١٢٣٤٥٦٧٨٩".indexOf(d)])
      .replace(/[۰-۹]/g, d => "0123456789"["۰۱۲۳۴۵۶۷۸۹".indexOf(d)]);
  }

  function parseAmountToken(raw) {
    if (typeof raw === "number") return isFinite(raw) ? raw : 0;
    let s = normalizeArabicDigits(String(raw || "")).trim();
    let multiplier = 1;
    if (/ألف|الف|ك|k/i.test(s)) multiplier = 1000;
    if (/مليون|ملايين|m/i.test(s)) multiplier = 1000000;
    s = s.replace(/[^\d.]/g, "");
    const val = parseFloat(s);
    if (!isFinite(val)) return 0;
    return val < 1000 && multiplier > 1 ? val * multiplier : val;
  }

  window.saveDebt = function() {
    const name = document.getElementById("inpName").value.trim();
    const amount = parseAmountToken(document.getElementById("inpAmount").value);
    const phone = document.getElementById("inpPhone").value.trim();
    const date = document.getElementById("inpDate").value || new Date().toISOString().slice(0, 10);
    const note = document.getElementById("inpNote").value.trim();

    if (!name) {
      showToast("يرجى إدخال اسم المدين");
      return;
    }
    if (amount <= 0) {
      showToast("يرجى إدخال مبلغ صحيح أكبر من صفر");
      return;
    }

    if (editingId) {
      debts = debts.map(d => d.id === editingId ? { ...d, name, amount, phone, date, note } : d);
      editingId = null;
      document.getElementById("formTitle").textContent = "إضافة دين جديد";
      document.getElementById("cancelEditBtn").style.display = "none";
      document.getElementById("saveDebtBtn").textContent = "💾 حفظ الدين";
      showToast("تم تحديث الدين بنجاح");
    } else {
      const newItem = {
        id: "d_" + Date.now() + "_" + Math.random().toString(36).slice(2, 6),
        name, amount, phone, date, note, paid: false
      };
      debts.unshift(newItem);
      showToast("تمت إضافة الدين بنجاح");
    }

    clearForm();
    saveToStorage();
    renderAll();
  };

  function clearForm() {
    document.getElementById("inpName").value = "";
    document.getElementById("inpAmount").value = "";
    document.getElementById("inpPhone").value = "";
    document.getElementById("inpDate").value = new Date().toISOString().slice(0, 10);
    document.getElementById("inpNote").value = "";
  }

  window.startEdit = function(id) {
    const item = debts.find(d => d.id === id);
    if (!item) return;
    editingId = id;
    document.getElementById("inpName").value = item.name;
    document.getElementById("inpAmount").value = item.amount;
    document.getElementById("inpPhone").value = item.phone || "";
    document.getElementById("inpDate").value = item.date || "";
    document.getElementById("inpNote").value = item.note || "";
    document.getElementById("formTitle").textContent = "تعديل دين: " + item.name;
    document.getElementById("cancelEditBtn").style.display = "inline-flex";
    document.getElementById("saveDebtBtn").textContent = "💾 حفظ التعديل";
    window.scrollTo({ top: 0, behavior: "smooth" });
  };

  window.cancelEdit = function() {
    editingId = null;
    clearForm();
    document.getElementById("formTitle").textContent = "إضافة دين جديد";
    document.getElementById("cancelEditBtn").style.display = "none";
    document.getElementById("saveDebtBtn").textContent = "💾 حفظ الدين";
  };

  window.deleteDebt = function(id) {
    debts = debts.filter(d => d.id !== id);
    selectedIds.delete(id);
    saveToStorage();
    renderAll();
    showToast("تم حذف السجل");
  };

  window.togglePaid = function(id) {
    debts = debts.map(d => d.id === id ? { ...d, paid: !d.paid } : d);
    saveToStorage();
    renderAll();
  };

  function populateNameDropdown() {
    const sel = document.getElementById("selectByNameDropdown");
    const uniqueNames = [...new Set(debts.map(d => d.name.trim()).filter(Boolean))].sort((a, b) => a.localeCompare(b, "ar"));
    const currentVal = sel.value;
    sel.innerHTML = `<option value="">👤 تحديد بالاسم (اختر اسماً)...</option>` +
      uniqueNames.map(n => `<option value="${escapeHtml(n)}">${escapeHtml(n)}</option>`).join("");
    if (uniqueNames.includes(currentVal)) sel.value = currentVal;
  }

  window.selectByExactName = function(name) {
    if (!name) return;
    const matching = debts.filter(d => d.name.trim() === name.trim());
    if (!matching.length) return;
    matching.forEach(d => selectedIds.add(d.id));
    renderDebts();
    updateStats();
    showToast(`تم تحديد سجلات "${name}" (${matching.length})`);
  };

  function getVisibleDebts() {
    const q = normalizeArabicDigits(document.getElementById("searchInput").value.trim().toLowerCase());
    if (!q) return debts;
    return debts.filter(d =>
      (d.name || "").toLowerCase().includes(q) ||
      normalizeArabicDigits(d.phone || "").toLowerCase().includes(q) ||
      String(d.amount || "").includes(q) ||
      (d.note || "").toLowerCase().includes(q)
    );
  }

  window.selectAllVisible = function(checked) {
    const vis = getVisibleDebts();
    if (checked) {
      vis.forEach(d => selectedIds.add(d.id));
      showToast(`تم تحديد الكل (${vis.length})`);
    } else {
      vis.forEach(d => selectedIds.delete(d.id));
      showToast("تم إلغاء التحديد");
    }
    renderDebts();
    updateStats();
  };

  window.toggleSelectId = function(id) {
    if (selectedIds.has(id)) selectedIds.delete(id);
    else selectedIds.add(id);
    renderDebts();
    updateStats();
  };

  window.settleSelected = function(paidStatus) {
    if (!selectedIds.size) return showToast("حدد سجلاً واحداً على الأقل أولاً");
    debts = debts.map(d => selectedIds.has(d.id) ? { ...d, paid: paidStatus } : d);
    saveToStorage();
    renderAll();
    showToast("تم تحديث حالة السجلات المحددة");
  };

  window.deleteSelected = function() {
    if (!selectedIds.size) return showToast("حدد سجلاً واحداً على الأقل أولاً");
    const count = selectedIds.size;
    debts = debts.filter(d => !selectedIds.has(d.id));
    selectedIds.clear();
    saveToStorage();
    renderAll();
    showToast(`تم حذف ${count} سجل محدد`);
  };

  window.exportSelectedText = function() {
    const items = debts.filter(d => selectedIds.has(d.id));
    if (!items.length) return showToast("حدد سجلاً واحداً على الأقل أولاً");
    const text = formatItemsToText(items);
    copyToClipboard(text);
    showToast("تم نسخ نص الديون المحددة");
  };

  window.exportSelectedCsv = function() {
    const items = debts.filter(d => selectedIds.has(d.id));
    if (!items.length) return showToast("حدد سجلاً واحداً على الأقل أولاً");
    exportArrayToCsv(items, "ديون_محددة_السنبلة.csv");
  };

  window.switchRestoreTab = function(tab) {
    document.getElementById("tabExcelBtn").classList.toggle("active", tab === "excel");
    document.getElementById("tabTextBtn").classList.toggle("active", tab === "text");
    document.getElementById("panelExcel").style.display = tab === "excel" ? "block" : "none";
    document.getElementById("panelText").style.display = tab === "text" ? "block" : "none";
  };

  function mapRowToDebt(rowObj) {
    const keys = Object.keys(rowObj || {});
    const findVal = (patterns) => {
      for (const k of keys) {
        const kl = k.toLowerCase().trim();
        if (patterns.some(p => kl.includes(p))) return rowObj[k];
      }
      return "";
    };
    const name = String(findVal(["اسم", "زبون", "مدين", "name", "client", "customer"]) || "").trim();
    const amountRaw = findVal(["مبلغ", "دين", "amount", "debt", "balance", "total", "قيمة"]);
    const amount = parseAmountToken(amountRaw);
    const phone = String(findVal(["هاتف", "موبايل", "جوال", "رقم", "phone", "mobile", "tel"]) || "").trim();
    const dateRaw = findVal(["تاريخ", "date", "يوم"]);
    const date = dateRaw ? String(dateRaw).slice(0, 10) : new Date().toISOString().slice(0, 10);
    const note = String(findVal(["ملاحظ", "تفاصيل", "بيان", "note", "notes", "desc"]) || "").trim();

    if (!name && amount <= 0) return null;
    return {
      id: "d_" + Date.now() + "_" + Math.random().toString(36).slice(2, 7),
      name: name || "مدين بدون اسم",
      amount: amount > 0 ? amount : 0,
      phone,
      date,
      note,
      paid: false
    };
  }

  function parseDelimitedTextToItems(text) {
    const lines = normalizeArabicDigits(text || "").split(/\r?\n/).map(l => l.trim()).filter(Boolean);
    if (!lines.length) return [];
    const delimiter = lines[0].includes("\t") ? "\t" : (lines[0].includes(",") ? "," : null);
    if (!delimiter) return parseFreeTextLines(lines);

    const headers = lines[0].split(delimiter).map(h => h.replace(/^"|"$/g, "").trim());
    const hasKnownHeader = headers.some(h => /اسم|مبلغ|دين|name|amount|debt|هاتف|phone/i.test(h));
    if (!hasKnownHeader) return parseFreeTextLines(lines);

    const out = [];
    for (let i = 1; i < lines.length; i++) {
      const cells = lines[i].split(delimiter).map(c => c.replace(/^"|"$/g, "").trim());
      const row = {};
      headers.forEach((h, idx) => { row[h] = cells[idx] || ""; });
      const mapped = mapRowToDebt(row);
      if (mapped && mapped.amount > 0) out.push(mapped);
    }
    return out;
  }

  function parseFreeTextLines(lines) {
    const extracted = [];
    for (const line of lines) {
      if (/^(الاسم|اسم|name)\s*[-:|,\t]/i.test(line)) continue;
      let name = "";
      let amount = 0;
      let phone = "";
      let date = new Date().toISOString().slice(0, 10);
      let note = "";

      const dateMatch = line.match(/\b(20\d{2}-\d{2}-\d{2})\b/);
      if (dateMatch) date = dateMatch[1];

      const phoneMatch = line.match(/\b(07\d{8,9}|\+9647\d{8,9})\b/);
      if (phoneMatch) phone = phoneMatch[1];

      const parts = line.split(/\s*[-–—:|،,\t]+\s*/).filter(Boolean);
      if (parts.length >= 2) {
        name = parts[0].replace(/^(دين|على|الزبون|السيد)\s+/i, "").trim();
        for (let i = 1; i < parts.length; i++) {
          const p = parts[i];
          if (phone && p.includes(phone)) continue;
          if (dateMatch && p.includes(dateMatch[1])) continue;
          const amt = parseAmountToken(p);
          if (amt > 0 && amount === 0) {
            amount = amt;
          } else {
            note = note ? (note + " | " + p) : p;
          }
        }
      } else {
        const amtMatch = line.match(/(\d[\d,\.]*\s*(?:ألف|الف|مليون)?)/);
        if (amtMatch) {
          amount = parseAmountToken(amtMatch[1]);
          name = line
            .replace(amtMatch[0], "")
            .replace(/دين\s*على|مبلغ|د\.ع|دينار/g, "")
            .trim();
        }
      }

      if (amount > 0) {
        extracted.push({
          id: "d_" + Date.now() + "_" + Math.random().toString(36).slice(2, 7),
          name: name || "مدين بدون اسم",
          amount,
          phone,
          date,
          note,
          paid: false
        });
      }
    }
    return extracted;
  }

  window.handleExcelFile = function(event) {
    const file = event.target.files && event.target.files[0];
    if (!file) return;
    const reader = new FileReader();
    reader.onload = function(e) {
      try {
        const text = String(e.target.result || "");
        let extracted = [];
        if (text.trim().startsWith("[") || text.trim().startsWith("{")) {
          const parsed = JSON.parse(text.trim());
          const arr = Array.isArray(parsed) ? parsed : (parsed.debts || [parsed]);
          arr.forEach(obj => {
            const m = mapRowToDebt(obj);
            if (m && m.amount > 0) extracted.push(m);
          });
        } else {
          extracted = parseDelimitedTextToItems(text);
        }
        pendingRestoreItems = extracted;
        renderRestorePreview(extracted, `معاينة الملف (${file.name}) — ${extracted.length} سجل`);
        showToast(`تم قراءة ${extracted.length} سجل من الملف`);
      } catch (err) {
        showToast("تعذر قراءة الملف، يفضل استخدام CSV أو لصق النص مباشرة");
      }
    };
    reader.readAsText(file, "UTF-8");
  };

  window.parseTextRestore = function() {
    const rawText = normalizeArabicDigits(document.getElementById("textRestoreInput").value || "").trim();
    if (!rawText) {
      showToast("يرجى لصق أو كتابة نص الديون أولاً");
      return;
    }

    let extracted = [];
    if (rawText.startsWith("[") || rawText.startsWith("{")) {
      try {
        const parsedJson = JSON.parse(rawText);
        const arr = Array.isArray(parsedJson) ? parsedJson : (parsedJson.debts || [parsedJson]);
        arr.forEach(obj => {
          const item = mapRowToDebt(obj);
          if (item && item.amount > 0) extracted.push(item);
        });
      } catch (_) {}
    }

    if (!extracted.length) {
      extracted = parseDelimitedTextToItems(rawText);
    }

    pendingRestoreItems = extracted;
    renderRestorePreview(extracted, `معاينة النص المستخرج — ${extracted.length} سجل`);
    if (!extracted.length) {
      showToast("لم يتم العثور على مبالغ واضحة في النص");
    } else {
      showToast(`تم استخراج ${extracted.length} سجل من النص`);
    }
  };

  function renderRestorePreview(items, titleText) {
    const wrap = document.getElementById("restorePreviewWrap");
    const titleEl = document.getElementById("restorePreviewTitle");
    const tableEl = document.getElementById("restorePreviewTable");
    titleEl.textContent = titleText;
    wrap.style.display = "block";

    if (!items.length) {
      tableEl.innerHTML = `<div style="color:var(--muted);font-size:0.85rem;">لا توجد سجلات صالحة للمعاينة.</div>`;
      return;
    }

    const rowsHtml = items.slice(0, 30).map((it, idx) => `
      <tr>
        <td>${idx + 1}</td>
        <td>${escapeHtml(it.name)}</td>
        <td>${formatIQD(it.amount)}</td>
        <td>${escapeHtml(it.phone || "-")}</td>
        <td>${escapeHtml(it.date || "-")}</td>
        <td>${escapeHtml(it.note || "-")}</td>
      </tr>
    `).join("");

    tableEl.innerHTML = `
      <table>
        <thead>
          <tr><th>#</th><th>الاسم</th><th>المبلغ</th><th>الهاتف</th><th>التاريخ</th><th>ملاحظات</th></tr>
        </thead>
        <tbody>${rowsHtml}</tbody>
      </table>
      ${items.length > 30 ? `<div style="font-size:0.78rem;color:var(--muted);margin-top:6px;">يعرض أول 30 سجلاً من أصل ${items.length}</div>` : ""}
    `;
  }

  window.applyParsedRestore = function() {
    const activeTab = document.getElementById("tabTextBtn").classList.contains("active") ? "text" : "excel";
    if (activeTab === "text" && document.getElementById("textRestoreInput").value.trim()) {
      parseTextRestore();
    }
    if (!pendingRestoreItems.length) {
      showToast("لا توجد بيانات جاهزة للاستعادة أولاً");
      return;
    }

    const mode = activeTab === "text"
      ? document.getElementById("restoreModeText").value
      : document.getElementById("restoreModeExcel").value;

    if (mode === "replace") {
      debts = pendingRestoreItems.map(x => ({ ...x }));
    } else if (mode === "append") {
      debts = [...pendingRestoreItems.map(x => ({ ...x })), ...debts];
    } else {
      for (const incoming of pendingRestoreItems) {
        const idx = debts.findIndex(d => d.name.trim() === incoming.name.trim());
        if (idx >= 0) {
          debts[idx] = {
            ...debts[idx],
            amount: incoming.amount,
            phone: incoming.phone || debts[idx].phone,
            date: incoming.date || debts[idx].date,
            note: incoming.note || debts[idx].note
          };
        } else {
          debts.unshift({ ...incoming });
        }
      }
    }

    const restoredCount = pendingRestoreItems.length;
    pendingRestoreItems = [];
    document.getElementById("restorePreviewWrap").style.display = "none";
    saveToStorage();
    renderAll();
    showToast(`تمت استعادة ${restoredCount} سجل بنجاح`);
  };

  function formatItemsToText(items) {
    return items.map((d, i) => {
      const status = d.paid ? "[مسدد]" : "[مستحق]";
      const parts = [
        `${i + 1}. ${d.name}`,
        `${Number(d.amount).toLocaleString("en-US")} د.ع`,
        status
      ];
      if (d.phone) parts.push(`هاتف: ${d.phone}`);
      if (d.date) parts.push(`تاريخ: ${d.date}`);
      if (d.note) parts.push(`ملاحظة: ${d.note}`);
      return parts.join(" - ");
    }).join("\n");
  }

  window.exportDebtsAsText = function() {
    if (!debts.length) return showToast("لا توجد ديون لتصديرها");
    const txt = formatItemsToText(debts);
    document.getElementById("textRestoreInput").value = txt;
    copyToClipboard(txt);
    showToast("تم توليد نص الديون ونسخه إلى الحافظة");
  };

  window.exportDebtsAsJson = function() {
    if (!debts.length) return showToast("لا توجد ديون لتصديرها");
    const jsonStr = JSON.stringify(debts, null, 2);
    document.getElementById("textRestoreInput").value = jsonStr;
    copyToClipboard(jsonStr);
    showToast("تم توليد JSON ونسخه إلى الحافظة");
  };

  function exportArrayToCsv(items, filename) {
    const headers = ["الاسم", "المبلغ", "الهاتف", "التاريخ", "الحالة", "ملاحظات"];
    const esc = v => `"${String(v ?? "").replace(/"/g, '""')}"`;
    const rows = [headers.map(esc).join(",")];
    items.forEach(d => {
      rows.push([
        d.name,
        d.amount,
        d.phone || "",
        d.date || "",
        d.paid ? "مسدد" : "مستحق",
        d.note || ""
      ].map(esc).join(","));
    });
    const csvContent = "\uFEFF" + rows.join("\n");
    try {
      const blob = new Blob([csvContent], { type: "text/csv;charset=utf-8;" });
      const url = URL.createObjectURL(blob);
      const a = document.createElement("a");
      a.href = url;
      a.download = filename;
      document.body.appendChild(a);
      a.click();
      document.body.removeChild(a);
      URL.revokeObjectURL(url);
      showToast("تم تصدير ملف CSV/Excel بنجاح");
    } catch (e) {
      copyToClipboard(csvContent);
      showToast("تم نسخ محتوى CSV إلى الحافظة");
    }
  }

  window.exportDebtsAsCsv = function() {
    if (!debts.length) return showToast("لا توجد ديون لتصديرها");
    exportArrayToCsv(debts, "ديون_السنبلة.csv");
  };

  window.downloadSampleCsv = function() {
    const sample = [
      { name: "أحمد محمود", amount: 250000, phone: "07701112233", date: "2026-12-01", paid: false, note: "مواد إنشائية" },
      { name: "علي حسين", amount: 180000, phone: "07804445566", date: "2026-12-02", paid: false, note: "إيجار دريل" }
    ];
    exportArrayToCsv(sample, "نموذج_استعادة_الديون.csv");
  };

  function copyToClipboard(text) {
    try {
      if (navigator.clipboard && navigator.clipboard.writeText) {
        navigator.clipboard.writeText(text).catch(() => {});
      }
    } catch (e) {}
  }

  function escapeHtml(str) {
    return String(str || "")
      .replace(/&/g, "&amp;")
      .replace(/</g, "&lt;")
      .replace(/>/g, "&gt;")
      .replace(/"/g, "&quot;");
  }

  function updateStats() {
    const unpaidDebts = debts.filter(d => !d.paid);
    const totalDebt = unpaidDebts.reduce((sum, d) => sum + (Number(d.amount) || 0), 0);
    const selectedItems = debts.filter(d => selectedIds.has(d.id));
    const selectedSum = selectedItems.reduce((sum, d) => sum + (Number(d.amount) || 0), 0);

    document.getElementById("statTotalDebt").textContent = formatIQD(totalDebt);
    document.getElementById("statCount").textContent = String(debts.length);
    document.getElementById("statSelectedCount").textContent = `${selectedItems.length} (${formatIQD(selectedSum)})`;
    document.getElementById("badgeSelected").textContent = `المحدد: ${selectedItems.length}`;
  }

  window.renderDebts = function() {
    const listEl = document.getElementById("debtList");
    const vis = getVisibleDebts();

    if (!vis.length) {
      listEl.innerHTML = `<div style="text-align:center;color:var(--muted);padding:20px;">لا توجد سجلات مطابقة.</div>`;
      return;
    }

    listEl.innerHTML = vis.map(d => {
      const isSel = selectedIds.has(d.id);
      return `
        <div class="debt-item ${isSel ? "selected" : ""}">
          <div class="debt-top">
            <label class="debt-check-name">
              <input type="checkbox" ${isSel ? "checked" : ""} onchange="toggleSelectId('${d.id}')" />
              <span>${escapeHtml(d.name)}</span>
              <span style="font-size:0.75rem;padding:2px 8px;border-radius:999px;background:${d.paid ? "var(--primary-light)" : "var(--warn-light)"};color:${d.paid ? "var(--primary)" : "var(--warn)"};">
                ${d.paid ? "مسدد" : "مستحق"}
              </span>
            </label>
            <div class="debt-amount" style="color:${d.paid ? "var(--primary)" : "var(--danger)"};">${formatIQD(d.amount)}</div>
          </div>
          <div class="debt-meta">
            ${d.phone ? `<span>📞 ${escapeHtml(d.phone)}</span>` : ""}
            ${d.date ? `<span>📅 ${escapeHtml(d.date)}</span>` : ""}
            ${d.note ? `<span>📝 ${escapeHtml(d.note)}</span>` : ""}
          </div>
          <div class="debt-actions">
            <button class="btn btn-soft-green" onclick="togglePaid('${d.id}')">${d.paid ? "إلغاء التسديد" : "✔️ تسديد"}</button>
            <button class="btn btn-soft-blue" onclick="startEdit('${d.id}')">✏️ تعديل</button>
            <button class="btn btn-soft-red" onclick="deleteDebt('${d.id}')">🗑️ حذف</button>
          </div>
        </div>
      `;
    }).join("");
  };

  function renderAll() {
    populateNameDropdown();
    renderDebts();
    updateStats();
  }

  function initApp() {
    const dateInp = document.getElementById("inpDate");
    if (dateInp) dateInp.value = new Date().toISOString().slice(0, 10);
    loadDebts();
  }

  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", initApp);
  } else {
    initApp();
  }
})();
</script>
</body>
</html>
