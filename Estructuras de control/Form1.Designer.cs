namespace Estructuras_de_control
{
    partial class Form1
    {
        private System.ComponentModel.IContainer components = null;

        protected override void Dispose(bool disposing)
        {
            if (disposing && (components != null))
            {
                components.Dispose();
            }
            base.Dispose(disposing);
        }

        #region Código generado por el Diseñador de Windows Forms

        private void InitializeComponent()
        {
            this.lblEdad = new System.Windows.Forms.Label();
            this.txtEdad = new System.Windows.Forms.TextBox();
            this.btnClasificarEdad = new System.Windows.Forms.Button();
            this.lblResultadoEdad = new System.Windows.Forms.Label();
            this.lblNumero = new System.Windows.Forms.Label();
            this.txtNumero = new System.Windows.Forms.TextBox();
            this.btnWhile = new System.Windows.Forms.Button();
            this.btnDoWhile = new System.Windows.Forms.Button();
            this.btnFor = new System.Windows.Forms.Button();
            this.lstTabla = new System.Windows.Forms.ListBox();
            this.SuspendLayout();

            this.lblEdad.AutoSize = true;
            this.lblEdad.Location = new System.Drawing.Point(24, 24);
            this.lblEdad.Name = "lblEdad";
            this.lblEdad.Text = "Edad:";

            this.txtEdad.Location = new System.Drawing.Point(90, 21);
            this.txtEdad.Name = "txtEdad";
            this.txtEdad.Size = new System.Drawing.Size(100, 20);

            this.btnClasificarEdad.Location = new System.Drawing.Point(210, 19);
            this.btnClasificarEdad.Name = "btnClasificarEdad";
            this.btnClasificarEdad.Size = new System.Drawing.Size(140, 25);
            this.btnClasificarEdad.Text = "Clasificar (if / ternario)";
            this.btnClasificarEdad.Click += new System.EventHandler(this.btnClasificarEdad_Click);

            this.lblResultadoEdad.AutoSize = true;
            this.lblResultadoEdad.Location = new System.Drawing.Point(24, 58);
            this.lblResultadoEdad.Name = "lblResultadoEdad";
            this.lblResultadoEdad.Text = "Categoría: -";

            this.lblNumero.AutoSize = true;
            this.lblNumero.Location = new System.Drawing.Point(24, 100);
            this.lblNumero.Name = "lblNumero";
            this.lblNumero.Text = "Tabla del:";

            this.txtNumero.Location = new System.Drawing.Point(90, 97);
            this.txtNumero.Name = "txtNumero";
            this.txtNumero.Size = new System.Drawing.Size(100, 20);

            this.btnWhile.Location = new System.Drawing.Point(24, 132);
            this.btnWhile.Name = "btnWhile";
            this.btnWhile.Size = new System.Drawing.Size(95, 25);
            this.btnWhile.Text = "Usar while";
            this.btnWhile.Click += new System.EventHandler(this.btnWhile_Click);

            this.btnDoWhile.Location = new System.Drawing.Point(130, 132);
            this.btnDoWhile.Name = "btnDoWhile";
            this.btnDoWhile.Size = new System.Drawing.Size(105, 25);
            this.btnDoWhile.Text = "Usar do-while";
            this.btnDoWhile.Click += new System.EventHandler(this.btnDoWhile_Click);

            this.btnFor.Location = new System.Drawing.Point(246, 132);
            this.btnFor.Name = "btnFor";
            this.btnFor.Size = new System.Drawing.Size(95, 25);
            this.btnFor.Text = "Usar for";
            this.btnFor.Click += new System.EventHandler(this.btnFor_Click);

            this.lstTabla.Location = new System.Drawing.Point(24, 170);
            this.lstTabla.Name = "lstTabla";
            this.lstTabla.Size = new System.Drawing.Size(326, 186);

            this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
            this.ClientSize = new System.Drawing.Size(380, 380);
            this.Controls.Add(this.lblEdad);
            this.Controls.Add(this.txtEdad);
            this.Controls.Add(this.btnClasificarEdad);
            this.Controls.Add(this.lblResultadoEdad);
            this.Controls.Add(this.lblNumero);
            this.Controls.Add(this.txtNumero);
            this.Controls.Add(this.btnWhile);
            this.Controls.Add(this.btnDoWhile);
            this.Controls.Add(this.btnFor);
            this.Controls.Add(this.lstTabla);
            this.Name = "Form1";
            this.Text = "Estructuras de Control";
            this.ResumeLayout(false);
            this.PerformLayout();
        }

        #endregion

        private System.Windows.Forms.Label lblEdad;
        private System.Windows.Forms.TextBox txtEdad;
        private System.Windows.Forms.Button btnClasificarEdad;
        private System.Windows.Forms.Label lblResultadoEdad;
        private System.Windows.Forms.Label lblNumero;
        private System.Windows.Forms.TextBox txtNumero;
        private System.Windows.Forms.Button btnWhile;
        private System.Windows.Forms.Button btnDoWhile;
        private System.Windows.Forms.Button btnFor;
        private System.Windows.Forms.ListBox lstTabla;
    }
}
