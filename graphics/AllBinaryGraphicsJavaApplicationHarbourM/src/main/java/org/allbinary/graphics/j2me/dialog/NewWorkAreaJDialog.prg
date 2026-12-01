// Generated Code Do Not Modify
// package org.allbinary.graphics.j2me.dialog
#include "hbclass.ch"

CREATE CLASS NewWorkAreaJDialog INHERIT JDialog
   VAR f_parent
   VAR f_dimension
   VAR f_xSizeJTextField
   VAR f_ySizeJTextField
   VAR f_nameJTextField
   METHOD initFields_NewWorkAreaJDialog()
   METHOD jinit_NewWorkAreaJDialog_4(l_parent, l_modal, l_dimension, l_newName)
   METHOD disposeNewDialog_0()
   METHOD initComponents_0()
   METHOD closeDialog_1(l_evt)
ENDCLASS

CREATE CLASS NewWorkAreaJDialog_jstatics
   METHOD jclinit()
   METHOD main_1(l_args)
ENDCLASS

FUNCTION NewWorkAreaJDialog_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NewWorkAreaJDialog_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NewWorkAreaJDialog_jstatics
   RETURN Self

METHOD initFields_NewWorkAreaJDialog() CLASS NewWorkAreaJDialog
   NewWorkAreaJDialog_jcls()
   RETURN Self

    
METHOD jinit_NewWorkAreaJDialog_4(l_parent, l_modal, l_dimension, l_newName) CLASS NewWorkAreaJDialog
   LOCAL l_submitButton, jvcN77236, l_e
        ::JDialog:jinit_JDialog_2( l_parent, l_modal )
        ::initFields_NewWorkAreaJDialog()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::initComponents_0()
            Self:f_parent := l_parent
            Self:f_xSizeJTextField := JTextField():jinit_JTextField_1( e"12" )
            Self:f_ySizeJTextField := JTextField():jinit_JTextField_1( e"12" )
            Self:f_nameJTextField := JTextField():jinit_JTextField_1( l_newName )
            Self:f_dimension := l_dimension
            l_submitButton := JButton():jinit_JButton_1( e"Ok" )
            l_submitButton:addActionListener_1( NewWorkAreaJDialog_NewWorkAreaJD_13c073ca10():jinit_NewWorkAreaJDialog_NewWork_e4f3916a3d( Self ) )
            ::setSize_2( 150, 100 )
            ::getContentPane_0():setLayout_1( GridLayout():jinit_GridLayout_2( 5, 2 ) )
            ::getContentPane_0():add_1( JLabel():jinit_JLabel_1( e"Please enter" ) )
            ::getContentPane_0():add_1( JLabel():jinit_JLabel_1( e" the size." ) )
            ::getContentPane_0():add_1( JLabel():jinit_JLabel_1( e"Name:" ) )
            ::getContentPane_0():add_1( Self:f_nameJTextField )
            ::getContentPane_0():add_1( JLabel():jinit_JLabel_1( e"X: " ) )
            ::getContentPane_0():add_1( Self:f_xSizeJTextField )
            ::getContentPane_0():add_1( JLabel():jinit_JLabel_1( e"Y: " ) )
            ::getContentPane_0():add_1( Self:f_ySizeJTextField )
            ::getContentPane_0():add_1( l_submitButton )
            ::show_0()
        RECOVER USING jvcN77236
            IF ValType( jvcN77236 ) != "C"
                jvcN77236 := JR_Caught( jvcN77236 )
                IF JR_InstanceOf( jvcN77236, "Exception" )
                l_e := jvcN77236
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN77236 )
                ENDIF
            ENDIF
        END SEQUENCE
   RETURN Self

    
METHOD disposeNewDialog_0() CLASS NewWorkAreaJDialog
   LOCAL l_canvasWidth, l_canvasHeight, l_newName, l_workAreaJPanel, jvcN78127, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_canvasWidth := Self:f_xSizeJTextField:getText_0()
            l_canvasHeight := Self:f_ySizeJTextField:getText_0()
            l_newName := Self:f_nameJTextField:getText_0()
            IF ( l_newName == NIL )
                Break( JR_Throwable( GraphicsException():jinit_GraphicsException_3( e"No Name", Self, e"disposeNewDialog" ) ) )
            ENDIF
            l_workAreaJPanel := WorkAreaJPanel():jinit_WorkAreaJPanel_4( l_newName, Self:f_dimension, l_canvasWidth:intValue_0(), l_canvasHeight:intValue_0() )
            l_workAreaJPanel:setLayout_1( GridLayout():jinit_GridLayout_2( 1, 1 ) )
            Self:f_parent:add_1( l_workAreaJPanel )
            ::dispose_0()
        RECOVER USING jvcN78127
            IF ValType( jvcN78127 ) != "C"
                jvcN78127 := JR_Caught( jvcN78127 )
                IF JR_InstanceOf( jvcN78127, "Exception" )
                l_e := jvcN78127
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN78127 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD initComponents_0() CLASS NewWorkAreaJDialog
        ::addWindowListener_1( NewWorkAreaJDialog_NewWorkAreaJD_db61635646():jinit_NewWorkAreaJDialog_NewWork_f3e2c2a333( Self ) )
        ::pack_0()
    RETURN NIL

    
