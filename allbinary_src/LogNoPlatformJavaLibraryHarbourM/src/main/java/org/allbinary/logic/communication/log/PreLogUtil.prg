// Generated Code Do Not Modify
// package org.allbinary.logic.communication.log
#include "hbclass.ch"

CREATE CLASS PreLogUtil INHERIT JObject
   METHOD initFields_PreLogUtil()
   METHOD jinit_PreLogUtil_0()
ENDCLASS

CREATE CLASS PreLogUtil_jstatics
   METHOD jclinit()
   METHOD put_3(l_specialMessage, l_anyType, l_functionName)
   METHOD putOE_4(l_specialMessage, l_anyType, l_functionName, l_exception)
   METHOD putSE_4(l_specialMessage, l_className, l_functionName, l_exception)
ENDCLASS

FUNCTION PreLogUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PreLogUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PreLogUtil_jstatics
   RETURN Self

METHOD initFields_PreLogUtil() CLASS PreLogUtil
   PreLogUtil_jcls()
   RETURN Self

    
METHOD jinit_PreLogUtil_0() CLASS PreLogUtil
   ::JObject:jinit_JObject_0()
   ::initFields_PreLogUtil()
   RETURN Self

    
METHOD put_3(l_specialMessage, l_anyType, l_functionName) CLASS PreLogUtil_jstatics
        PreLogUtil_jcls():putOE_4( l_specialMessage, l_anyType, l_functionName, NullUtil_jcls():getInstance_0():f_NULL_OBJECT )
    RETURN NIL

    
METHOD putOE_4(l_specialMessage, l_anyType, l_functionName, l_exception) CLASS PreLogUtil_jstatics
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD putSE_4(l_specialMessage, l_className, l_functionName, l_exception) CLASS PreLogUtil_jstatics
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )



