using Npgsql;
using pgDataAccess;
using System;
using System.Collections.Generic;
using System.Drawing;
using System.IO;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Data;
using System.Windows.Documents;
using System.Windows.Input;
using System.Windows.Media;
using System.Windows.Media.Imaging;
using System.Windows.Shapes;

namespace WpfApp
{
   
    public partial class ProductEditWindow : Window
    {
        private Product _product;
        private bool _isEditMode;
        private string _selectedImageName;
        private string _selectedImagePath;
        private DataBaseConnection db = new DataBaseConnection();
        public ProductEditWindow(Product product = null)
        {
            InitializeComponent();

            _product = product;
            _isEditMode = product != null;

            LoadCombos();

            this.Loaded += (_, __) =>
            {
                if (!_isEditMode) return;
                FillFields();
                Dispatcher.BeginInvoke(() =>
                {
                    SetSelectedCombo(CategoryBox, _product.CategoryId);
                    SetSelectedCombo(ManufacturerBox, _product.ManufacturerId);
                    SetSelectedCombo(SupplierBox, _product.SupplierId);
                });
            };
        }
        private void FillFields()
        {
            NameBox.Text = _product.Name;
            DescriptionBox.Text = _product.Description;
            PriceBox.Text = _product.Price.ToString();
            StockBox.Text = _product.StockQuantity.ToString();
            DiscountBox.Text = _product.DiscountPercent.ToString();
            UnitBox.Text = _product.Unit;
            ImageNameText.Text = _product.PhotoPath;
            Dispatcher.BeginInvoke(new Action(() =>
            {
                SetSelectedCombo(CategoryBox, _product.CategoryId);
                SetSelectedCombo(ManufacturerBox, _product.ManufacturerId);
                SetSelectedCombo(SupplierBox, _product.SupplierId);
            }));
        }
        private void FillParams(NpgsqlCommand cmd)
        {
            cmd.Parameters.AddWithValue("name", NameBox.Text);
            cmd.Parameters.AddWithValue("desc", DescriptionBox.Text);
            cmd.Parameters.AddWithValue("price", decimal.Parse(PriceBox.Text));
            cmd.Parameters.AddWithValue("stock", int.Parse(StockBox.Text));
            cmd.Parameters.AddWithValue("discount", int.Parse(DiscountBox.Text));
            cmd.Parameters.AddWithValue("unit", UnitBox.Text);

            cmd.Parameters.AddWithValue("cat", ((KeyValuePair<int, string>)CategoryBox.SelectedItem).Key);
            cmd.Parameters.AddWithValue("man", ((KeyValuePair<int, string>)ManufacturerBox.SelectedItem).Key);
            cmd.Parameters.AddWithValue("sup", ((KeyValuePair<int, string>)SupplierBox.SelectedItem).Key);

            object photoValue = DBNull.Value;
            if (!string.IsNullOrEmpty(_selectedImageName))
            {
                photoValue = _selectedImageName;
            }
            else if (_isEditMode && _product != null && !string.IsNullOrEmpty(_product.PhotoPath))
            {
                photoValue = _product.PhotoPath;
            }
            cmd.Parameters.AddWithValue("photo", photoValue);
        }
     
