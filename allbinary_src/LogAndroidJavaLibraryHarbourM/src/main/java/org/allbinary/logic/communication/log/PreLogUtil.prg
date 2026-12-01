// Generated Code Do Not Modify
// package org.allbinary.logic.communication.log
#include "hbclass.ch"

CREATE CLASS PreLogUtil INHERIT JObject
   METHOD initFields_PreLogUtil()
   METHOD jinit_PreLogUtil_0()
ENDCLASS

CREATE CLASS PreLogUtil_jstatics
   VAR f_LABEL INIT e"org.allbinary"
   METHOD jclinit()
   METHOD put_3(l_specialMessage, l_anyType, l_functionName)
   METHOD putOE_4(l_specialMessage, l_anyType, l_functionName, l_exception)
   METHOD putS_3(l_specialMessage, l_className, l_functionName)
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
   LOCAL l_className, l_actualClassName, l_message
        l_className := PreLogUtil_jcls():f_LABEL
        l_actualClassName := JR_GetClass( l_anyType ):getName_0()
        IF ( l_actualClassName != NIL )
            l_className := l_actualClassName
        ENDIF
        l_message := LogFormatUtil_jcls():getInstance_0():get_4( l_className, l_functionName, l_specialMessage, l_exception )
        android_jcls():f_util:f_Log:i_2( PreLogUtil_jcls():f_LABEL, l_message )
    RETURN NIL

    
METHOD putS_3(l_specialMessage, l_className, l_functionName) CLASS PreLogUtil_jstatics
        PreLogUtil_jcls():putSE_4( l_specialMessage, l_className, l_functionName, NullUtil_jcls():getInstance_0():f_NULL_OBJECT )
    RETURN NIL

    
METHOD putSE_4(l_specialMessage, l_className, l_functionName, l_exception) CLASS PreLogUtil_jstatics
   LOCAL l_message
        l_message := LogFormatUtil_jcls():getInstance_0():get_4( l_className, l_functionName, l_specialMessage, l_exception )
        android_jcls():f_util:f_Log:i_2( l_className, l_message )
    RETURN NIL



