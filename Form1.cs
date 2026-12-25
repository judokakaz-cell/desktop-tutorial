using System.Data;
using System.Drawing;
using Microsoft.Data.SqlClient;

namespace TourismAgencyApp;

public sealed class Form1 : Form
{
    internal const string ConnectionString = "Server=localhost,59474;Database=TourismAgency;Trusted_Connection=True;TrustServerCertificate=True;Encrypt=False;";

    private sealed record Module(string Table, string Caption);
    private static readonly Module[] Modules =
    {
        new("Tours", "Туры"), new("TourDepartures", "Выезды"), new("Bookings", "Бронирования"),
        new("Clients", "Клиенты"), new("Payments", "Оплаты"), new("Reviews", "Отзывы"),
        new("Complaints", "Претензии"), new("Tourists", "Туристы"), new("BookingTourists", "Туристы в бронированиях"),
        new("BookingServices", "Услуги в бронированиях"), new("AdditionalServices", "Дополнительные услуги"),
        new("Employees", "Сотрудники"), new("TourOperators", "Туроператоры"), new("Destinations", "Направления"),
        new("Hotels", "Отели")
    };

    private readonly DataGridView _grid = new();
    private readonly Label _status = new();
    private readonly Label _heading = new();
    private readonly TextBox _search = new();
    private readonly FlowLayoutPanel _navigation = new();
    private DataTable? _currentTable;
    private string _currentModule = "Tours";

    public Form1()
    {
        Text = "TourismAgency — информационная система туристического агентства";
        StartPosition = FormStartPosition.CenterScreen;
        MinimumSize = new Size(1100, 700);
        Size = new Size(1450, 900);
        BackColor = Color.FromArgb(245, 247, 250);
        BuildInterface();
        Shown += (_, _) => CheckConnectionAndLoad();
    }

