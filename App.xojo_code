#tag Class
Protected Class App
Inherits ConsoleApplication
	#tag Event
		Function Run(args() as String) As Integer
		  Setup
		  
		  Print "Find Seltzer!"
		  Print ""
		  
		  DisplayRoom
		  
		  Var command As String
		  
		  Do
		    Print ""
		    Print "What would you like to do?"
		    command = Input
		    
		    Select Case command
		    Case "quit", "die"
		      Quit
		    Case "look"
		      DisplayRoom
		      Continue
		    Case "?", "help"
		      ShowCommands
		      Continue
		    End Select
		    
		    Var commands() As String = command.Split(" ")
		    
		    If commands.LastIndex >= 1 Then
		      
		      Var verb As String = commands(0)
		      Var noun As String
		      For i As Integer = 1 To commands.LastIndex
		        noun = noun + commands(i) + " "
		      Next
		      noun = noun.Trim
		      
		      Select Case verb
		      Case "Quit"
		        Quit
		      Case "Go", "Move"
		        // Direction
		        Var direction As String = noun.Left(1)
		        
		        Move(direction)
		        
		      Case "Look", "Examine"
		        If CurrentRoom.LookAt(noun) Then
		          Print "Game Over!"
		          Print "Your Score is " + Score.ToString
		          Quit
		        End If
		      Case Else
		        Sorry(command)
		      End Select
		      
		    Else
		      If commands.LastIndex = 0 Then
		        Select Case command
		        Case "N", "E", "S", "W", "U", "D"
		          Move(command)
		        Else
		          Sorry(command)
		        End Select
		      Else
		        Sorry(command)
		      End If
		      
		    End If
		  Loop Until False
		  
		End Function
	#tag EndEvent


	#tag Method, Flags = &h0
		Sub DisplayRoom()
		  Print "You are at the " + CurrentRoom.RoomName + "."
		  Print ""
		  
		  If CurrentRoom.RoomStuff.LastIndex >= 0 Then
		    For Each s As Stuff In CurrentRoom.RoomStuff
		      Print "There is a " + s.StuffName + "."
		    Next
		    Print ""
		  End If
		  
		  Var move As String = "You can move "
		  For Each d As String In CurrentRoom.MovableDirections.Keys
		    move = move + d + " "
		  Next
		  Print move.Trim + "."
		  
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Sub Move(direction As String)
		  Var newRoom As Room = CurrentRoom.Move(direction)
		  If newRoom <> Nil Then
		    CurrentRoom = newRoom
		    DisplayRoom
		    Score = Score + 1
		  Else
		    Print "You cannot move in that direction."
		  End If
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub Setup()
		  Var rooms() As Room
		  
		  // Front Porch
		  Var door As New Stuff
		  door.StuffName = "Door"
		  
		  Var frontPorch As New Room
		  frontPorch.RoomName = "Front Porch"
		  frontPorch.RoomStuff.Add(door)
		  rooms.Add(frontPorch)
		  
		  // Start at front door
		  CurrentRoom = frontPorch
		  
		  // Downstairs hallway
		  Var hallway As New Room
		  hallway.RoomName = "Downstairs Hallway"
		  rooms.Add(hallway)
		  
		  // Kitchen
		  Var table As New Stuff
		  table.StuffName = "Kitchen Table"
		  
		  Var kitchen As New Room
		  kitchen.RoomName = "Kitchen"
		  kitchen.RoomStuff.Add(table)
		  rooms.Add(kitchen)
		  
		  // Playroom
		  Var condo As New Stuff
		  condo.StuffName = "Cat Condo"
		  
		  Var playRoom As New Room
		  playroom.RoomName = "Playroom"
		  playroom.RoomStuff.Add(condo)
		  rooms.Add(playRoom)
		  
		  // Living room
		  Var couch As New Stuff
		  couch.StuffName = "Couch"
		  
		  Var livingRoom As New Room
		  livingRoom.RoomName = "Living Room"
		  livingRoom.RoomStuff.Add(couch)
		  rooms.Add(livingRoom)
		  
		  // Upstairs hallway
		  Var upstairHallway As New Room
		  upstairHallway.RoomName = "Upstairs Hallway"
		  rooms.Add(upstairHallway)
		  
		  // Mom&Dad's Bedroom
		  Var gate As New Stuff
		  gate.StuffName = "Gate"
		  
		  Var MFBedroom As New Room
		  MFBedroom.RoomName = "Mother & Father Bedroom"
		  MFBedroom.RoomStuff.Add(gate)
		  rooms.Add(MFBedroom)
		  
		  // Office
		  Var desk As New Stuff
		  desk.StuffName = "Desk"
		  
		  Var office As New Room
		  office.RoomName = "Paul's Office"
		  office.RoomStuff.Add(desk)
		  rooms.Add(office)
		  
		  // Lucas's Bedroom
		  Var bed As New Stuff
		  bed.StuffName = "Bed"
		  
		  Var boyBedroom As New Room
		  boyBedroom.RoomName = "Lucas's Bedroom"
		  boyBedroom.RoomStuff.Add(bed)
		  rooms.Add(boyBedroom)
		  
		  // Laura's Bedroom
		  // (add saxophone)
		  Var sax As New Stuff
		  sax.StuffName = "Saxophone"
		  
		  Var girlBedroom As New Room
		  girlBedroom.RoomName = "Laura's Bedroom"
		  girlBedroom.RoomStuff.Add(sax)
		  rooms.Add(girlBedroom)
		  
		  // House Map
		  frontPorch.MovableDirections.Value("N") = hallway
		  hallway.MovableDirections.Value("N") = kitchen
		  hallway.MovableDirections.Value("S") = frontPorch
		  kitchen.MovableDirections.Value("S") = hallway
		  PlayRoom.MovableDirections.Value ("E") = kitchen
		  PlayRoom.MovableDirections.Value ("S") = livingRoom
		  LivingRoom.MovableDirections.Value ("E") = hallway
		  LivingRoom.MovableDirections.Value ("N") = playRoom
		  kitchen.MovableDirections.Value("W") = playRoom
		  hallway.MovableDirections.Value("W") = livingRoom
		  hallway.MovableDirections.Value("U") = upstairHallway
		  UpstairHallway.MovableDirections.Value("D") = hallway
		  UpstairHallway.MovableDirections.Value("E") = MFBedroom
		  MFBedroom.MovableDirections.Value("W") = upstairHallway
		  UpstairHallway.MovableDirections.Value("N") = office
		  Office.MovableDirections.Value("S") = upstairHallway
		  UpstairHallway.MovableDirections.Value("W") = boyBedroom
		  boyBedroom.MovableDirections.Value("E") = upstairHallway
		  girlBedroom.MovableDirections.Value("N") = upstairHallway
		  UpstairHallway.MovableDirections.Value("S") = girlBedroom
		  
		  // Loop through the rooms
		  // Randomly add Seltzer to an item in a room
		  Var stuffList() As Stuff
		  For Each r As Room In Rooms
		    For Each s As Stuff In r.RoomStuff
		      If s.StuffName = "Door" Or s.StuffName = "Gate" Then Continue
		      stuffList.Add(s)
		    Next
		  Next
		  
		  stuffList.Shuffle
		  stuffList(0).SeltzerIsHere = True
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub ShowCommands()
		  Print "Available commands:"
		  Print "  Go N/E/W/S/U/P : Move north, east, west, south, up down"
		  Print "  Look noun: Look an item in a room"
		  Print "  Examine noun: Look an item in a room"
		  Print "  Quit: Quit the game"
		  Print "  ? or Help: Show this text"
		  Print ""
		  
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub Sorry(command As String)
		  Print "Sorry, I don't understand '" + command + "'."
		End Sub
	#tag EndMethod


	#tag Property, Flags = &h0
		CurrentRoom As Room
	#tag EndProperty

	#tag Property, Flags = &h0
		Score As Integer
	#tag EndProperty


	#tag ViewBehavior
		#tag ViewProperty
			Name="Score"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="Integer"
			EditorType=""
		#tag EndViewProperty
	#tag EndViewBehavior
End Class
#tag EndClass
