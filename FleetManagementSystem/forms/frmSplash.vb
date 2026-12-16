
Imports System.Threading.Tasks

Public Class frmSplash

    ' This event runs after the Splash Screen becomes visible.
    Private Async Sub frmSplash_Shown(
        sender As Object,
        e As EventArgs
    ) Handles Me.Shown

        ' Display the initial connection-checking message.
        lblStatus.Text = "Checking database connection..."
        lblStatusIcon.Text = ""
        lblStatus.ForeColor = Color.White

        progessLoading.Style = ProgressBarStyle.Marquee
        progessLoading.MarqueeAnimationSpeed = 30


        ' Give the user time to see the loading indicator.
        Await Task.Delay(500)

        Try

            ' Test the existing MySQL database connection.
            Await TestConnectionAsync()

            ' If no exception occurs, the connection succeeded.
            lblStatusIcon.Text = "✓"
            lblStatusIcon.ForeColor = Color.LightGreen

            lblStatus.Text = "Connected"
            lblStatus.ForeColor = Color.LightGreen

        Catch ex As Exception

            ' Show the lecturer's exact required warning.
            lblStatusIcon.Text = "!"
            lblStatusIcon.ForeColor = Color.OrangeRed

            lblStatus.Text =
                "Experiencing problems connecting to the database"

            lblStatus.ForeColor = Color.OrangeRed

        Finally

            ' Stop the loading animation.
            progessLoading.Style = ProgressBarStyle.Blocks
            progessLoading.Value = 100

            ' Start the timer regardless of the connection result.
            tmrNext.Start()

        End Try

    End Sub


    ' This event opens the Login Form after the delay.
    Private Sub tmrNext_Tick(
        sender As Object,
        e As EventArgs
    ) Handles tmrNext.Tick

        ' Prevent the timer from opening multiple login windows.
        tmrNext.Stop()

        ' Open the login screen.
        Dim login As New frmLogin()

        login.Show()

        ' Hide the Splash Screen instead of closing it.
        Me.Hide()

    End Sub

End Class