METHOD closeDialog_1(l_evt) CLASS NewWorkAreaJDialog
        ::setVisible_1( .F. )
        ::dispose_0()
    RETURN NIL

    
METHOD main_1(l_args) CLASS NewWorkAreaJDialog_jstatics
   LOCAL jvcN78799, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            NewWorkAreaJDialog():jinit_NewWorkAreaJDialog_4( MyFrame():jinit_MyFrame_0(), .T., Dimension():jinit_Dimension_2( 100, 100 ), e"testing" ):show_0()
        RECOVER USING jvcN78799
            IF ValType( jvcN78799 ) != "C"
                jvcN78799 := JR_Caught( jvcN78799 )
                IF JR_InstanceOf( jvcN78799, "Exception" )
                l_e := jvcN78799
                ELSE
                    Break( jvcN78799 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL


CREATE CLASS NewWorkAreaJDialog_NewWorkAreaJD_13c073ca10 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_NewWorkAreaJDialog_Ne_f4250c1ee4 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_NewWorkAreaJDialog_NewWork_e4f3916a3d METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS NewWorkAreaJDialog_NewWorkAreaJD_13c073ca10_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NewWorkAreaJDialog_NewWorkAreaJD_13c073ca10_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NewWorkAreaJDialog_NewWorkAreaJD_13c073ca10_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NewWorkAreaJDialog_NewWorkAreaJD_13c073ca10_jstatics
   RETURN Self

METHOD jm1() CLASS NewWorkAreaJDialog_NewWorkAreaJD_13c073ca10
   NewWorkAreaJDialog_NewWorkAreaJD_13c073ca10_jcls()
   RETURN Self

METHOD jifaces() CLASS NewWorkAreaJDialog_NewWorkAreaJD_13c073ca10
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS NewWorkAreaJDialog_NewWorkAreaJD_13c073ca10
   ::JObject:jinit_JObject_0()
   ::initFields_NewWorkAreaJDialog_Ne_f4250c1ee4()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS NewWorkAreaJDialog_NewWorkAreaJD_13c073ca10
   LOCAL jvcN79060, l_e
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                ::f_jouter:disposeNewDialog_0()
            RECOVER USING jvcN79060
                IF ValType( jvcN79060 ) != "C"
                    jvcN79060 := JR_Caught( jvcN79060 )
                    IF JR_InstanceOf( jvcN79060, "Exception" )
                    l_e := jvcN79060
                    ELSE
                        Break( jvcN79060 )
                    ENDIF
                ENDIF
            END SEQUENCE
        RETURN NIL


CREATE CLASS NewWorkAreaJDialog_NewWorkAreaJD_db61635646 INHERIT WindowAdapter
   VAR f_jouter
   MESSAGE initFields_NewWorkAreaJDialog_Ne_174006b21a METHOD jm1()
   MESSAGE jinit_NewWorkAreaJDialog_NewWork_f3e2c2a333 METHOD jm2(l_jouter)
   METHOD windowClosing_1(l_evt)
ENDCLASS

CREATE CLASS NewWorkAreaJDialog_NewWorkAreaJD_db61635646_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NewWorkAreaJDialog_NewWorkAreaJD_db61635646_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NewWorkAreaJDialog_NewWorkAreaJD_db61635646_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NewWorkAreaJDialog_NewWorkAreaJD_db61635646_jstatics
   RETURN Self

METHOD jm1() CLASS NewWorkAreaJDialog_NewWorkAreaJD_db61635646
   NewWorkAreaJDialog_NewWorkAreaJD_db61635646_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS NewWorkAreaJDialog_NewWorkAreaJD_db61635646
            ::WindowAdapter:jinit_WindowAdapter_0(  )
            ::initFields_NewWorkAreaJDialog_Ne_174006b21a()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD windowClosing_1(l_evt) CLASS NewWorkAreaJDialog_NewWorkAreaJD_db61635646
            ::f_jouter:closeDialog_1( l_evt )
        RETURN NIL



