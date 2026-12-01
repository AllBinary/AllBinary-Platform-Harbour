// Generated Code Do Not Modify
// package org.allbinary.logic.control.workflow
#include "hbclass.ch"

CREATE CLASS StoreWorkFlowWrapper INHERIT WorkFlowWrapper
   VAR f_logUtil
   METHOD initFields_StoreWorkFlowWrapper()
   METHOD jinit_StoreWorkFlowWrapper_1(l_anyType)
   METHOD getStoreName_0()
ENDCLASS

CREATE CLASS StoreWorkFlowWrapper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StoreWorkFlowWrapper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreWorkFlowWrapper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreWorkFlowWrapper_jstatics
   RETURN Self

METHOD initFields_StoreWorkFlowWrapper() CLASS StoreWorkFlowWrapper
   StoreWorkFlowWrapper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_StoreWorkFlowWrapper_1(l_anyType) CLASS StoreWorkFlowWrapper
        ::WorkFlowWrapper:jinit_WorkFlowWrapper_1( l_anyType )
        ::initFields_StoreWorkFlowWrapper()
   RETURN Self

    
METHOD getStoreName_0() CLASS StoreWorkFlowWrapper
   LOCAL l_helperClass, l_method, l_result, jvrv, jvx := "", jvcN69364, l_e, l_error, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_helperClass := JR_GetClass( ::getWorkFlowObject_0() )
            l_method := l_helperClass:getMethod_2( e"getStoreName", NIL )
            l_result := l_method:invoke_2( ::getWorkFlowObject_0(), NIL )
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69364
            IF ValType( jvcN69364 ) != "C"
                jvcN69364 := JR_Caught( jvcN69364 )
                IF JR_InstanceOf( jvcN69364, "Exception" )
                l_e := jvcN69364
            l_error := e"Reflection Exception"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, e"getStoreName()", l_e )
            ENDIF
            Break( JR_Throwable( Exception():jinit_Exception_1( l_error ) ) )
                ELSE
                    Break( jvcN69364 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



