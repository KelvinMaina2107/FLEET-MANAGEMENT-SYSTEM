Imports MySqlConnector
Imports System.Configuration

Module DatabaseConnection

    'Retrieve the connection string from App.config
    Public Function GetConnectionString() As String

        Dim settings As ConnectionStringSettings =
            ConfigurationManager.ConnectionStrings("FleetManagementDB")

        If settings Is Nothing Then
            Throw New Exception(
                "Database connection settings were not found.")
        End If

        Return settings.ConnectionString

    End Function


    'Create a database connection
    Public Function GetConnection() As MySqlConnection

        Return New MySqlConnection(GetConnectionString())

    End Function


    'Test the database connection
    Public Async Function TestConnectionAsync() As Task

        Using connection As MySqlConnection = GetConnection()

            Await connection.OpenAsync()

        End Using

    End Function

End Module
