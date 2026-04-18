using Npgsql;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace pgDataAccess
{

    public class UserRepo
    {
        private DataBaseConnection db = new DataBaseConnection();
        public class User
        {
            public string fullName { get; set; }
            public int roleId { get; set; }
        }
        public User GetUser(string login, string password)
        {
            using (var conn = db.GetConnection())
            {
                conn.Open();

                string query = @"
            SELECT role_id, full_name
            FROM users
            WHERE login = @login AND password_hash = @password";

                using (var cmd = new NpgsqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("login", login);
                    cmd.Parameters.AddWithValue("password", password);

                    using (var reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            return new User
                            {
                                roleId =  reader.GetInt32(0),
                                fullName = reader.GetString(1)
                            };
                        }
                    }
                }
            }

            return null;
        }
    }
}