    private void BuildInterface()
    {
        var root = new TableLayoutPanel { Dock = DockStyle.Fill, ColumnCount = 2, RowCount = 1, BackColor = BackColor };
        root.ColumnStyles.Add(new ColumnStyle(SizeType.Absolute, 245));
        root.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100));
        Controls.Add(root);

        var side = new Panel { Dock = DockStyle.Fill, BackColor = Color.FromArgb(27, 45, 68), Padding = new Padding(14) };
        root.Controls.Add(side, 0, 0);
        var brand = new Label { Text = "TOURISM\nAGENCY", ForeColor = Color.White, Font = new Font("Segoe UI", 19, FontStyle.Bold), AutoSize = false, Height = 82, Dock = DockStyle.Top, TextAlign = ContentAlignment.MiddleLeft };
        side.Controls.Add(brand);
        var navTitle = new Label { Text = "РАЗДЕЛЫ СИСТЕМЫ", ForeColor = Color.FromArgb(174, 193, 214), Font = new Font("Segoe UI", 8, FontStyle.Bold), Dock = DockStyle.Top, Height = 28, TextAlign = ContentAlignment.MiddleLeft };
        side.Controls.Add(navTitle);
        _navigation.Dock = DockStyle.Fill;
        _navigation.FlowDirection = FlowDirection.TopDown;
        _navigation.WrapContents = false;
        _navigation.AutoScroll = true;
        side.Controls.Add(_navigation);
        foreach (var module in Modules)
        {
            var button = new Button { Text = module.Caption, Tag = module.Table, Width = 210, Height = 38, FlatStyle = FlatStyle.Flat, BackColor = Color.FromArgb(39, 62, 91), ForeColor = Color.White, TextAlign = ContentAlignment.MiddleLeft, Padding = new Padding(12, 0, 0, 0), Font = new Font("Segoe UI", 9.5f), Margin = new Padding(0, 3, 0, 3), Cursor = Cursors.Hand };
            button.FlatAppearance.BorderSize = 0;
            button.Click += (_, _) => SelectModule((string)button.Tag!);
            _navigation.Controls.Add(button);
        }

        var main = new TableLayoutPanel { Dock = DockStyle.Fill, Padding = new Padding(24, 18, 24, 16), RowCount = 4, ColumnCount = 1 };
        main.RowStyles.Add(new RowStyle(SizeType.Absolute, 58));
        main.RowStyles.Add(new RowStyle(SizeType.Absolute, 58));
        main.RowStyles.Add(new RowStyle(SizeType.Percent, 100));
        main.RowStyles.Add(new RowStyle(SizeType.Absolute, 32));
        root.Controls.Add(main, 1, 0);

        _heading.Text = "Туры";
        _heading.Font = new Font("Segoe UI", 22, FontStyle.Bold);
        _heading.ForeColor = Color.FromArgb(27, 45, 68);
        _heading.Dock = DockStyle.Fill;
        _heading.TextAlign = ContentAlignment.MiddleLeft;
        main.Controls.Add(_heading, 0, 0);

        var toolbar = new FlowLayoutPanel { Dock = DockStyle.Fill, FlowDirection = FlowDirection.LeftToRight, WrapContents = false, Padding = new Padding(0, 5, 0, 0) };
        main.Controls.Add(toolbar, 0, 1);
        AddToolbarButton(toolbar, "Обновить", (_, _) => LoadCurrentTable());
        AddToolbarButton(toolbar, "Добавить", (_, _) => AddRecord());
        AddToolbarButton(toolbar, "Изменить", (_, _) => EditRecord());
        AddToolbarButton(toolbar, "Удалить", (_, _) => DeleteRecord());
        AddToolbarButton(toolbar, "Новое бронирование", (_, _) => CreateBooking(), Color.FromArgb(28, 125, 92));
        AddToolbarButton(toolbar, "Экспорт CSV", (_, _) => ExportCsv());
        _search.Width = 210;
        _search.Height = 34;
        _search.Font = new Font("Segoe UI", 10);
        _search.PlaceholderText = "Поиск в таблице...";
        _search.Margin = new Padding(12, 3, 0, 0);
        _search.TextChanged += (_, _) => ApplySearch();
        toolbar.Controls.Add(_search);

        _grid.Dock = DockStyle.Fill;
        _grid.ReadOnly = true;
        _grid.AllowUserToAddRows = false;
        _grid.AllowUserToDeleteRows = false;
        _grid.MultiSelect = false;
        _grid.SelectionMode = DataGridViewSelectionMode.FullRowSelect;
        _grid.AutoSizeColumnsMode = DataGridViewAutoSizeColumnsMode.DisplayedCells;
        _grid.BackgroundColor = Color.White;
        _grid.BorderStyle = BorderStyle.None;
        _grid.RowHeadersVisible = false;
        _grid.EnableHeadersVisualStyles = false;
        _grid.ColumnHeadersDefaultCellStyle.BackColor = Color.FromArgb(230, 237, 245);
        _grid.ColumnHeadersDefaultCellStyle.ForeColor = Color.FromArgb(27, 45, 68);
        _grid.ColumnHeadersDefaultCellStyle.Font = new Font("Segoe UI", 9, FontStyle.Bold);
        _grid.DefaultCellStyle.Font = new Font("Segoe UI", 9);
        _grid.DefaultCellStyle.SelectionBackColor = Color.FromArgb(207, 228, 245);
        _grid.DefaultCellStyle.SelectionForeColor = Color.Black;
        _grid.AlternatingRowsDefaultCellStyle.BackColor = Color.FromArgb(248, 250, 252);
        _grid.CellDoubleClick += (_, _) => EditRecord();
        main.Controls.Add(_grid, 0, 2);

        _status.Dock = DockStyle.Fill;
        _status.TextAlign = ContentAlignment.MiddleLeft;
        _status.ForeColor = Color.DimGray;
        _status.Font = new Font("Segoe UI", 9);
        main.Controls.Add(_status, 0, 3);
    }

    private static void AddToolbarButton(Control parent, string text, EventHandler click, Color? color = null)
    {
        var b = new Button { Text = text, AutoSize = true, Height = 36, FlatStyle = FlatStyle.Flat, BackColor = color ?? Color.White, ForeColor = color.HasValue ? Color.White : Color.FromArgb(40, 55, 72), Font = new Font("Segoe UI", 9, FontStyle.Bold), Padding = new Padding(10, 0, 10, 0), Margin = new Padding(0, 0, 8, 0), Cursor = Cursors.Hand };
        b.FlatAppearance.BorderColor = Color.FromArgb(210, 218, 228);
        b.Click += click;
        parent.Controls.Add(b);
    }

    private void CheckConnectionAndLoad()
    {
        try
        {
            using var connection = new SqlConnection(ConnectionString);
            connection.Open();
            _status.Text = $"Подключено к SQL Server | База: TourismAgency | Сервер: localhost,59474";
            LoadCurrentTable();
        }
        catch (Exception ex)
        {
            _status.Text = "Нет подключения к базе данных.";
            MessageBox.Show("Не удалось подключиться к базе TourismAgency.\n\nПроверьте, что служба SQL Server запущена и экземпляр доступен по адресу localhost,59474.\n\nПодробности: " + ex.Message, "Подключение к базе данных", MessageBoxButtons.OK, MessageBoxIcon.Error);
        }
    }

    private void SelectModule(string table)
    {
        _currentModule = table;
        _heading.Text = Modules.First(m => m.Table == table).Caption;
        _search.Clear();
        LoadCurrentTable();
    }

    private void LoadCurrentTable()
    {
        try
        {
            using var connection = new SqlConnection(ConnectionString);
            using var adapter = new SqlDataAdapter($"SELECT TOP (2000) * FROM dbo.{Q(_currentModule)} ORDER BY 1 DESC", connection);
            var table = new DataTable();
            adapter.Fill(table);
            _currentTable = table;
            _grid.DataSource = table;
            ApplySearch();
            _status.Text = $"Раздел: {_heading.Text} | Записей: {table.Rows.Count} | Двойной щелчок по строке — редактирование";
        }
        catch (Exception ex) { ShowError("Не удалось загрузить раздел.", ex); }
    }

    private void ApplySearch()
    {
        if (_currentTable == null) return;
        var view = _currentTable.DefaultView;
        var term = _search.Text.Trim().Replace("'", "''").Replace("[", "[[]").Replace("%", "[%]").Replace("*", "[*]");
        if (term.Length == 0) { view.RowFilter = ""; return; }
        var filters = _currentTable.Columns.Cast<DataColumn>()
            .Where(c => c.DataType == typeof(string) || c.DataType == typeof(int) || c.DataType == typeof(decimal) || c.DataType == typeof(DateTime))
            .Select(c => $"CONVERT([{c.ColumnName.Replace("]", "]]")}], 'System.String') LIKE '%{term}%'");
        try { view.RowFilter = string.Join(" OR ", filters); } catch { view.RowFilter = ""; }
    }

    private void AddRecord()
    {
        if (_currentModule == "Bookings") { CreateBooking(); return; }
        try
        {
            using var editor = new RecordEditorForm(_currentModule, null);
            if (editor.ShowDialog(this) == DialogResult.OK) LoadCurrentTable();
        }
        catch (Exception ex) { ShowError("Не удалось открыть форму добавления.", ex); }
    }

    private void EditRecord()
    {
        if (_grid.CurrentRow?.DataBoundItem is not DataRowView row) return;
        try
        {
            using var editor = new RecordEditorForm(_currentModule, row.Row);
            if (editor.ShowDialog(this) == DialogResult.OK) LoadCurrentTable();
        }
        catch (Exception ex) { ShowError("Не удалось открыть форму редактирования.", ex); }
    }

    private void DeleteRecord()
    {
        if (_grid.CurrentRow?.DataBoundItem is not DataRowView row) return;
        try
        {
            var keys = GetPrimaryKeys(_currentModule);
            if (keys.Count == 0) throw new InvalidOperationException("Для таблицы не найден первичный ключ.");
            if (MessageBox.Show("Удалить выбранную запись? Если на неё ссылаются другие записи, SQL Server запретит удаление.", "Подтверждение", MessageBoxButtons.YesNo, MessageBoxIcon.Warning) != DialogResult.Yes) return;
            using var connection = new SqlConnection(ConnectionString);
            connection.Open();
            using var command = new SqlCommand($"DELETE FROM dbo.{Q(_currentModule)} WHERE " + string.Join(" AND ", keys.Select((k, i) => $"{Q(k)}=@k{i}")), connection);
            for (int i = 0; i < keys.Count; i++) command.Parameters.AddWithValue("@k" + i, row.Row[keys[i]]);
            command.ExecuteNonQuery();
            LoadCurrentTable();
        }
        catch (Exception ex) { ShowError("Не удалось удалить запись.", ex); }
    }

    private void CreateBooking()
    {
        try
        {
            using var form = new BookingForm();
            if (form.ShowDialog(this) == DialogResult.OK) SelectModule("Bookings");
        }
        catch (Exception ex) { ShowError("Не удалось открыть оформление бронирования.", ex); }
    }

    private void ExportCsv()
    {
        if (_currentTable == null) return;
        using var dialog = new SaveFileDialog { Filter = "CSV (*.csv)|*.csv", FileName = _currentModule + ".csv" };
        if (dialog.ShowDialog() != DialogResult.OK) return;
        try
        {
            using var writer = new StreamWriter(dialog.FileName, false, new System.Text.UTF8Encoding(true));
            writer.WriteLine(string.Join(";", _currentTable.Columns.Cast<DataColumn>().Select(c => Csv(c.ColumnName))));
            foreach (DataRow row in _currentTable.Rows)
                writer.WriteLine(string.Join(";", _currentTable.Columns.Cast<DataColumn>().Select(c => Csv(row[c] == DBNull.Value ? "" : Convert.ToString(row[c]) ?? ""))));
            MessageBox.Show("Файл успешно сохранён.", "Экспорт", MessageBoxButtons.OK, MessageBoxIcon.Information);
        }
        catch (Exception ex) { ShowError("Ошибка экспорта.", ex); }
    }

    private static string Csv(string value) => "\"" + value.Replace("\"", "\"\"") + "\"";
    internal static string Q(string value) => "[" + value.Replace("]", "]]" ) + "]";

    internal static List<string> GetPrimaryKeys(string table)
    {
        using var connection = new SqlConnection(ConnectionString);
        connection.Open();
        using var command = new SqlCommand(@"SELECT c.name FROM sys.indexes i JOIN sys.index_columns ic ON i.object_id=ic.object_id AND i.index_id=ic.index_id JOIN sys.columns c ON c.object_id=ic.object_id AND c.column_id=ic.column_id WHERE i.is_primary_key=1 AND i.object_id=OBJECT_ID(@table) ORDER BY ic.key_ordinal", connection);
        command.Parameters.AddWithValue("@table", "dbo." + table);
        var result = new List<string>();
        using var reader = command.ExecuteReader();
        while (reader.Read()) result.Add(reader.GetString(0));
        return result;
    }

    internal static void ShowError(string prefix, Exception ex) => MessageBox.Show(prefix + "\n\n" + ex.Message, "TourismAgency", MessageBoxButtons.OK, MessageBoxIcon.Error);
}

