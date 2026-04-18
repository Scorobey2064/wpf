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
    public partial class GuestWindow : Window
    {
        public string UserName { get; set; }
        public List<Product> Products { get; set; }
        private User _user;
        public GuestWindow(User user = null)
        {
            InitializeComponent();
            LoadProducts();
            DataContext = this;
            _user = user;
            if (_user == null)
            {
                UserName = "Guest mode";
            }
            else
            {
                UserName = _user.fullName;
            }
        }
        private void LoadProducts()
        {
            var repo = new ProductRepo();
            Products = repo.GetAll();
        }
        private void Exit_Click(object sender, RoutedEventArgs e)
        {
            var login = new MainWindow();
            login.Show();
            this.Close();
        }

    }
}
