using System;
using System.Windows.Forms;

namespace Estructuras_de_control
{
    public partial class Form1 : Form
    {
        public Form1()
        {
            InitializeComponent();
        }

        private void btnClasificarEdad_Click(object sender, EventArgs e)
        {
            if (!int.TryParse(txtEdad.Text, out int edad) || edad < 0 || edad > 120)
            {
                MessageBox.Show("Ingrese una edad válida entre 0 y 120 años.", "Validación", MessageBoxButtons.OK, MessageBoxIcon.Warning);
                return;
            }

            string categoria;
            if (edad < 12)
            {
                categoria = "Niño";
            }
            else if (edad < 18)
            {
                categoria = "Adolescente";
            }
            else if (edad < 60)
            {
                categoria = "Adulto";
            }
            else
            {
                categoria = "Adulto mayor";
            }

            string estadoLegal = (edad >= 18) ? "Mayor de edad" : "Menor de edad";
            lblResultadoEdad.Text = $"Categoría: {categoria} ({estadoLegal})";
        }

        private void btnWhile_Click(object sender, EventArgs e)
        {
            if (!int.TryParse(txtNumero.Text, out int n))
            {
                MessageBox.Show("Ingrese un número entero válido.", "Validación", MessageBoxButtons.OK, MessageBoxIcon.Warning);
                return;
            }

            lstTabla.Items.Clear();
            int i = 1;
            while (i <= 10)
            {
                lstTabla.Items.Add($"[while] {n} x {i} = {n * i}");
                i++;
            }
        }

        private void btnDoWhile_Click(object sender, EventArgs e)
        {
            if (!int.TryParse(txtNumero.Text, out int n))
            {
                MessageBox.Show("Ingrese un número entero válido.", "Validación", MessageBoxButtons.OK, MessageBoxIcon.Warning);
                return;
            }

            lstTabla.Items.Clear();
            int i = 1;
            do
            {
                lstTabla.Items.Add($"[do-while] {n} x {i} = {n * i}");
                i++;
            } while (i <= 10);
        }

        private void btnFor_Click(object sender, EventArgs e)
        {
            if (!int.TryParse(txtNumero.Text, out int n))
            {
                MessageBox.Show("Ingrese un número entero válido.", "Validación", MessageBoxButtons.OK, MessageBoxIcon.Warning);
                return;
            }

            lstTabla.Items.Clear();
            for (int i = 1; i <= 10; i++)
            {
                lstTabla.Items.Add($"[for] {n} x {i} = {n * i}");
            }
        }
    }
}
