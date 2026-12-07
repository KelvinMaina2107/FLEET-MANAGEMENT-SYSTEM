<Global.Microsoft.VisualBasic.CompilerServices.DesignerGenerated()>
Partial Class frmSplash
    Inherits System.Windows.Forms.Form

    'Form overrides dispose to clean up the component list.
    <System.Diagnostics.DebuggerNonUserCode()>
    Protected Overrides Sub Dispose(disposing As Boolean)
        Try
            If disposing AndAlso components IsNot Nothing Then
                components.Dispose()
            End If
        Finally
            MyBase.Dispose(disposing)
        End Try
    End Sub

    'Required by the Windows Form Designer
    Private components As System.ComponentModel.IContainer

    'NOTE: The following procedure is required by the Windows Form Designer
    'It can be modified using the Windows Form Designer.
    'Do not modify it using the code editor.
    <System.Diagnostics.DebuggerStepThrough()>
    Private Sub InitializeComponent()
        components = New ComponentModel.Container()
        Dim resources As System.ComponentModel.ComponentResourceManager = New System.ComponentModel.ComponentResourceManager(GetType(frmSplash))
        lblStatusIcon = New Label()
        tmrNext = New Timer(components)
        pnlTitleBar = New Panel()
        picAppLogo = New PictureBox()
        lblAppName = New Label()
        btnClose = New Button()
        btnMinimize = New Button()
        pnlMain = New Panel()
        picSystemLogo = New PictureBox()
        lblSystemTitle = New Label()
        lblTagline = New Label()
        picVehicles = New PictureBox()
        progressLoading = New ProgressBar()
        lblPercentage = New Label()
        lblConnectionStatus = New Label()
        pnlFooter = New FlowLayoutPanel()
        lblCopyright = New Label()
        lblVersion = New Label()
        timerLoading = New Timer(components)
        pnlTitleBar.SuspendLayout()
        CType(picAppLogo, ComponentModel.ISupportInitialize).BeginInit()
        pnlMain.SuspendLayout()
        CType(picSystemLogo, ComponentModel.ISupportInitialize).BeginInit()
        CType(picVehicles, ComponentModel.ISupportInitialize).BeginInit()
        pnlFooter.SuspendLayout()
        SuspendLayout()
        ' 
        ' lblStatusIcon
        ' 
        lblStatusIcon.AutoSize = True
        lblStatusIcon.ForeColor = Color.White
        lblStatusIcon.Location = New Point(369, 302)
        lblStatusIcon.Name = "lblStatusIcon"
        lblStatusIcon.Size = New Size(63, 25)
        lblStatusIcon.TabIndex = 5
        lblStatusIcon.Text = "Label1"
        lblStatusIcon.TextAlign = ContentAlignment.MiddleCenter
        ' 
        ' tmrNext
        ' 
        tmrNext.Interval = 3000
        ' 
        ' pnlTitleBar
        ' 
        pnlTitleBar.BackColor = Color.FromArgb(CByte(7), CByte(91), CByte(42))
        pnlTitleBar.Controls.Add(btnMinimize)
        pnlTitleBar.Controls.Add(btnClose)
        pnlTitleBar.Controls.Add(lblAppName)
        pnlTitleBar.Controls.Add(picAppLogo)
        pnlTitleBar.Dock = DockStyle.Top
        pnlTitleBar.Location = New Point(0, 0)
        pnlTitleBar.Name = "pnlTitleBar"
        pnlTitleBar.Size = New Size(1100, 50)
        pnlTitleBar.TabIndex = 7
        ' 
        ' picAppLogo
        ' 
        picAppLogo.BackColor = Color.Transparent
        picAppLogo.Image = CType(resources.GetObject("picAppLogo.Image"), Image)
        picAppLogo.Location = New Point(0, 3)
        picAppLogo.Name = "picAppLogo"
        picAppLogo.Size = New Size(114, 47)
        picAppLogo.SizeMode = PictureBoxSizeMode.Zoom
        picAppLogo.TabIndex = 0
        picAppLogo.TabStop = False
        ' 
        ' lblAppName
        ' 
        lblAppName.AutoSize = True
        lblAppName.BackColor = Color.Transparent
        lblAppName.Font = New Font("Segoe UI", 12F, FontStyle.Bold, GraphicsUnit.Point, CByte(0))
        lblAppName.ForeColor = Color.White
        lblAppName.Location = New Point(98, 9)
        lblAppName.Name = "lblAppName"
        lblAppName.Size = New Size(313, 32)
        lblAppName.TabIndex = 1
        lblAppName.Text = "Fleet Management System"
        ' 
        ' btnClose
        ' 
        btnClose.Anchor = AnchorStyles.Top Or AnchorStyles.Right
        btnClose.FlatStyle = FlatStyle.Flat
        btnClose.Font = New Font("Segoe UI", 17F, FontStyle.Regular, GraphicsUnit.Point, CByte(0))
        btnClose.ForeColor = Color.White
        btnClose.Location = New Point(1055, 0)
        btnClose.Name = "btnClose"
        btnClose.Size = New Size(45, 57)
        btnClose.TabIndex = 2
        btnClose.Text = "×"
        btnClose.UseVisualStyleBackColor = True
        ' 
        ' btnMinimize
        ' 
        btnMinimize.FlatStyle = FlatStyle.Flat
        btnMinimize.ForeColor = Color.White
        btnMinimize.Location = New Point(1009, 4)
        btnMinimize.Name = "btnMinimize"
        btnMinimize.Size = New Size(40, 40)
        btnMinimize.TabIndex = 3
        btnMinimize.Text = "−"
        btnMinimize.UseVisualStyleBackColor = True
        ' 
        ' pnlMain
        ' 
        pnlMain.AutoSize = True
        pnlMain.BackColor = Color.Transparent
        pnlMain.Controls.Add(pnlFooter)
        pnlMain.Controls.Add(lblConnectionStatus)
        pnlMain.Controls.Add(lblPercentage)
        pnlMain.Controls.Add(progressLoading)
        pnlMain.Controls.Add(picVehicles)
        pnlMain.Controls.Add(lblTagline)
        pnlMain.Controls.Add(lblSystemTitle)
        pnlMain.Controls.Add(picSystemLogo)
        pnlMain.Dock = DockStyle.Fill
        pnlMain.ForeColor = Color.FromArgb(CByte(7), CByte(91), CByte(42))
        pnlMain.Location = New Point(0, 50)
        pnlMain.Name = "pnlMain"
        pnlMain.Size = New Size(1100, 600)
        pnlMain.TabIndex = 8
        ' 
        ' picSystemLogo
        ' 
        picSystemLogo.BackColor = Color.Transparent
        picSystemLogo.Image = CType(resources.GetObject("picSystemLogo.Image"), Image)
        picSystemLogo.Location = New Point(161, 20)
        picSystemLogo.Name = "picSystemLogo"
        picSystemLogo.Size = New Size(100, 65)
        picSystemLogo.SizeMode = PictureBoxSizeMode.Zoom
        picSystemLogo.TabIndex = 0
        picSystemLogo.TabStop = False
        ' 
        ' lblSystemTitle
        ' 
        lblSystemTitle.AutoSize = True
        lblSystemTitle.Font = New Font("Segoe UI", 25F, FontStyle.Bold, GraphicsUnit.Point, CByte(0))
        lblSystemTitle.Location = New Point(281, 20)
        lblSystemTitle.Name = "lblSystemTitle"
        lblSystemTitle.Size = New Size(747, 67)
        lblSystemTitle.TabIndex = 1
        lblSystemTitle.Text = "FLEET MANAGEMENT SYSTEM"
        ' 
        ' lblTagline
        ' 
        lblTagline.AutoSize = True
        lblTagline.Font = New Font("Segoe UI", 12F, FontStyle.Regular, GraphicsUnit.Point, CByte(0))
        lblTagline.ForeColor = Color.FromArgb(CByte(120), CByte(132), CByte(123))
        lblTagline.Location = New Point(369, 103)
        lblTagline.Name = "lblTagline"
        lblTagline.Size = New Size(357, 32)
        lblTagline.TabIndex = 2
        lblTagline.Text = "Manage  •  Monitor  •  Maintain"
        ' 
        ' picVehicles
        ' 
        picVehicles.BackColor = Color.FromArgb(CByte(248), CByte(250), CByte(248))
        picVehicles.Image = CType(resources.GetObject("picVehicles.Image"), Image)
        picVehicles.Location = New Point(0, 161)
        picVehicles.Name = "picVehicles"
        picVehicles.Size = New Size(1100, 210)
        picVehicles.SizeMode = PictureBoxSizeMode.StretchImage
        picVehicles.TabIndex = 3
        picVehicles.TabStop = False
        ' 
        ' progressLoading
        ' 
        progressLoading.Location = New Point(161, 392)
        progressLoading.Name = "progressLoading"
        progressLoading.Size = New Size(700, 18)
        progressLoading.Style = ProgressBarStyle.Continuous
        progressLoading.TabIndex = 4
        ' 
        ' lblPercentage
        ' 
        lblPercentage.AutoSize = True
        lblPercentage.Font = New Font("Segoe UI", 12F, FontStyle.Bold, GraphicsUnit.Point, CByte(0))
        lblPercentage.Location = New Point(881, 378)
        lblPercentage.Name = "lblPercentage"
        lblPercentage.Size = New Size(49, 32)
        lblPercentage.TabIndex = 5
        lblPercentage.Text = "0%"
        ' 
        ' lblConnectionStatus
        ' 
        lblConnectionStatus.AutoSize = True
        lblConnectionStatus.Font = New Font("Segoe UI", 12F, FontStyle.Regular, GraphicsUnit.Point, CByte(0))
        lblConnectionStatus.ForeColor = Color.FromArgb(CByte(120), CByte(132), CByte(123))
        lblConnectionStatus.Location = New Point(409, 478)
        lblConnectionStatus.Name = "lblConnectionStatus"
        lblConnectionStatus.Size = New Size(286, 32)
        lblConnectionStatus.TabIndex = 6
        lblConnectionStatus.Text = "Connecting to Database..."
        ' 
        ' pnlFooter
        ' 
        pnlFooter.BackColor = Color.FromArgb(CByte(7), CByte(91), CByte(42))
        pnlFooter.Controls.Add(lblCopyright)
        pnlFooter.Controls.Add(lblVersion)
        pnlFooter.Dock = DockStyle.Bottom
        pnlFooter.Location = New Point(0, 545)
        pnlFooter.Name = "pnlFooter"
        pnlFooter.Size = New Size(1100, 55)
        pnlFooter.TabIndex = 7
        ' 
        ' lblCopyright
        ' 
        lblCopyright.AutoSize = True
        lblCopyright.ForeColor = Color.White
        lblCopyright.Location = New Point(3, 0)
        lblCopyright.Name = "lblCopyright"
        lblCopyright.Size = New Size(287, 25)
        lblCopyright.TabIndex = 0
        lblCopyright.Text = "© 2026 Fleet Management System"
        ' 
        ' lblVersion
        ' 
        lblVersion.Anchor = AnchorStyles.Top Or AnchorStyles.Right
        lblVersion.AutoSize = True
        lblVersion.ForeColor = Color.White
        lblVersion.Location = New Point(296, 0)
        lblVersion.Name = "lblVersion"
        lblVersion.Size = New Size(113, 25)
        lblVersion.TabIndex = 1
        lblVersion.Text = "Version 1.0.0"
        ' 
        ' timerLoading
        ' 
        timerLoading.Interval = 40
        ' 
        ' frmSplash
        ' 
        AutoScaleDimensions = New SizeF(10F, 25F)
        AutoScaleMode = AutoScaleMode.Font
        BackColor = Color.FromArgb(CByte(244), CByte(244), CByte(245))
        ClientSize = New Size(1100, 650)
        Controls.Add(pnlMain)
        Controls.Add(pnlTitleBar)
        Controls.Add(lblStatusIcon)
        FormBorderStyle = FormBorderStyle.None
        MaximizeBox = False
        MaximumSize = New Size(1100, 650)
        MinimizeBox = False
        MinimumSize = New Size(1100, 650)
        Name = "frmSplash"
        ShowIcon = False
        StartPosition = FormStartPosition.CenterScreen
        Text = "Fleet Management System"
        pnlTitleBar.ResumeLayout(False)
        pnlTitleBar.PerformLayout()
        CType(picAppLogo, ComponentModel.ISupportInitialize).EndInit()
        pnlMain.ResumeLayout(False)
        pnlMain.PerformLayout()
        CType(picSystemLogo, ComponentModel.ISupportInitialize).EndInit()
        CType(picVehicles, ComponentModel.ISupportInitialize).EndInit()
        pnlFooter.ResumeLayout(False)
        pnlFooter.PerformLayout()
        ResumeLayout(False)
        PerformLayout()
    End Sub
    Friend WithEvents lblStatusIcon As Label
    Friend WithEvents tmrNext As Timer
    Friend WithEvents pnlTitleBar As Panel
    Friend WithEvents picAppLogo As PictureBox
    Friend WithEvents btnClose As Button
    Friend WithEvents lblAppName As Label
    Friend WithEvents btnMinimize As Button
    Friend WithEvents pnlMain As Panel
    Friend WithEvents picSystemLogo As PictureBox
    Friend WithEvents lblSystemTitle As Label
    Friend WithEvents picVehicles As PictureBox
    Friend WithEvents lblTagline As Label
    Friend WithEvents progressLoading As ProgressBar
    Friend WithEvents lblConnectionStatus As Label
    Friend WithEvents lblPercentage As Label
    Friend WithEvents pnlFooter As FlowLayoutPanel
    Friend WithEvents lblCopyright As Label
    Friend WithEvents lblVersion As Label
    Friend WithEvents timerLoading As Timer

End Class
