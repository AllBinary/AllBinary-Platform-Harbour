// Generated Code Do Not Modify
// package org.allbinary.logic.communication.log
#include "hbclass.ch"

CREATE CLASS LogFactory INHERIT JObject
   METHOD initFields_LogFactory()
   METHOD jinit_LogFactory_0()
ENDCLASS

CREATE CLASS LogFactory_jstatics
   VAR f_LOG
   METHOD jclinit()
   METHOD getInstance_4(l_specialMessage, l_anyType, l_functionName, l_exception)
   METHOD getInstanceF_3(l_specialMessage, l_anyType, l_functionName)
ENDCLASS

FUNCTION LogFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LogFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LogFactory_jstatics
    ::f_LOG := JLog():jinit_JLog_4( StringUtil_jcls():getInstance_0():f_EMPTY_STRING, NullUtil_jcls():getInstance_0():f_NULL_OBJECT, StringUtil_jcls():getInstance_0():f_EMPTY_STRING, NullUtil_jcls():getInstance_0():f_NULL_OBJECT )
   RETURN Self

METHOD initFields_LogFactory() CLASS LogFactory
   LogFactory_jcls()
   RETURN Self

METHOD jinit_LogFactory_0() CLASS LogFactory
   ::JObject:jinit_JObject_0()
   ::initFields_LogFactory()
   RETURN Self

    
METHOD getInstance_4(l_specialMessage, l_anyType, l_functionName, l_exception) CLASS LogFactory_jstatics
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getInstanceF_3(l_specialMessage, l_anyType, l_functionName) CLASS LogFactory_jstatics
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )



