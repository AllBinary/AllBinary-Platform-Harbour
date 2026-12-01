// Generated Code Do Not Modify
// package org.allbinary.logic.communication.log
#include "hbclass.ch"

CREATE CLASS LogFactory INHERIT JObject
   METHOD initFields_LogFactory()
   METHOD jinit_LogFactory_0()
ENDCLASS

CREATE CLASS LogFactory_jstatics
   METHOD jclinit()
   METHOD getInstanceD_0()
   METHOD getInstanceNoF_3(l_specialMessage, l_anyType, l_exception)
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
   RETURN Self

METHOD initFields_LogFactory() CLASS LogFactory
   LogFactory_jcls()
   RETURN Self

METHOD jinit_LogFactory_0() CLASS LogFactory
   ::JObject:jinit_JObject_0()
   ::initFields_LogFactory()
   RETURN Self

    
METHOD getInstanceD_0() CLASS LogFactory_jstatics
   LOCAL l_stringUtil, l_nullUtil
        l_stringUtil := StringUtil_jcls():getInstance_0()
        l_nullUtil := NullUtil_jcls():getInstance_0()
        RETURN JLog():jinit_JLog_4( l_stringUtil:f_EMPTY_STRING, l_nullUtil:f_NULL_OBJECT, l_stringUtil:f_EMPTY_STRING, l_nullUtil:f_NULL_OBJECT )

    
METHOD getInstanceNoF_3(l_specialMessage, l_anyType, l_exception) CLASS LogFactory_jstatics
        RETURN JLog():jinit_JLog_4( l_specialMessage, l_anyType, StringUtil_jcls():getInstance_0():f_EMPTY_STRING, l_exception )

    
METHOD getInstance_4(l_specialMessage, l_anyType, l_functionName, l_exception) CLASS LogFactory_jstatics
        RETURN JLog():jinit_JLog_4( l_specialMessage, l_anyType, l_functionName, l_exception )

    
METHOD getInstanceF_3(l_specialMessage, l_anyType, l_functionName) CLASS LogFactory_jstatics
   LOCAL l_nullUtil
        l_nullUtil := NullUtil_jcls():getInstance_0()
        RETURN JLog():jinit_JLog_4( l_specialMessage, l_anyType, l_functionName, l_nullUtil:f_NULL_OBJECT )



