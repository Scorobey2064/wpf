using Npgsql;
using pgDataAccess;
using System;
using System.Collections.Generic;
using System.Windows;

namespace WpfApp
{
    public partial class OrderEditWindow : Window
    {
        private readonly DataBaseConnection db = new DataBaseConnection();
        private readonly bool _isEditMode;
        private readonly Order _order;

        public OrderEditWindow()
        {
            InitializeComponent();
            _isEditMode = false;

            LoadClients();
            LoadPickupPoints();

            OrderDatePicker.SelectedDate = DateTime.Now;
            DeliveryDatePicker.SelectedDate = DateTime.Now.AddDays(3);
        }

        public OrderEditWindow(Order order) : this()
        {
            _isEditMode = true;
            _order = order;

            this.Loaded += (_, __) => FillFields();
        }

        private void FillFields()
        {
            StatusBox.Text = _order.Status;

            OrderDatePicker.SelectedDate = _order.OrderDate;
            DeliveryDatePicker.SelectedDate = _order.DeliveryDate;

            ClientBox.SelectedItem = FindByLogin(ClientBox, _order.ClientLogin);
            PickupPointBox.SelectedItem = FindByAddress(PickupPointBox, _order.PickupPoint);
        }

        private void LoadClients()
        {
            using var conn = db.GetConnection();
            conn.Open();

            string query = "SELECT id, login FROM users";

            using var cmd = new NpgsqlCommand(query, conn);
            using var reader = cmd.ExecuteReader();

            var list = new List<KeyValuePair<int, string>>();

            while (reader.Read())
            {
                list.Add(new KeyValuePair<int, string>(
                    reader.GetInt32(0),
                    reader.GetString(1)
                ));
            }

            ClientBox.ItemsSource = list;
        }

        private void LoadPickupPoints()
        {
            using var conn = db.GetConnection();
            conn.Open();

            string query = "SELECT id, address FROM pickup_points";

            using var cmd = new NpgsqlCommand(query, conn);
            using var reader = cmd.ExecuteReader();

            var list = new List<KeyValuePair<int, string>>();

            while (reader.Read())
            {
                list.Add(new KeyValuePair<int, string>(
                    reader.GetInt32(0),
                    reader.GetString(1)
                ));
            }

            PickupPointBox.ItemsSource = list;
        }

        private void Save_Click(object sender, RoutedEventArgs e)
        {
            if (ClientBox.SelectedItem == null ||
                PickupPointBox.SelectedItem == null ||
                StatusBox.SelectedItem == null ||
                OrderDatePicker.SelectedDate == null ||
                DeliveryDatePicker.SelectedDate == null)
            {
                MessageBox.Show("Заполни все поля");
                return;
            }

            int clientId = ((KeyValuePair<int, string>)ClientBox.SelectedItem).Key;
            int pickupId = ((KeyValuePair<int, string>)PickupPointBox.SelectedItem).Key;
            string status = StatusBox.Text;

            using var conn = db.GetConnection();
            conn.Open();

            if (_isEditMode)
            {
                string query = @"
                    UPDATE orders SET
                        client_id = @client,
                        pickup_point_id = @pickup,
                        order_date = @orderDate,
                        delivery_date = @deliveryDate,
                        status = @status
                    WHERE id = @id";

                using var cmd = new NpgsqlCommand(query, conn);

                cmd.Parameters.AddWithValue("client", clientId);
                cmd.Parameters.AddWithValue("pickup", pickupId);
                cmd.Parameters.AddWithValue("orderDate", OrderDatePicker.SelectedDate.Value);
                cmd.Parameters.AddWithValue("deliveryDate", DeliveryDatePicker.SelectedDate.Value);
                cmd.Parameters.AddWithValue("status", status);
                cmd.Parameters.AddWithValue("id", _order.Id);

                cmd.ExecuteNonQuery();

                MessageBox.Show("Заказ обновлён");
            }
            else
            {
                string query = @"
                    INSERT INTO orders
                    (client_id, pickup_point_id, order_date, delivery_date, status)
                    VALUES
                    (@client, @pickup, @orderDate, @deliveryDate, @status)";

                using var cmd = new NpgsqlCommand(query, conn);

                cmd.Parameters.AddWithValue("client", clientId);
                cmd.Parameters.AddWithValue("pickup", pickupId);
                cmd.Parameters.AddWithValue("orderDate", OrderDatePicker.SelectedDate.Value);
                cmd.Parameters.AddWithValue("deliveryDate", DeliveryDatePicker.SelectedDate.Value);
                cmd.Parameters.AddWithValue("status", status);

                cmd.ExecuteNonQuery();

                MessageBox.Show("Заказ добавлен");
            }

            Close();
        }

        private KeyValuePair<int, string>? FindByLogin(System.Windows.Controls.ComboBox box, string login)
        {
            foreach (KeyValuePair<int, string> item in box.Items)
            {
                if (item.Value == login)
                    return item;
            }
            return null;
        }

        private KeyValuePair<int, string>? FindByAddress(System.Windows.Controls.ComboBox box, string address)
        {
            foreach (KeyValuePair<int, string> item in box.Items)
            {
                if (item.Value == address)
                    return item;
            }
            return null;
        }
    }
    }
