using Npgsql;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace pgDataAccess
{
    public class DataBaseConnection
    {
        private string connectionString = "Host=localhost;Port=5432;Username=app;Password=123456789;Database=korobeinikov";
        public NpgsqlConnection GetConnection()
        {
            return new NpgsqlConnection(connectionString);
        }
    }
}