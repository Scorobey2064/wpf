using Npgsql;
using pgDataAccess;
using System;
using System.Collections.Generic;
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
using static pgDataAccess.UserRepo;

namespace WpfApp
{
    /// <summary>
    /// Логика взаимодействия для ManagerWindowxaml.xaml
    /// </summary>
    public partial class ManagerWindowxaml : Window
    {
        public string UserName { get; set; }
        private DataBaseConnection db = new DataBaseConnection();
        private List<Product> _allProducts;
        private List<Product> _filteredProducts;
        private string _searchText = "";
        private string _selectedSupplier = "Все поставщики";
        private bool _sortAscending = true;
        private User _user;

        public ManagerWindowxaml(User user = null)
        {
            InitializeComponent();

            _user = user;

            if (_user == null)
                UserName = "Guest mode";
            else
                UserName = _user.fullName;

            LoadProducts();

            DataContext = this;
        }

        private void LoadProducts()
        {
            var repo = new ProductRepo();
            _allProducts = repo.GetAll();
            var suppliers = _allProducts
                .Select(p => p.SupplierName)
                .Distinct()
                .ToList();
            suppliers.Insert(0, "Все поставщики");
            SupplierComboBox.ItemsSource = suppliers;
            SupplierComboBox.SelectedIndex = 0;
            ApplyFilters();
        }

        private void Exit_Click(object sender, RoutedEventArgs e)
        {
            var login = new MainWindow();
            login.Show();
            this.Close();
        }

        private void SearchBox_TextChanged(object sender, TextChangedEventArgs e)
        {
            _searchText = SearchBox.Text;
            ApplyFilters();
        }
        private void ApplyFilters()
        {
            var query = _allProducts.AsQueryable();
            if (!string.IsNullOrWhiteSpace(_searchText))
            {
                string text = _searchText.ToLower();

                query = query.Where(p =>
                    ($"{p.Name} {p.Description} {p.CategoryName} {p.ManufacturerName} {p.SupplierName} {p.Article}"
                    .ToLower().Contains(text))
                );
            }
            if (_selectedSupplier != "Все поставщики")
            {
                query = query.Where(p => p.SupplierName == _selectedSupplier);
            }
            query = _sortAscending
                ? query.OrderBy(p => p.StockQuantity)
                : query.OrderByDescending(p => p.StockQuantity);

            _filteredProducts = query.ToList();
            ProductList.ItemsSource = _filteredProducts;
        }
        private void SupplierComboBox_SelectionChanged(object sender, SelectionChangedEventArgs e)
        {
            _selectedSupplier = SupplierComboBox.SelectedItem?.ToString();
            ApplyFilters();
        }
        private void SortButton_Click(object sender, RoutedEventArgs e)
        {
            _sortAscending = !_sortAscending;
            ApplyFilters();
        }
        private void OrdersButton_Click(object sender, RoutedEventArgs e)
        {
            var ordersWindow = new OrdersWindow(_user);
            ordersWindow.Show();
            this.Close();
        }
        private void AddProduct_Click(object sender, RoutedEventArgs e)
        {
            if (_user.roleId == 3)
            {
                var form = new ProductEditWindow();
            form.ShowDialog();
            LoadProducts();
            }
            else
            {
                MessageBox.Show("У вас нет прав");
            }
        }
        private void EditProduct_Click(object sender, RoutedEventArgs e)
        {
            if (_user.roleId == 3)
            {
                if (ProductList.SelectedItem is not Product selected)
                {
                    MessageBox.Show("Выберите товар");
                    return;
                }
                var form = new ProductEditWindow(selected);
                form.ShowDialog();
                LoadProducts();
            }
            else
            {
                MessageBox.Show("У вас нет прав");
            }
        }
        private void DeleteProduct_Click(object sender, RoutedEventArgs e)
        {
            if (_user.roleId == 3)
            {
                if (ProductList.SelectedItem is not Product selected)
            {
                MessageBox.Show("Выберите товар");
                return;
            }
            var result = MessageBox.Show(
                $"Удалить товар {selected.Name}?",
                "Подтверждение",
                MessageBoxButton.YesNo,
                MessageBoxImage.Warning);

            if (result != MessageBoxResult.Yes)
                return;
            using (var conn = db.GetConnection())
            {
                conn.Open();
                string checkQuery = @"
            SELECT COUNT(*) 
            FROM order_items 
            WHERE product_article = @article";

                using (var checkCmd = new NpgsqlCommand(checkQuery, conn))
                {
                    checkCmd.Parameters.AddWithValue("article", selected.Article);

                    int count = Convert.ToInt32(checkCmd.ExecuteScalar());

                    if (count > 0)
                    {
                        MessageBox.Show("Нельзя удалить товар  он используется в заказах");
                        return;
                    }
                }
                string deleteQuery = "DELETE FROM products WHERE article = @article";

                using (var cmd = new NpgsqlCommand(deleteQuery, conn))
                {
                    cmd.Parameters.AddWithValue("article", selected.Article);
                    cmd.ExecuteNonQuery();
                }
            }
            LoadProducts();
            ApplyFilters();
            MessageBox.Show("Товар удалён");
            }
            else
            {
                MessageBox.Show("У вас нет прав");
            }
        }
        private void Back_Click(object sender, RoutedEventArgs e)
        {
            var manager = new ManagerWindowxaml(_user);
            manager.Show();
            this.Close();
        }
    }
}
