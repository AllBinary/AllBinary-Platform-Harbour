// Generated Code Do Not Modify
// package org.allbinary.logic.communication.log
#include "hbclass.ch"

CREATE CLASS JLog INHERIT JObject
   VAR f_logFormatUtil
   VAR f_specialMessage
   VAR f_anyType
   VAR f_functionName
   VAR f_exception
   METHOD initFields_JLog()
   METHOD jinit_JLog_4(l_specialMessage, l_anyType, l_functionName, l_exception)
   METHOD getSpecialMessage_0()
   METHOD getObject_0()
   METHOD getFunctionName_0()
   METHOD getThrowable_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS JLog_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION JLog_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := JLog_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS JLog_jstatics
   RETURN Self

METHOD initFields_JLog() CLASS JLog
   JLog_jcls()
    ::f_logFormatUtil := LogFormatUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_JLog_4(l_specialMessage, l_anyType, l_functionName, l_exception) CLASS JLog
   ::JObject:jinit_JObject_0()
   ::initFields_JLog()
        Self:f_specialMessage := l_specialMessage
        Self:f_anyType := l_anyType
        Self:f_functionName := l_functionName
        Self:f_exception := l_exception
   RETURN Self

    
METHOD getSpecialMessage_0() CLASS JLog
        RETURN Self:f_specialMessage

    
METHOD getObject_0() CLASS JLog
        RETURN Self:f_anyType

    
METHOD getFunctionName_0() CLASS JLog
        RETURN Self:f_functionName

    
METHOD getThrowable_0() CLASS JLog
        RETURN Self:f_exception

    
METHOD toString_0() CLASS JLog
   LOCAL l_className, l_clazz
        l_className := CommonStrings_jcls():getInstance_0():f_EMPTY
        l_clazz := JR_GetClass( Self:f_anyType )
        IF ( l_clazz:getName_0() != NIL )
            l_className := l_clazz:getName_0()
        ENDIF
        RETURN Self:f_logFormatUtil:get_4( l_className, Self:f_functionName, Self:f_specialMessage, Self:f_exception )



