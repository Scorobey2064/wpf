using Npgsql;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace pgDataAccess
{
    public class OrderRepo
    {
        private DataBaseConnection db = new DataBaseConnection();
        public List<Order> GetAll()
        {
            var orders = new List<Order>();
            using (var conn = db.GetConnection())
            {
                conn.Open();
                string query = @"
                SELECT 
                    o.id,
                    o.status,
                    o.order_date,
                    o.delivery_date,
                    o.pickup_code,
                    o.client_id,
                    u.login AS client_login,
                    o.pickup_point_id,
                    p.address AS pickup_point
                FROM orders o
                JOIN users u ON o.client_id = u.id
                JOIN pickup_points p ON o.pickup_point_id = p.id";
                using (var cmd = new NpgsqlCommand(query, conn))
                using (var reader = cmd.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        orders.Add(new Order
                        {
                            Id = reader.GetInt32(reader.GetOrdinal("id")),
                            Status = reader["status"].ToString(),
                            ClientId = reader.GetInt32(reader.GetOrdinal("client_id")),
                            ClientLogin = reader["client_login"].ToString(),
                            PickupPointId = reader.GetInt32(reader.GetOrdinal("pickup_point_id")),
                            PickupPoint = reader["pickup_point"].ToString(),
                            OrderDate = reader.GetDateTime(reader.GetOrdinal("order_date")),
                            DeliveryDate = reader.GetDateTime(reader.GetOrdinal("delivery_date")),
                            PickupCode = reader["pickup_code"].ToString()
                        });
                    }
                }
            }
            return orders;
        }
    }
}
