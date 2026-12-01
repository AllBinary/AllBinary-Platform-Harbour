// Generated Code Do Not Modify
// package org.allbinary.logic.communication.log
#include "hbclass.ch"

CREATE CLASS LogUtil INHERIT JObject
   VAR f_logger
   VAR f_logFormatUtil
   METHOD initFields_LogUtil()
   METHOD jinit_LogUtil_0()
   METHOD putL_1(l_log)
   METHOD putF_3(l_specialMessage, l_anyType, l_functionName)
   METHOD putFS_3(l_specialMessage, l_className, l_functionName)
   METHOD put_4(l_specialMessage, l_anyType, l_functionName, l_exception)
   METHOD putS_4(l_specialMessage, l_className, l_functionName, l_exception)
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

    
METHOD putL_1(l_log) CLASS LogUtil
   LOCAL l_specialMessage, l_anyType, l_functionName, l_exception
        l_specialMessage := l_log:getSpecialMessage_0()
        l_anyType := l_log:getObject_0()
        l_functionName := l_log:getFunctionName_0()
        l_exception := l_log:getThrowable_0()
        ::put_4( l_specialMessage, l_anyType, l_functionName, l_exception )
    RETURN NIL

    
METHOD putF_3(l_specialMessage, l_anyType, l_functionName) CLASS LogUtil
        ::put_4( l_specialMessage, l_anyType, l_functionName, NullUtil_jcls():getInstance_0():f_NULL_OBJECT )
    RETURN NIL

    
METHOD putFS_3(l_specialMessage, l_className, l_functionName) CLASS LogUtil
        ::putS_4( l_specialMessage, l_className, l_functionName, NullUtil_jcls():getInstance_0():f_NULL_OBJECT )
    RETURN NIL

    
METHOD put_4(l_specialMessage, l_anyType, l_functionName, l_exception) CLASS LogUtil
   LOCAL l_className, l_clazz, l_message, jvcN70068, l_e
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
        RECOVER USING jvcN70068
            IF ValType( jvcN70068 ) != "C"
                jvcN70068 := JR_Caught( jvcN70068 )
                IF JR_InstanceOf( jvcN70068, "Exception" )
                l_e := jvcN70068
                ELSE
                    Break( jvcN70068 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD putS_4(l_specialMessage, l_className, l_functionName, l_exception) CLASS LogUtil
   LOCAL l_message, jvcN70638, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_message := Self:f_logFormatUtil:getS_3( l_className, l_functionName, l_specialMessage )
            IF ( l_exception != NIL )
                Self:f_logger:log_3( Level_jcls():f_SEVERE, l_message, l_exception )
            ELSE
                Self:f_logger:log_2( Level_jcls():f_INFO, l_message )
            ENDIF
        RECOVER USING jvcN70638
            IF ValType( jvcN70638 ) != "C"
                jvcN70638 := JR_Caught( jvcN70638 )
                IF JR_InstanceOf( jvcN70638, "Exception" )
                l_e := jvcN70638
                ELSE
                    Break( jvcN70638 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



