// Generated Code Do Not Modify
// package org.allbinary.logic.communication.log
#include "hbclass.ch"

CREATE CLASS LogUtil INHERIT JObject
   VAR f_logFormatUtil
   VAR f_LOG_SUCCESS
   METHOD initFields_LogUtil()
   METHOD jinit_LogUtil_0()
   METHOD putL_1(l_log)
   METHOD putF_3(l_specialMessage, l_anyType, l_functionName)
   METHOD putFS_3(l_specialMessage, l_className, l_functionName)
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
    ::f_logFormatUtil := LogFormatUtil_jcls():getInstance_0()
    ::f_LOG_SUCCESS := e"org.allbinary: "
   RETURN Self

    
METHOD getInstance_0() CLASS LogUtil_jstatics
        RETURN LogUtil_jcls():f_instance

    
METHOD jinit_LogUtil_0() CLASS LogUtil
   ::JObject:jinit_JObject_0()
   ::initFields_LogUtil()
   RETURN Self

    
METHOD putL_1(l_log) CLASS LogUtil
   LOCAL l_specialMessage, l_anyType, l_functionName, l_exception
        IF ( l_log == NIL )
            RETURN NIL
        ENDIF
        l_specialMessage := l_log:getSpecialMessage_0()
        l_anyType := l_log:getObject_0()
        l_functionName := l_log:getFunctionName_0()
        l_exception := l_log:getThrowable_0()
        ::put_4( l_specialMessage, l_anyType, l_functionName, l_exception )
    RETURN NIL

    
METHOD putF_3(l_specialMessage, l_anyType, l_functionName) CLASS LogUtil
   LOCAL l_className, l_message, l_playN
        l_className := PreLogUtil_jcls():getClassName_1( l_anyType )
        IF ( l_className == NIL )
            l_className := CommonStrings_jcls():getInstance_0():f_EMPTY
        ENDIF
        l_message := Self:f_logFormatUtil:getS_3( l_className, l_functionName, l_specialMessage )
        l_playN := PlayN_jcls():getInstance_0()
        l_playN:log_0():debug_1( ( Self:f_LOG_SUCCESS + l_message ) )
    RETURN NIL

    
METHOD putFS_3(l_specialMessage, l_className, l_functionName) CLASS LogUtil
   LOCAL l_message, l_playN
        l_message := Self:f_logFormatUtil:getS_3( l_className, l_functionName, l_specialMessage )
        l_playN := PlayN_jcls():getInstance_0()
        l_playN:log_0():debug_1( ( Self:f_LOG_SUCCESS + l_message ) )
    RETURN NIL

    
METHOD put_4(l_specialMessage, l_anyType, l_functionName, l_exception) CLASS LogUtil
   LOCAL l_className, l_message, l_playN
        l_className := PreLogUtil_jcls():getClassName_1( l_anyType )
        IF ( l_className == NIL )
            l_className := CommonStrings_jcls():getInstance_0():f_EMPTY
        ENDIF
        l_message := Self:f_logFormatUtil:get_4( l_className, l_functionName, l_specialMessage, l_exception )
        l_playN := PlayN_jcls():getInstance_0()
        IF ( l_exception != NIL )
            l_playN:log_0():error_2( ( Self:f_LOG_SUCCESS + l_message ), l_exception )
        ELSE
            l_playN:log_0():debug_1( ( Self:f_LOG_SUCCESS + l_message ) )
        ENDIF
    RETURN NIL



