using System;
using System.Globalization;
using System.Windows.Data;
using System.Windows.Media;

namespace WpfApp
{
    public class DiscountToColorConverter : IMultiValueConverter
    {
        public object Convert(object[] values, Type targetType, object parameter, CultureInfo culture)
        {
            int discount = (int)values[0];
            int stock = (int)values[1];

            if (stock == 0)
                return Brushes.LightBlue;

            if (discount > 15)
                return new SolidColorBrush(Color.FromRgb(46, 139, 87));

            return Brushes.White;
        }

        public object[] ConvertBack(object value, Type[] targetTypes, object parameter, CultureInfo culture)
            => throw new NotImplementedException();
    }
}