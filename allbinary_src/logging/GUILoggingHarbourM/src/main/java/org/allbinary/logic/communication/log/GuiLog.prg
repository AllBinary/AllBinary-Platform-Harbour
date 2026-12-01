// Generated Code Do Not Modify
// package org.allbinary.logic.communication.log
#include "hbclass.ch"

CREATE CLASS GuiLog INHERIT JObject
   VAR f_logFormatUtil
   VAR f_commonStrings
   METHOD initFields_GuiLog()
   METHOD jinit_GuiLog_0()
   METHOD showDialog_1(l_msg)
   METHOD put_3_String_Any_String(l_specialMessage, l_anyType, l_functionName)
   METHOD put_4_String_Any_String_Exception(l_specialMessage, l_anyType, l_functionName, l_exception)
   METHOD put_3_String_String_String(l_specialMessage, l_className, l_functionName)
   METHOD put_4_String_String_String_Exception(l_specialMessage, l_className, l_functionName, l_exception)
   METHOD put_3(a1, a2, a3)
   METHOD put_4(a1, a2, a3, a4)
ENDCLASS

CREATE CLASS GuiLog_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GuiLog_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GuiLog_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GuiLog_jstatics
    ::f_instance := GuiLog():jinit_GuiLog_0()
   RETURN Self

METHOD initFields_GuiLog() CLASS GuiLog
   GuiLog_jcls()
    ::f_logFormatUtil := LogFormatUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS GuiLog_jstatics
        RETURN GuiLog_jcls():f_instance

    
METHOD jinit_GuiLog_0() CLASS GuiLog
   ::JObject:jinit_JObject_0()
   ::initFields_GuiLog()
   RETURN Self

    
METHOD showDialog_1(l_msg) CLASS GuiLog
   LOCAL l_error, l_size, l_x, l_y
        l_error := JDialog():jinit_JDialog_0()
        l_size := JR_I32( l_msg:length_0() * 9 )
        l_x := l_size
        IF ( l_x > 550 )
            l_x := 550
        ENDIF
        l_error:getContentPane_0():setLayout_1( GridLayout():jinit_GridLayout_2( 1, 1 ) )
        IF ( l_size > 255 )
            l_y := 550
            l_error:setSize_2( l_x, l_y )
            l_error:getContentPane_0():add_1( JScrollPane():jinit_JScrollPane_1( JTextArea():jinit_JTextArea_1( l_msg ) ) )
        ELSEIF ( l_size > 0 )
            l_y := 50
            l_error:setSize_2( l_x, l_y )
            l_error:getContentPane_0():add_1( JScrollPane():jinit_JScrollPane_1( JLabel():jinit_JLabel_1( l_msg ) ) )
        ENDIF
        l_error:show_0()
    RETURN NIL

    
METHOD put_3_String_Any_String(l_specialMessage, l_anyType, l_functionName) CLASS GuiLog
        RETURN ::put_4( l_specialMessage, l_anyType, l_functionName, NIL )

    
METHOD put_4_String_Any_String_Exception(l_specialMessage, l_anyType, l_functionName, l_exception) CLASS GuiLog
   LOCAL l_data, jvrv, jvx := "", jvcN68890, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_data := Self:f_logFormatUtil:get_4( l_specialMessage, JR_GetClass( l_anyType ):getName_0(), l_functionName, l_exception )
            ::showDialog_1( l_data )
            System_jcls():f_out:println_1( l_data )
            jvrv := l_data
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68890
            IF ValType( jvcN68890 ) != "C"
                jvcN68890 := JR_Caught( jvcN68890 )
                IF JR_InstanceOf( jvcN68890, "Exception" )
                l_e := jvcN68890
            PreLogUtil_jcls():putOE_4( Self:f_commonStrings:f_EXCEPTION, Self, e"put", l_e )
            RETURN e"Logging Error"
                ELSE
                    Break( jvcN68890 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD put_3_String_String_String(l_specialMessage, l_className, l_functionName) CLASS GuiLog
        RETURN ::put_4( l_specialMessage, l_className, l_functionName, NIL )

    
METHOD put_4_String_String_String_Exception(l_specialMessage, l_className, l_functionName, l_exception) CLASS GuiLog
   LOCAL l_data, jvrv, jvx := "", jvcN69411, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_data := Self:f_logFormatUtil:get_4( l_specialMessage, l_className, l_functionName, l_exception )
            ::showDialog_1( l_data )
            System_jcls():f_out:println_1( l_data )
            jvrv := l_data
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69411
            IF ValType( jvcN69411 ) != "C"
                jvcN69411 := JR_Caught( jvcN69411 )
                IF JR_InstanceOf( jvcN69411, "Exception" )
                l_e := jvcN69411
            PreLogUtil_jcls():putOE_4( Self:f_commonStrings:f_EXCEPTION, Self, e"put", l_e )
            RETURN e"Logging Error"
                ELSE
                    Break( jvcN69411 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL


METHOD put_3(a1, a2, a3) CLASS GuiLog
    IF JR_IsStr(a1) .AND. JR_IsStr(a2) .AND. JR_IsStr(a3)
        RETURN ::put_3_String_String_String(a1, a2, a3)
    ENDIF
    IF JR_IsStr(a1) .AND. JR_IsStr(a3)
        RETURN ::put_3_String_Any_String(a1, a2, a3)
    ENDIF
    RETURN ::put_3_String_String_String(a1, a2, a3)

METHOD put_4(a1, a2, a3, a4) CLASS GuiLog
    IF JR_IsStr(a1) .AND. JR_IsStr(a2) .AND. JR_IsStr(a3) .AND. JR_IsA(a4, "Exception")
        RETURN ::put_4_String_String_String_Exception(a1, a2, a3, a4)
    ENDIF
    IF JR_IsStr(a1) .AND. JR_IsStr(a3) .AND. JR_IsA(a4, "Exception")
        RETURN ::put_4_String_Any_String_Exception(a1, a2, a3, a4)
    ENDIF
    RETURN ::put_4_String_String_String_Exception(a1, a2, a3, a4)


