// Generated Code Do Not Modify
// package org.allbinary.logic.communication.log
#include "hbclass.ch"

CREATE CLASS LogFormatUtil INHERIT JObject
   VAR f_timeStampUtil
   VAR f_commonSeps
   VAR f_NONE
   VAR f_LOG_ERROR
   VAR f_EMPTY
   VAR f_STACK_TRACE
   VAR f_TIME
   VAR f_CLASS_NAME
   VAR f_FUNCTION_CALL
   VAR f_SPECIAL_MESSAGE
   VAR f_stringUtil
   VAR f_exceptionUtil
   VAR f_nullUtil
   METHOD initFields_LogFormatUtil()
   METHOD jinit_LogFormatUtil_0()
   METHOD get_4(l_className, l_functionName, l_specialMessage, l_exception)
   METHOD getS_3(l_className, l_functionName, l_specialMessage)
   METHOD getF_2(l_className, l_functionName)
   METHOD getO_1(l_exception)
ENDCLASS

CREATE CLASS LogFormatUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION LogFormatUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LogFormatUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LogFormatUtil_jstatics
    ::f_instance := LogFormatUtil():jinit_LogFormatUtil_0()
   RETURN Self

METHOD initFields_LogFormatUtil() CLASS LogFormatUtil
   LogFormatUtil_jcls()
    ::f_timeStampUtil := TimeStampUtil_jcls():getInstance_0()
    ::f_commonSeps := CommonSeps_jcls():getInstance_0()
    ::f_NONE := e"None"
    ::f_LOG_ERROR := e"\nLog-Error: "
    ::f_EMPTY := e"Empty"
    ::f_STACK_TRACE := e"\nStack Trace: "
    ::f_TIME := e"Time: "
    ::f_CLASS_NAME := Self:f_commonSeps:f_SPACE
    ::f_FUNCTION_CALL := CommonLabels_jcls():getInstance_0():f_COLON_SEP
    ::f_SPECIAL_MESSAGE := e"> "
    ::f_stringUtil := StringUtil_jcls():getInstance_0()
    ::f_exceptionUtil := ExceptionUtil_jcls():getInstance_0()
    ::f_nullUtil := NullUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS LogFormatUtil_jstatics
        RETURN LogFormatUtil_jcls():f_instance

    
METHOD jinit_LogFormatUtil_0() CLASS LogFormatUtil
   ::JObject:jinit_JObject_0()
   ::initFields_LogFormatUtil()
   RETURN Self

    
METHOD get_4(l_className, l_functionName, l_specialMessage, l_exception) CLASS LogFormatUtil
   LOCAL l_stringBuffer
        l_stringBuffer := ::getF_2( l_className, l_functionName )
        l_stringBuffer:append_1( ::getO_1( l_exception ) )
        l_stringBuffer:append_1( Self:f_SPECIAL_MESSAGE )
        l_stringBuffer:append_1( l_specialMessage )
        l_stringBuffer:append_1( Self:f_commonSeps:f_NEW_LINE )
        RETURN l_stringBuffer:toString_0()

    
METHOD getS_3(l_className, l_functionName, l_specialMessage) CLASS LogFormatUtil
   LOCAL l_stringBuffer
        l_stringBuffer := ::getF_2( l_className, l_functionName )
        l_stringBuffer:append_1( Self:f_SPECIAL_MESSAGE )
        l_stringBuffer:append_1( l_specialMessage )
        l_stringBuffer:append_1( Self:f_commonSeps:f_NEW_LINE )
        RETURN l_stringBuffer:toString_0()

    
METHOD getF_2(l_className, l_functionName) CLASS LogFormatUtil
   LOCAL l_stringBuffer
        IF ( l_functionName == NIL )
            l_functionName := Self:f_NONE
        ENDIF
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_TIME )
        l_stringBuffer:append_1( Self:f_timeStampUtil:getAsString_0() )
        l_stringBuffer:append_1( Self:f_CLASS_NAME )
        l_stringBuffer:append_1( l_className )
        l_stringBuffer:append_1( Self:f_FUNCTION_CALL )
        l_stringBuffer:append_1( l_functionName )
        RETURN l_stringBuffer

    
METHOD getO_1(l_exception) CLASS LogFormatUtil
   LOCAL l_stringBuffer, l_exceptionAsString
        IF ( ! JR_Eq( l_exception, Self:f_nullUtil:f_NULL_OBJECT ) )
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( Self:f_LOG_ERROR )
            l_exceptionAsString := l_exception:toString_0()
            IF ( l_exceptionAsString != NIL )
                l_stringBuffer:append_1( l_exceptionAsString )
            ELSE
                l_stringBuffer:append_1( Self:f_EMPTY )
            ENDIF
            l_stringBuffer:append_1( Self:f_STACK_TRACE )
            IF ( ! JR_Eq( l_exception, Self:f_nullUtil:f_NULL_OBJECT ) )
                l_stringBuffer:append_1( Self:f_exceptionUtil:getStackTrace_1( l_exception ) )
            ELSE
                l_stringBuffer:append_1( Self:f_stringUtil:f_NULL_STRING )
            ENDIF
            RETURN l_stringBuffer:toString_0()
        ELSE
            RETURN StringUtil_jcls():getInstance_0():f_EMPTY_STRING
        ENDIF
    RETURN NIL



