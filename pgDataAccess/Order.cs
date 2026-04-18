using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace pgDataAccess
{
    public class Order
    {
        public int Id { get; set; }
        public int ClientId { get; set; }
        public string ClientLogin { get; set; }
        public int PickupPointId { get; set; }
        public string PickupPoint { get; set; }
        public string Status { get; set; }
        public DateTime OrderDate { get; set; }
        public DateTime DeliveryDate { get; set; }
        public string PickupCode { get; set; }
    }
}
