using pgDataAccess;
using System.Collections.Generic;
using System.Windows;
using static pgDataAccess.UserRepo;

namespace WpfApp
{
    public partial class OrdersWindow : Window
    {
        public string UserName { get; set; }
        public List<Order> Orders { get; set; }

        private User _user;

        public OrdersWindow(User user)
        {
            InitializeComponent();

            _user = user;
            UserName = _user?.fullName ?? "Guest";

            LoadOrders();

            DataContext = this;
        }

        private void LoadOrders()
        {
            var repo = new OrderRepo();
            Orders = repo.GetAll();
        }

        private void Reload()
        {
            LoadOrders();
            DataContext = null;
            DataContext = this;
        }

        private Order SelectedOrder =>
            OrdersListBox.SelectedItem as Order;

        private void Back_Click(object sender, RoutedEventArgs e)
        {
            var manager = new ManagerWindowxaml(_user);
            manager.Show();
            this.Close();
        }

        private void AddOrder_Click(object sender, RoutedEventArgs e)
        {
            if (_user.roleId != 3)
            {
                MessageBox.Show("Нет доступа");
                return;
            }

            var win = new OrderEditWindow();
            win.ShowDialog();

            Reload();
        }

        private void EditOrder_Click(object sender, RoutedEventArgs e)
        {
            if (_user.roleId != 3)
            {
                MessageBox.Show("Нет доступа");
                return;
            }

            if (SelectedOrder == null)
            {
                MessageBox.Show("Выбери заказ");
                return;
            }

            var win = new OrderEditWindow(SelectedOrder);
            win.ShowDialog();

            Reload();
        }

        private void DeleteOrder_Click(object sender, RoutedEventArgs e)
        {
            if (_user.roleId != 3)
            {
                MessageBox.Show("Нет доступа");
                return;
            }

            if (SelectedOrder == null)
            {
                MessageBox.Show("Выбери заказ");
                return;
            }

            var res = MessageBox.Show("Удалить заказ?",
                "Подтверждение",
                MessageBoxButton.YesNo);

            if (res != MessageBoxResult.Yes)
                return;

            using (var conn = new DataBaseConnection().GetConnection())
            {
                conn.Open();

                using var transaction = conn.BeginTransaction();

                try
                {
                    string deleteItemsQuery = "DELETE FROM order_items WHERE order_id = @id";

                    using (var cmdItems = new Npgsql.NpgsqlCommand(deleteItemsQuery, conn))
                    {
                        cmdItems.Parameters.AddWithValue("id", SelectedOrder.Id);
                        cmdItems.Transaction = transaction;
                        cmdItems.ExecuteNonQuery();
                    }
                    string deleteOrderQuery = "DELETE FROM orders WHERE id = @id";

                    using (var cmdOrder = new Npgsql.NpgsqlCommand(deleteOrderQuery, conn))
                    {
                        cmdOrder.Parameters.AddWithValue("id", SelectedOrder.Id);
                        cmdOrder.Transaction = transaction;
                        cmdOrder.ExecuteNonQuery();
                    }

                    transaction.Commit();
                }
                catch
                {
                    transaction.Rollback();
                    throw;
                }
            }

            Reload();
        }
    }
}