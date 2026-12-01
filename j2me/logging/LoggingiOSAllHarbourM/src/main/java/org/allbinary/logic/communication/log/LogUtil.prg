// Generated Code Do Not Modify
// package org.allbinary.logic.communication.log
#include "hbclass.ch"

CREATE CLASS LogUtil INHERIT JObject
   VAR f_logFormatUtil
   METHOD initFields_LogUtil()
   METHOD jinit_LogUtil_0()
   METHOD putL_1(l_log)
   METHOD putF_3(l_specialMessage, l_anyType, l_functionName)
   METHOD putFS_3(l_specialMessage, l_className, l_functionName)
   METHOD put_4(l_specialMessage, l_anyType, l_functionName, l_exception)
ENDCLASS

CREATE CLASS LogUtil_jstatics
   VAR f_instance
   VAR f_LOG_SUCCESS INIT e"org.allbinary: "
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
   LOCAL l_className, l_message
        l_className := CommonStrings_jcls():getInstance_0():f_EMPTY
        IF ( JR_GetClass( l_anyType ):getName_0() != NIL )
            l_className := String_jcls():newString_1( StringMaker():jinit_StringMaker_0():append_1( JR_GetClass( l_anyType ):getName_0() ):append_1( CommonSeps_jcls():getInstance_0():f_COLON ):append_1( Integer_jcls():toHexString_1( TsUtil_jcls():getInstance_0():hashCode_1( l_anyType ) ) ):toString_0() )
        ENDIF
        l_message := Self:f_logFormatUtil:getS_3( l_className, l_functionName, l_specialMessage )
        System_jcls():f_out:print_1( LogUtil_jcls():f_LOG_SUCCESS )
        System_jcls():f_out:println_1( l_message )
    RETURN NIL

    
METHOD putFS_3(l_specialMessage, l_className, l_functionName) CLASS LogUtil
   LOCAL l_message
        l_className := String_jcls():newString_1( StringMaker():jinit_StringMaker_0():append_1( l_className ):append_1( CommonSeps_jcls():getInstance_0():f_COLON ):append_1( Integer_jcls():toHexString_1( TsUtil_jcls():getInstance_0():hashCode_1( ::f_anyType ) ) ):toString_0() )
        l_message := Self:f_logFormatUtil:getS_3( l_className, l_functionName, l_specialMessage )
        System_jcls():f_out:print_1( LogUtil_jcls():f_LOG_SUCCESS )
        System_jcls():f_out:println_1( l_message )
    RETURN NIL

    
METHOD put_4(l_specialMessage, l_anyType, l_functionName, l_exception) CLASS LogUtil
   LOCAL l_className, l_message
        l_className := CommonStrings_jcls():getInstance_0():f_EMPTY
        IF ( JR_GetClass( l_anyType ):getName_0() != NIL )
            l_className := String_jcls():newString_1( StringMaker():jinit_StringMaker_0():append_1( JR_GetClass( l_anyType ):getName_0() ):append_1( CommonSeps_jcls():getInstance_0():f_COLON ):append_1( Integer_jcls():toHexString_1( TsUtil_jcls():getInstance_0():hashCode_1( l_anyType ) ) ):toString_0() )
        ENDIF
        l_message := Self:f_logFormatUtil:get_4( l_className, l_functionName, l_specialMessage, l_exception )
        System_jcls():f_out:print_1( LogUtil_jcls():f_LOG_SUCCESS )
        System_jcls():f_out:println_1( l_message )
    RETURN NIL



