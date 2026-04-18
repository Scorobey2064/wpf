using Npgsql;
using System.Collections.Generic;
using pgDataAccess;

namespace pgDataAccess
{
    public class ProductRepo
    {
        private DataBaseConnection db = new DataBaseConnection();

        public List<Product> GetAll()
        {
            var products = new List<Product>();

            using (var conn = db.GetConnection())
            {
                conn.Open();

                string query = @"
                            SELECT 
                            p.article,
                            p.name,
                            p.unit,
                            p.price,
                            p.discount_percent,
                            p.stock_quantity,
                            p.description,
                            p.photo_path,
                            p.category_id,
                            p.manufacturer_id,
                            p.supplier_id,
                            c.name AS category_name,
                            m.name AS manufacturer_name,
                            s.name AS supplier_name
                            FROM products p 
                            JOIN categories c ON p.category_id = c.id 
                            JOIN manufacturers m ON p.manufacturer_id = m.id 
                            JOIN suppliers s ON p.supplier_id = s.id";

                using (var cmd = new NpgsqlCommand(query, conn))
                using (var reader = cmd.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        products.Add(new Product
                        {
                            Article = reader["article"].ToString(),
                            Name = reader["name"].ToString(),
                            Unit = reader["unit"].ToString(),
                            Price = reader.GetDecimal(reader.GetOrdinal("price")),
                            DiscountPercent = reader.GetInt32(reader.GetOrdinal("discount_percent")),
                            StockQuantity = reader.GetInt32(reader.GetOrdinal("stock_quantity")),
                            Description = reader["description"] == DBNull.Value ? "" : reader["description"].ToString(),
                            PhotoPath = reader["photo_path"] == DBNull.Value ? null : reader["photo_path"].ToString(),
                            CategoryName = reader["category_name"].ToString(),
                            ManufacturerName = reader["manufacturer_name"].ToString(),
                            SupplierName = reader["supplier_name"].ToString(),
                            CategoryId = reader.GetInt32(reader.GetOrdinal("category_id")),
                            ManufacturerId = reader.GetInt32(reader.GetOrdinal("manufacturer_id")),
                            SupplierId = reader.GetInt32(reader.GetOrdinal("supplier_id")),
                        });
                    }
                }
            }
            return products;
        }
    }
}