// Generated Code Do Not Modify
// package org.allbinary.logic.communication.log
#include "hbclass.ch"

CREATE CLASS LogFormatUtil INHERIT JObject
   METHOD initFields_LogFormatUtil()
   METHOD jinit_LogFormatUtil_0()
   METHOD get_4(l_className, l_functionName, l_specialMessage, l_exception)
   METHOD getS_3(l_className, l_functionName, l_specialMessage)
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
   RETURN Self

    
METHOD getInstance_0() CLASS LogFormatUtil_jstatics
        RETURN LogFormatUtil_jcls():f_instance

    
METHOD jinit_LogFormatUtil_0() CLASS LogFormatUtil
   ::JObject:jinit_JObject_0()
   ::initFields_LogFormatUtil()
   RETURN Self

    
METHOD get_4(l_className, l_functionName, l_specialMessage, l_exception) CLASS LogFormatUtil
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getS_3(l_className, l_functionName, l_specialMessage) CLASS LogFormatUtil
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getO_1(l_exception) CLASS LogFormatUtil
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )



