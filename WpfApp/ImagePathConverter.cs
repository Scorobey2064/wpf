using System;
using System.Globalization;
using System.IO;
using System.Windows.Data;
using System.Windows.Media.Imaging;

namespace WpfApp
{
    public class ImagePathConverter : IValueConverter
    {
        public object Convert(object value, Type targetType, object parameter, CultureInfo culture)
        {
            string fileName = value as string;

            string basePath = Path.GetFullPath(
                Path.Combine(AppDomain.CurrentDomain.BaseDirectory, @"..\..\..\images")
            );

            string fullPath;

            if (string.IsNullOrEmpty(fileName))
                fullPath = Path.Combine(basePath, "picture.png");
            else
                fullPath = Path.Combine(basePath, fileName);

            if (!File.Exists(fullPath))
                fullPath = Path.Combine(basePath, "picture.png");

            return new BitmapImage(new Uri(fullPath, UriKind.Absolute));
        }

        public object ConvertBack(object value, Type targetType, object parameter, CultureInfo culture)
        {
            throw new NotImplementedException();
        }
    }
}