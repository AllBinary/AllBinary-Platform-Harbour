// Generated Code Do Not Modify
// package org.allbinary.logic.communication.log
#include "hbclass.ch"

CREATE CLASS LogUtil INHERIT JObject
   VAR f_logger
   VAR f_logFormatUtil
   METHOD initFields_LogUtil()
   METHOD jinit_LogUtil_0()
   METHOD init_0()
   METHOD putL_1(l_log)
   METHOD put_4(l_specialMessage, l_anyType, l_functionName, l_exception)
ENDCLASS

CREATE CLASS LogUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION LogUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LogUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LogUtil_jstatics
    ::f_instance := LogUtil():jinit_LogUtil_0()
   RETURN Self

METHOD initFields_LogUtil() CLASS LogUtil
   LogUtil_jcls()
    ::f_logger := Logger_jcls():getLogger_1( JR_ClassOf( "LogUtil" ):getName_0() )
    ::f_logFormatUtil := LogFormatUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS LogUtil_jstatics
        RETURN LogUtil_jcls():f_instance

    
METHOD jinit_LogUtil_0() CLASS LogUtil
   ::JObject:jinit_JObject_0()
   ::initFields_LogUtil()
   RETURN Self

    
METHOD init_0() CLASS LogUtil
        PreLogUtil_jcls():put_3( e"Loggin Initialized", Self, e"init()" )
    RETURN NIL

    
METHOD putL_1(l_log) CLASS LogUtil
   LOCAL l_exception, l_specialMessage, l_anyType, l_functionName, l_className, l_clazz, l_message, jvcN69586, l_e
        l_exception := l_log:getThrowable_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( l_exception != NIL )
                l_specialMessage := l_log:getSpecialMessage_0()
                l_anyType := l_log:getObject_0()
                l_functionName := l_log:getFunctionName_0()
                l_className := CommonStrings_jcls():getInstance_0():f_EMPTY
                l_clazz := JR_GetClass( l_anyType )
                IF ( l_clazz:getName_0() != NIL )
                    l_className := l_clazz:getName_0()
                ENDIF
                l_message := Self:f_logFormatUtil:get_4( l_className, l_functionName, l_specialMessage, l_exception )
                Self:f_logger:log_2( Level_jcls():f_INFO, l_message )
            ENDIF
        RECOVER USING jvcN69586
            IF ValType( jvcN69586 ) != "C"
                jvcN69586 := JR_Caught( jvcN69586 )
                IF JR_InstanceOf( jvcN69586, "Exception" )
                l_e := jvcN69586
                ELSE
                    Break( jvcN69586 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD put_4(l_specialMessage, l_anyType, l_functionName, l_exception) CLASS LogUtil
   LOCAL l_className, l_clazz, l_message, jvcN70134, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_className := CommonStrings_jcls():getInstance_0():f_EMPTY
            l_clazz := JR_GetClass( l_anyType )
            IF ( l_clazz:getName_0() != NIL )
                l_className := l_clazz:getName_0()
            ENDIF
            l_message := Self:f_logFormatUtil:getS_3( l_className, l_functionName, l_specialMessage )
            IF ( l_exception != NIL )
                Self:f_logger:log_3( Level_jcls():f_SEVERE, l_message, l_exception )
            ELSE
                Self:f_logger:log_2( Level_jcls():f_INFO, l_message )
            ENDIF
        RECOVER USING jvcN70134
            IF ValType( jvcN70134 ) != "C"
                jvcN70134 := JR_Caught( jvcN70134 )
                IF JR_InstanceOf( jvcN70134, "Exception" )
                l_e := jvcN70134
                ELSE
                    Break( jvcN70134 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



