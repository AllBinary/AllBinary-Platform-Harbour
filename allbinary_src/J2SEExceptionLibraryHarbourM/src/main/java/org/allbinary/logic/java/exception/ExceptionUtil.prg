// Generated Code Do Not Modify
// package org.allbinary.logic.java.exception
#include "hbclass.ch"

CREATE CLASS ExceptionUtil INHERIT JObject
   VAR f_NONE
   METHOD initFields_ExceptionUtil()
   METHOD jinit_ExceptionUtil_0()
   METHOD getStackTrace_1(l_e)
ENDCLASS

CREATE CLASS ExceptionUtil_jstatics
   VAR f_instance
   VAR f_PRETEND_EXCEPTION
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ExceptionUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ExceptionUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ExceptionUtil_jstatics
    ::f_instance := ExceptionUtil():jinit_ExceptionUtil_0()
    ::f_PRETEND_EXCEPTION := Exception():jinit_Exception_1( e"Not Really An Exception" )
   RETURN Self

METHOD initFields_ExceptionUtil() CLASS ExceptionUtil
   ExceptionUtil_jcls()
    ::f_NONE := e"No Stack Trace"
   RETURN Self

    
METHOD getInstance_0() CLASS ExceptionUtil_jstatics
        RETURN ExceptionUtil_jcls():f_instance

    
METHOD jinit_ExceptionUtil_0() CLASS ExceptionUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ExceptionUtil()
   RETURN Self

    
METHOD getStackTrace_1(l_e) CLASS ExceptionUtil
   LOCAL l_byteArrayOutputStream, l_printStream, l_output
        IF ( l_e != NIL )
            l_byteArrayOutputStream := ByteArrayOutputStream():jinit_ByteArrayOutputStream_0()
            l_printStream := PrintStream():jinit_PrintStream_1( l_byteArrayOutputStream )
            l_e:printStackTrace_1( l_printStream )
            l_output := l_byteArrayOutputStream:toString_0()
            RETURN String_jcls():newString_1( l_output )
        ENDIF
        RETURN Self:f_NONE