        private void LoadCombos()
        {
            using (var conn = db.GetConnection())
            {
                conn.Open();

                CategoryBox.ItemsSource = LoadDict(conn, "categories");
                ManufacturerBox.ItemsSource = LoadDict(conn, "manufacturers");
                SupplierBox.ItemsSource = LoadDict(conn, "suppliers");
            }
        }
        private void SetSelectedCombo(ComboBox combo, int id)
        {
            foreach (KeyValuePair<int, string> item in combo.Items)
            {
                if (item.Key == id)
                {
                    combo.SelectedItem = item;
                    break;
                }
            }
        }
        private List<KeyValuePair<int, string>> LoadDict(NpgsqlConnection conn, string table)
        {
            var list = new List<KeyValuePair<int, string>>();
            string query = $"SELECT id, name FROM {table}";
            using (var cmd = new NpgsqlCommand(query, conn))
            using (var reader = cmd.ExecuteReader())
            {
                while (reader.Read())
                {
                    list.Add(new KeyValuePair<int, string>(
                        reader.GetInt32(0),
                        reader.GetString(1)
                    ));
                }
            }
            return list;
        }
        private void Save_Click(object sender, RoutedEventArgs e)
        {
            var result = MessageBox.Show(
                _isEditMode ? "Сохранить изменения?" : "Вы действительно хотите добавить товар?",
                "Подтверждение",
                MessageBoxButton.YesNo,
                MessageBoxImage.Question);

            if (result != MessageBoxResult.Yes)
                return;

            if (!decimal.TryParse(PriceBox.Text, out decimal price) || price < 0)
            {
                MessageBox.Show("Некорректная цена");
                return;
            }

            if (!int.TryParse(StockBox.Text, out int stock) || stock < 0)
            {
                MessageBox.Show("Некорректное количество");
                return;
            }
            if (CategoryBox.SelectedItem == null ||
                ManufacturerBox.SelectedItem == null ||
                SupplierBox.SelectedItem == null)
            {
                MessageBox.Show("Не все поля заполнены");
                return;
            }
            using (var conn = db.GetConnection())
            {
                conn.Open();

                if (_isEditMode)
                {
                    string query = @"
                                    UPDATE products SET
                                    name=@name,
                                    description=@desc,
                                    price=@price,
                                    stock_quantity=@stock,
                                    discount_percent=@discount,
                                    unit=@unit,
                                    category_id=@cat,
                                    manufacturer_id=@man,
                                    supplier_id=@sup,
                                    photo_path=@photo
                                    WHERE article=@article";

                    using (var cmd = new NpgsqlCommand(query, conn))
                    {
                        FillParams(cmd);

                        cmd.Parameters.AddWithValue("article", _product.Article);

                        cmd.ExecuteNonQuery();
                    }

                    MessageBox.Show("Товар обновлён");
                }
                else
                {
                    string article = GenerateArticle();

                    string query = @"
                        INSERT INTO products
                        (article,name, description, price, stock_quantity, discount_percent, unit,
                         category_id, manufacturer_id, supplier_id, photo_path)
                        VALUES
                        (@article,@name, @desc, @price, @stock, @discount, @unit,
                         @cat, @man, @sup, @photo)";

                    using (var cmd = new NpgsqlCommand(query, conn))
                    {
                        FillParams(cmd);
                        cmd.Parameters.AddWithValue("article", article);

                        cmd.ExecuteNonQuery();
                    }

                    MessageBox.Show("Товар добавлен");
                }
            }

            if (!string.IsNullOrEmpty(_selectedImagePath))
            {
                SaveImageToFolder();
            }
            this.Close();
        }
        private string GenerateArticle()
        {
            var rnd = new Random();
            const string chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";

            return new string(Enumerable.Repeat(chars, 6)
                .Select(s => s[rnd.Next(s.Length)]).ToArray());
        }
        private void SelectImage_Click(object sender, RoutedEventArgs e)
        {
            var dialog = new Microsoft.Win32.OpenFileDialog
            {
                Filter = "Images (*.png;*.jpg)|*.png;*.jpg"
            };

            if (dialog.ShowDialog() == true)
            {
                var bitmap = new BitmapImage();

                bitmap.BeginInit();
                bitmap.UriSource = new Uri(dialog.FileName);
                bitmap.CacheOption = BitmapCacheOption.OnLoad;
                bitmap.EndInit();

                if (bitmap.PixelWidth != 300 || bitmap.PixelHeight != 200)
                {
                    MessageBox.Show(
                        $"Неверный размер: {bitmap.PixelWidth}x{bitmap.PixelHeight}\nТребуется: 300x200",
                        "Ошибка",
                        MessageBoxButton.OK,
                        MessageBoxImage.Warning);

                    return;
                }
                _selectedImagePath = dialog.FileName;
                _selectedImageName = System.IO.Path.GetFileName(dialog.FileName);

                ImageNameText.Text = _selectedImageName;
            }
        }
        private void SaveImageToFolder()
        {
            if (string.IsNullOrEmpty(_selectedImagePath))
                return;

            string targetDir = System.IO.Path.Combine(
                AppDomain.CurrentDomain.BaseDirectory,
                @"..\..\..\images");

            Directory.CreateDirectory(targetDir);

            string fileName = System.IO.Path.GetFileName(_selectedImagePath);
            string targetPath = System.IO.Path.Combine(targetDir, fileName);

            File.Copy(_selectedImagePath, targetPath, true);
        }
    }
}