internal sealed class ColumnInfo
{
    public string Name { get; init; } = "";
    public string Type { get; init; } = "";
    public bool Nullable { get; init; }
    public bool Identity { get; init; }
    public bool HasDefault { get; init; }
    public bool PrimaryKey { get; set; }
    public string? ForeignTable { get; init; }
    public string? ForeignColumn { get; init; }
    public string? ForeignLabel { get; set; }
}

internal sealed class RecordEditorForm : Form
{
    private readonly string _table;
    private readonly DataRow? _row;
    private readonly List<ColumnInfo> _columns = new();
    private readonly Dictionary<string, Control> _editors = new();
    private readonly HashSet<string> _keys;
    private readonly TableLayoutPanel _layout = new();

    public RecordEditorForm(string table, DataRow? row)
    {
        _table = table;
        _row = row;
        _keys = Form1.GetPrimaryKeys(table).ToHashSet(StringComparer.OrdinalIgnoreCase);
        Text = (row == null ? "Добавление записи — " : "Редактирование записи — ") + table;
        StartPosition = FormStartPosition.CenterParent;
        Size = new Size(720, 760);
        MinimumSize = new Size(620, 500);
        BackColor = Color.FromArgb(247, 249, 252);
        LoadMetadata();
        BuildEditor();
    }

