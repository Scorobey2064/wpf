using pgDataAccess;
using System.Text;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Data;
using System.Windows.Documents;
using System.Windows.Input;
using System.Windows.Media;
using System.Windows.Media.Imaging;
using System.Windows.Navigation;
using System.Windows.Shapes;
using static pgDataAccess.UserRepo;
namespace WpfApp
{
    public partial class MainWindow : Window
    {
        public MainWindow()
        {
            InitializeComponent();
        }
    
    private void Login_Click(object sender, RoutedEventArgs e)
        {
           
            var repo = new UserRepo();
            User user = repo.GetUser(LoginBox.Text, PasswordBox.Password);

            if (user!=null)
            {
                if (user.roleId == 1)
                {
                    var guestWindow = new GuestWindow(user);
                    guestWindow.Show();
                    this.Close();
                }
                else
                {
                    var ManagerWindOW = new ManagerWindowxaml(user);
                    ManagerWindOW.Show();
                    this.Close();
                }
            }
            else
            {
                MessageBox.Show("Неверный логин или пароль");
                LoginBox.Clear();
                PasswordBox.Clear();
            }
        }

        private void Guest_Click(object sender, RoutedEventArgs e)
        {
            var guestWindow = new GuestWindow();
            guestWindow.Show();
            this.Close();
        }
   
            
    }
}