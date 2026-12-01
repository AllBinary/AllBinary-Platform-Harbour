// Generated Code Do Not Modify
// package org.allbinary.logic.control.workflow
#include "hbclass.ch"

CREATE CLASS WorkFlowWrapper INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_anyType
   METHOD initFields_WorkFlowWrapper()
   METHOD jifaces()
   METHOD jinit_WorkFlowWrapper_1(l_anyType)
   METHOD getWorkFlowObject_0()
   METHOD getName_0()
   METHOD getStoreName_0()
   METHOD process_0()
ENDCLASS

CREATE CLASS WorkFlowWrapper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION WorkFlowWrapper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WorkFlowWrapper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WorkFlowWrapper_jstatics
   RETURN Self

METHOD initFields_WorkFlowWrapper() CLASS WorkFlowWrapper
   WorkFlowWrapper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS WorkFlowWrapper
   RETURN " WorkFlowInterface " + ::JObject:jifaces()

    
METHOD jinit_WorkFlowWrapper_1(l_anyType) CLASS WorkFlowWrapper
   ::JObject:jinit_JObject_0()
   ::initFields_WorkFlowWrapper()
        Self:f_anyType := l_anyType
   RETURN Self

    
METHOD getWorkFlowObject_0() CLASS WorkFlowWrapper
        RETURN Self:f_anyType

    
METHOD getName_0() CLASS WorkFlowWrapper
   LOCAL l_helperClass, l_method, l_result, jvrv, jvx := "", jvcN69480, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_helperClass := JR_GetClass( Self:f_anyType )
            l_method := l_helperClass:getMethod_2( e"getName", NIL )
            l_result := l_method:invoke_2( Self:f_anyType, NIL )
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69480
            IF ValType( jvcN69480 ) != "C"
                jvcN69480 := JR_Caught( jvcN69480 )
                IF JR_InstanceOf( jvcN69480, "Exception" )
                l_e := jvcN69480
            l_error := e"Reflection Exception"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"getName()", l_e )
            ENDIF
            Break( JR_Throwable( Exception():jinit_Exception_1( l_error ) ) )
                ELSE
                    Break( jvcN69480 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getStoreName_0() CLASS WorkFlowWrapper
   LOCAL l_helperClass, l_method, l_result, jvrv, jvx := "", jvcN69927, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_helperClass := JR_GetClass( Self:f_anyType )
            l_method := l_helperClass:getMethod_2( e"getStoreName", NIL )
            l_result := l_method:invoke_2( Self:f_anyType, NIL )
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69927
            IF ValType( jvcN69927 ) != "C"
                jvcN69927 := JR_Caught( jvcN69927 )
                IF JR_InstanceOf( jvcN69927, "Exception" )
                l_e := jvcN69927
            l_error := e"Reflection Exception"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"getStoreName()", l_e )
            ENDIF
            Break( JR_Throwable( Exception():jinit_Exception_1( l_error ) ) )
                ELSE
                    Break( jvcN69927 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD process_0() CLASS WorkFlowWrapper
   LOCAL l_helperClass, l_method, l_result, jvrv, jvx := "", jvcN70374, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_helperClass := JR_GetClass( Self:f_anyType )
            l_method := l_helperClass:getMethod_2( Self:f_commonStrings:f_PROCESS, NIL )
            l_result := l_method:invoke_2( Self:f_anyType, NIL )
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70374
            IF ValType( jvcN70374 ) != "C"
                jvcN70374 := JR_Caught( jvcN70374 )
                IF JR_InstanceOf( jvcN70374, "Exception" )
                l_e := jvcN70374
            l_error := e"Reflection Exception"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_PROCESS, l_e )
            ENDIF
            Break( JR_Throwable( Exception():jinit_Exception_1( l_error ) ) )
                ELSE
                    Break( jvcN70374 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