    private void LoadMetadata()
    {
        using var connection = new SqlConnection(Form1.ConnectionString);
        connection.Open();
        using var command = new SqlCommand(@"
SELECT c.name, t.name AS type_name, c.is_nullable, c.is_identity,
       CASE WHEN dc.object_id IS NULL THEN 0 ELSE 1 END AS has_default,
       rt.name AS ref_table, rc.name AS ref_column
FROM sys.columns c
JOIN sys.types t ON c.user_type_id=t.user_type_id
LEFT JOIN sys.default_constraints dc ON dc.parent_object_id=c.object_id AND dc.parent_column_id=c.column_id
LEFT JOIN sys.foreign_key_columns fkc ON fkc.parent_object_id=c.object_id AND fkc.parent_column_id=c.column_id
LEFT JOIN sys.tables rt ON rt.object_id=fkc.referenced_object_id
LEFT JOIN sys.columns rc ON rc.object_id=fkc.referenced_object_id AND rc.column_id=fkc.referenced_column_id
WHERE c.object_id=OBJECT_ID(@table) AND c.is_computed=0
ORDER BY c.column_id", connection);
        command.Parameters.AddWithValue("@table", "dbo." + _table);
        using var reader = command.ExecuteReader();
        while (reader.Read())
        {
            var c = new ColumnInfo { Name = reader.GetString(0), Type = reader.GetString(1), Nullable = reader.GetBoolean(2), Identity = reader.GetBoolean(3), HasDefault = reader.GetInt32(4) == 1, ForeignTable = reader.IsDBNull(5) ? null : reader.GetString(5), ForeignColumn = reader.IsDBNull(6) ? null : reader.GetString(6), PrimaryKey = _keys.Contains(reader.GetString(0)) };
            _columns.Add(c);
        }
        reader.Close();
        foreach (var c in _columns.Where(x => x.ForeignTable != null))
        {
            var preferred = c.ForeignTable switch
            {
                "Clients" => "FullName", "Employees" => "FullName", "TourOperators" => "OperatorName",
                "Destinations" => "City", "Hotels" => "HotelName", "Tours" => "TourName",
                "Tourists" => "FullName", "AdditionalServices" => "ServiceName", "TourDepartures" => "StartDate",
                _ => null
            };
            if (preferred != null)
            {
                using var preferredCommand = new SqlCommand("SELECT CASE WHEN COL_LENGTH(@fullName,@column) IS NULL THEN NULL ELSE @column END", connection);
                preferredCommand.Parameters.AddWithValue("@fullName", "dbo." + c.ForeignTable);
                preferredCommand.Parameters.AddWithValue("@column", preferred);
                c.ForeignLabel = preferredCommand.ExecuteScalar() as string;
            }
            if (c.ForeignLabel == null)
            {
                using var labelCommand = new SqlCommand(@"SELECT TOP(1) name FROM sys.columns WHERE object_id=OBJECT_ID(@table) AND system_type_id IN (167,175,231,239) ORDER BY column_id", connection);
                labelCommand.Parameters.AddWithValue("@table", "dbo." + c.ForeignTable);
                c.ForeignLabel = labelCommand.ExecuteScalar() as string ?? c.ForeignColumn;
            }
        }
    }

    private void BuildEditor()
    {
        var root = new TableLayoutPanel { Dock = DockStyle.Fill, Padding = new Padding(18), RowCount = 2, ColumnCount = 1 };
        root.RowStyles.Add(new RowStyle(SizeType.Percent, 100)); root.RowStyles.Add(new RowStyle(SizeType.Absolute, 52));
        Controls.Add(root);
        var scroll = new Panel { Dock = DockStyle.Fill, AutoScroll = true, BackColor = Color.White, Padding = new Padding(10) };
        root.Controls.Add(scroll, 0, 0);
        _layout.Dock = DockStyle.Top; _layout.AutoSize = true; _layout.ColumnCount = 2; _layout.ColumnStyles.Add(new ColumnStyle(SizeType.Absolute, 220)); _layout.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100));
        scroll.Controls.Add(_layout);
        foreach (var c in _columns)
        {
            if (c.Identity && _row == null) continue;
            var label = new Label { Text = c.Name + (c.Nullable ? "" : " *"), AutoSize = false, Height = 34, TextAlign = ContentAlignment.MiddleLeft, Font = new Font("Segoe UI", 9), ForeColor = Color.FromArgb(45, 58, 75) };
            _layout.RowStyles.Add(new RowStyle(SizeType.Absolute, 42));
            _layout.Controls.Add(label, 0, _layout.RowCount++);
            Control editor = CreateControl(c);
            editor.Dock = DockStyle.Fill; editor.Margin = new Padding(3, 5, 8, 5);
            if (_row != null && _row.Table.Columns.Contains(c.Name)) SetValue(editor, c, _row[c.Name]);
            if (c.Identity || (c.PrimaryKey && _row != null)) editor.Enabled = false;
            _editors[c.Name] = editor;
            _layout.Controls.Add(editor, 1, _layout.RowCount - 1);
        }
        var buttons = new FlowLayoutPanel { Dock = DockStyle.Fill, FlowDirection = FlowDirection.RightToLeft };
        root.Controls.Add(buttons, 0, 1);
        var save = new Button { Text = "Сохранить", Width = 120, Height = 36, BackColor = Color.FromArgb(28, 125, 92), ForeColor = Color.White, FlatStyle = FlatStyle.Flat, Font = new Font("Segoe UI", 9, FontStyle.Bold) };
        save.Click += (_, _) => SaveRecord();
        var cancel = new Button { Text = "Отмена", Width = 100, Height = 36, DialogResult = DialogResult.Cancel };
        buttons.Controls.Add(save); buttons.Controls.Add(cancel); AcceptButton = save; CancelButton = cancel;
    }

    private Control CreateControl(ColumnInfo c)
    {
        if (c.Type == "bit") return new CheckBox { Text = "Да", AutoSize = true, Font = new Font("Segoe UI", 9) };
        if (c.ForeignTable != null)
        {
            var combo = new ComboBox { DropDownStyle = ComboBoxStyle.DropDownList, Font = new Font("Segoe UI", 9) };
            LoadLookup(combo, c);
            return combo;
        }
        return new TextBox { Font = new Font("Segoe UI", 9), PlaceholderText = c.Type is "date" or "datetime" or "datetime2" ? "ГГГГ-ММ-ДД" : "Введите значение" };
    }

    private static void LoadLookup(ComboBox combo, ColumnInfo c)
    {
        using var connection = new SqlConnection(Form1.ConnectionString);
        connection.Open();
        var sql = $"SELECT {Form1.Q(c.ForeignColumn!)} AS Id, CAST({Form1.Q(c.ForeignLabel ?? c.ForeignColumn!)} AS nvarchar(300)) AS DisplayText FROM dbo.{Form1.Q(c.ForeignTable!)} ORDER BY 2";
        using var adapter = new SqlDataAdapter(sql, connection);
        var table = new DataTable(); adapter.Fill(table);
        if (c.Nullable) { var empty = table.NewRow(); empty["Id"] = DBNull.Value; empty["DisplayText"] = "— не выбрано —"; table.Rows.InsertAt(empty, 0); }
        combo.DataSource = table; combo.DisplayMember = "DisplayText"; combo.ValueMember = "Id";
    }

    private static void SetValue(Control control, ColumnInfo c, object value)
    {
        if (control is CheckBox cb) cb.Checked = value != DBNull.Value && Convert.ToBoolean(value);
        else if (control is ComboBox combo)
        {
            try { combo.SelectedValue = value == DBNull.Value ? DBNull.Value : value; } catch { combo.SelectedIndex = c.Nullable ? 0 : -1; }
        }
        else if (control is TextBox tb) tb.Text = value == DBNull.Value ? "" : Convert.ToString(value, System.Globalization.CultureInfo.InvariantCulture) ?? "";
    }

    private void SaveRecord()
    {
        try
        {
            var values = new List<(ColumnInfo Column, object Value)>();
            foreach (var c in _columns)
            {
                if (!_editors.TryGetValue(c.Name, out var control)) continue;
                if (control is CheckBox cb) { values.Add((c, cb.Checked)); continue; }
                if (control is ComboBox combo)
                {
                    var v = combo.SelectedValue;
                    if (v == null || v == DBNull.Value)
                    {
                        if (!c.Nullable && !c.HasDefault) throw new InvalidOperationException($"Заполните поле «{c.Name}».");
                        if (!c.Nullable && c.HasDefault) continue;
                        values.Add((c, DBNull.Value));
                    }
                    else values.Add((c, Convert.ChangeType(v, c.Type is "bigint" ? typeof(long) : typeof(int), System.Globalization.CultureInfo.InvariantCulture)!));
                    continue;
                }
                var text = ((TextBox)control).Text.Trim();
                if (text.Length == 0)
                {
                    if (c.Nullable) values.Add((c, DBNull.Value));
                    else if (!c.HasDefault) throw new InvalidOperationException($"Заполните обязательное поле «{c.Name}».");
                    continue;
                }
                values.Add((c, ParseValue(c, text)));
            }
            using var connection = new SqlConnection(Form1.ConnectionString); connection.Open();
            if (_row == null)
            {
                var cols = values.Select(v => Form1.Q(v.Column.Name)).ToArray();
                var pars = values.Select((v, i) => "@p" + i).ToArray();
                using var command = new SqlCommand($"INSERT INTO dbo.{Form1.Q(_table)} ({string.Join(",", cols)}) VALUES ({string.Join(",", pars)})", connection);
                for (int i = 0; i < values.Count; i++) command.Parameters.AddWithValue(pars[i], values[i].Value);
                command.ExecuteNonQuery();
            }
            else
            {
                var keys = _columns.Where(c => c.PrimaryKey).ToList();
                if (keys.Count == 0) throw new InvalidOperationException("У таблицы не найден первичный ключ.");
                var updateValues = values.Where(v => !v.Column.PrimaryKey && !v.Column.Identity).ToList();
                using var command = new SqlCommand { Connection = connection };
                command.CommandText = $"UPDATE dbo.{Form1.Q(_table)} SET " + string.Join(",", updateValues.Select((v, i) => $"{Form1.Q(v.Column.Name)}=@p{i}")) + " WHERE " + string.Join(" AND ", keys.Select((k, i) => $"{Form1.Q(k.Name)}=@k{i}"));
                for (int i = 0; i < updateValues.Count; i++) command.Parameters.AddWithValue("@p" + i, updateValues[i].Value);
                for (int i = 0; i < keys.Count; i++) command.Parameters.AddWithValue("@k" + i, _row[keys[i].Name]);
                command.ExecuteNonQuery();
            }
            DialogResult = DialogResult.OK; Close();
        }
        catch (Exception ex) { Form1.ShowError("Не удалось сохранить запись. Проверьте обязательные поля, связи и ограничения базы.", ex); }
    }

    private static object ParseValue(ColumnInfo c, string text)
    {
        var culture = System.Globalization.CultureInfo.CurrentCulture;
        return c.Type switch
        {
            "int" => int.Parse(text, culture), "bigint" => long.Parse(text, culture), "smallint" => short.Parse(text, culture), "tinyint" => byte.Parse(text, culture),
            "decimal" or "numeric" or "money" or "smallmoney" => decimal.Parse(text, System.Globalization.NumberStyles.Number, culture),
            "float" => double.Parse(text, culture), "real" => float.Parse(text, culture),
            "date" => DateTime.Parse(text, culture).Date, "datetime" or "datetime2" or "smalldatetime" => DateTime.Parse(text, culture),
            "uniqueidentifier" => Guid.Parse(text),
            _ => text
        };
    }
}

