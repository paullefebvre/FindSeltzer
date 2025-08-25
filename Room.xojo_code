#tag Class
Protected Class Room
	#tag Method, Flags = &h0
		Sub Constructor()
		  MovableDirections = New Dictionary
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Function LookAt(noun As String) As Boolean
		  For Each s As Stuff In RoomStuff
		    If s.StuffName = noun Then
		      App.Score = App.Score + 1
		      If s.SeltzerIsHere Then
		        Print "You found Seltzer!"
		        Return True
		      Else
		        Print "There is nothing to see."
		        Return False
		      End If
		    End If
		  Next
		  
		  App.Sorry(noun)
		  
		  Return False
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function Move(direction As String) As Room
		  If MovableDirections.HasKey(direction) Then
		    Return MovableDirections.Value(direction)
		  Else
		    Return Nil
		  End If
		End Function
	#tag EndMethod


	#tag Property, Flags = &h0
		MovableDirections As Dictionary
	#tag EndProperty

	#tag Property, Flags = &h0
		RoomName As String
	#tag EndProperty

	#tag Property, Flags = &h0
		RoomStuff() As Stuff
	#tag EndProperty


	#tag ViewBehavior
		#tag ViewProperty
			Name="Name"
			Visible=true
			Group="ID"
			InitialValue=""
			Type="String"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="Index"
			Visible=true
			Group="ID"
			InitialValue="-2147483648"
			Type="Integer"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="Super"
			Visible=true
			Group="ID"
			InitialValue=""
			Type="String"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="Left"
			Visible=true
			Group="Position"
			InitialValue="0"
			Type="Integer"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="Top"
			Visible=true
			Group="Position"
			InitialValue="0"
			Type="Integer"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="RoomName"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="String"
			EditorType="MultiLineEditor"
		#tag EndViewProperty
	#tag EndViewBehavior
End Class
#tag EndClass
