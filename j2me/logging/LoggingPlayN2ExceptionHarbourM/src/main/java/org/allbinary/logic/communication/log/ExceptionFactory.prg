// Generated Code Do Not Modify
// package org.allbinary.logic.communication.log
#include "hbclass.ch"

CREATE CLASS ExceptionFactory INHERIT JObject
   METHOD initFields_ExceptionFactory()
   METHOD jinit_ExceptionFactory_0()
ENDCLASS

CREATE CLASS ExceptionFactory_jstatics
   METHOD jclinit()
   METHOD createThrowable_1(l_message)
ENDCLASS

FUNCTION ExceptionFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ExceptionFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ExceptionFactory_jstatics
   RETURN Self

METHOD initFields_ExceptionFactory() CLASS ExceptionFactory
   ExceptionFactory_jcls()
   RETURN Self

METHOD jinit_ExceptionFactory_0() CLASS ExceptionFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ExceptionFactory()
   RETURN Self

    
METHOD createThrowable_1(l_message) CLASS ExceptionFactory_jstatics
        RETURN Throwable():jinit_Throwable_1( l_message )