internal sealed class BookingForm : Form
{
    private readonly ComboBox _client = new();
    private readonly ComboBox _departure = new();
    private readonly ComboBox _employee = new();
    private readonly NumericUpDown _count = new() { Minimum = 1, Maximum = 100, Value = 1 };
    private readonly NumericUpDown _discount = new() { Minimum = 0, Maximum = 50, DecimalPlaces = 2, Increment = 0.5M };
    private readonly TextBox _comments = new();

    public BookingForm()
    {
        Text = "Оформление нового бронирования"; StartPosition = FormStartPosition.CenterParent; Size = new Size(720, 520); MinimumSize = new Size(620, 450); BackColor = Color.FromArgb(247, 249, 252);
        Build(); LoadLists();
    }

    private void Build()
    {
        var root = new TableLayoutPanel { Dock = DockStyle.Fill, Padding = new Padding(24), ColumnCount = 2, RowCount = 7, BackColor = Color.White };
        root.ColumnStyles.Add(new ColumnStyle(SizeType.Absolute, 180)); root.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100));
        for (int i = 0; i < 6; i++) root.RowStyles.Add(new RowStyle(SizeType.Absolute, i == 5 ? 90 : 48)); root.RowStyles.Add(new RowStyle(SizeType.Percent, 100));
        Controls.Add(root);
        AddField(root, "Клиент", _client, 0); AddField(root, "Выезд / тур", _departure, 1); AddField(root, "Ответственный сотрудник", _employee, 2); AddField(root, "Количество туристов", _count, 3); AddField(root, "Скидка, %", _discount, 4); AddField(root, "Комментарий", _comments, 5);
        _comments.Multiline = true; _comments.ScrollBars = ScrollBars.Vertical;
        var panel = new FlowLayoutPanel { Dock = DockStyle.Fill, FlowDirection = FlowDirection.RightToLeft };
        root.Controls.Add(panel, 0, 6); root.SetColumnSpan(panel, 2);
        var save = new Button { Text = "Оформить бронирование", Width = 190, Height = 38, BackColor = Color.FromArgb(28, 125, 92), ForeColor = Color.White, FlatStyle = FlatStyle.Flat };
        save.Click += (_, _) => SaveBooking(); panel.Controls.Add(save);
        var cancel = new Button { Text = "Отмена", Width = 100, Height = 38, DialogResult = DialogResult.Cancel }; panel.Controls.Add(cancel);
        AcceptButton = save; CancelButton = cancel;
    }

    private static void AddField(TableLayoutPanel root, string caption, Control control, int row)
    {
        root.Controls.Add(new Label { Text = caption, Dock = DockStyle.Fill, TextAlign = ContentAlignment.MiddleLeft, Font = new Font("Segoe UI", 9, FontStyle.Bold) }, 0, row);
        control.Dock = DockStyle.Fill; control.Margin = new Padding(3, 7, 3, 7); root.Controls.Add(control, 1, row);
    }

    private void LoadLists()
    {
        using var connection = new SqlConnection(Form1.ConnectionString); connection.Open();
        FillCombo(connection, _client, "SELECT ClientID AS Id, FullName + N' (' + Phone + N')' AS Caption FROM dbo.Clients WHERE IsActive=1 ORDER BY FullName");
        FillCombo(connection, _employee, "SELECT EmployeeID AS Id, FullName + N' — ' + PositionName AS Caption FROM dbo.Employees WHERE IsActive=1 ORDER BY FullName");
        FillCombo(connection, _departure, @"SELECT d.DepartureID AS Id, t.TourName + N' | ' + d.DepartureCity + N' | ' + CONVERT(nvarchar(10),d.StartDate,104) + N' | мест: ' + CONVERT(nvarchar(10), d.Capacity-ISNULL(b.Booked,0)) + N' | ' + CONVERT(nvarchar(30),d.PricePerPerson) AS Caption FROM dbo.TourDepartures d JOIN dbo.Tours t ON t.TourID=d.TourID OUTER APPLY (SELECT SUM(TouristCount) Booked FROM dbo.Bookings WHERE DepartureID=d.DepartureID AND Status IN (N'Новая',N'Подтверждена')) b WHERE d.Status=N'Открыт' AND d.EndDate>=CONVERT(date,GETDATE()) AND d.Capacity>ISNULL(b.Booked,0) ORDER BY d.StartDate");
    }

    private static void FillCombo(SqlConnection connection, ComboBox combo, string sql)
    {
        using var adapter = new SqlDataAdapter(sql, connection); var table = new DataTable(); adapter.Fill(table);
        combo.DropDownStyle = ComboBoxStyle.DropDownList; combo.DataSource = table; combo.DisplayMember = "Caption"; combo.ValueMember = "Id";
    }

    private void SaveBooking()
    {
        if (_client.SelectedValue == null || _departure.SelectedValue == null || _employee.SelectedValue == null)
        { MessageBox.Show("Для оформления бронирования нужны активный клиент, доступный выезд и сотрудник."); return; }
        try
        {
            using var connection = new SqlConnection(Form1.ConnectionString); connection.Open();
            using var command = new SqlCommand("dbo.usp_ОформитьБронированиеТура", connection) { CommandType = CommandType.StoredProcedure };
            command.Parameters.Add("@ClientID", SqlDbType.Int).Value = Convert.ToInt32(_client.SelectedValue);
            command.Parameters.Add("@DepartureID", SqlDbType.Int).Value = Convert.ToInt32(_departure.SelectedValue);
            command.Parameters.Add("@EmployeeID", SqlDbType.Int).Value = Convert.ToInt32(_employee.SelectedValue);
            command.Parameters.Add("@TouristCount", SqlDbType.Int).Value = (int)_count.Value;
            var discountParameter = command.Parameters.Add("@Discount", SqlDbType.Decimal);
            discountParameter.Precision = 5; discountParameter.Scale = 2; discountParameter.Value = _discount.Value;
            command.Parameters.Add("@Comments", SqlDbType.NVarChar, 500).Value = string.IsNullOrWhiteSpace(_comments.Text) ? DBNull.Value : _comments.Text.Trim();
            using var reader = command.ExecuteReader();
            if (reader.Read())
            {
                var number = Convert.ToString(reader["BookingNumber"]);
                var total = Convert.ToDecimal(reader["TourCost"]);
                MessageBox.Show($"Бронирование успешно оформлено!\n\nНомер: {number}\nТуристов: {_count.Value}\nСтоимость: {total:N2}", "Готово", MessageBoxButtons.OK, MessageBoxIcon.Information);
                DialogResult = DialogResult.OK; Close();
            }
        }
        catch (Exception ex) { Form1.ShowError("Бронирование не создано. Возможно, нет свободных мест или хранимая процедура ещё не установлена.", ex); }
    }
}
