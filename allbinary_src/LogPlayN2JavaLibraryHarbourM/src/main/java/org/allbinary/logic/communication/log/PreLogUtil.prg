// Generated Code Do Not Modify
// package org.allbinary.logic.communication.log
#include "hbclass.ch"

CREATE CLASS PreLogUtil INHERIT JObject
   METHOD initFields_PreLogUtil()
   METHOD jinit_PreLogUtil_0()
ENDCLASS

CREATE CLASS PreLogUtil_jstatics
   VAR f_LOG_SUCCESS INIT e"org.allbinary: "
   METHOD jclinit()
   METHOD put_3(l_specialMessage, l_anyType, l_functionName)
   METHOD putOE_4(l_specialMessage, l_anyType, l_functionName, l_exception)
   METHOD putS_3(l_specialMessage, l_className, l_functionName)
   METHOD putSE_4(l_specialMessage, l_className, l_functionName, l_exception)
   METHOD getClassName_1(l_anyType)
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
   LOCAL l_className, l_message
        l_className := PreLogUtil_jcls():getClassName_1( l_anyType )
        IF ( l_className == NIL )
            l_className := CommonStrings_jcls():getInstance_0():f_EMPTY
        ENDIF
        l_className := StringMaker():jinit_StringMaker_0():append_1( l_className ):append_1( CommonSeps_jcls():getInstance_0():f_FORWARD_SLASH ):append_1( StringUtil_jcls():getInstance_0():toString_1( l_anyType ) ):toString_0()
        l_message := LogFormatUtil_jcls():getInstance_0():getS_3( l_className, l_functionName, l_specialMessage )
        PlayN_jcls():getInstance_0():log_0():debug_1( ( PreLogUtil_jcls():f_LOG_SUCCESS + l_message ) )
    RETURN NIL

    
METHOD putOE_4(l_specialMessage, l_anyType, l_functionName, l_exception) CLASS PreLogUtil_jstatics
   LOCAL l_className, l_message
        l_className := PreLogUtil_jcls():getClassName_1( l_anyType )
        IF ( l_className == NIL )
            l_className := CommonStrings_jcls():getInstance_0():f_EMPTY
        ENDIF
        l_className := StringMaker():jinit_StringMaker_0():append_1( l_className ):append_1( CommonSeps_jcls():getInstance_0():f_FORWARD_SLASH ):append_1( StringUtil_jcls():getInstance_0():toString_1( l_anyType ) ):toString_0()
        l_message := LogFormatUtil_jcls():getInstance_0():get_4( l_className, l_functionName, l_specialMessage, l_exception )
        PlayN_jcls():getInstance_0():log_0():error_2( ( PreLogUtil_jcls():f_LOG_SUCCESS + l_message ), l_exception )
    RETURN NIL

    
METHOD putS_3(l_specialMessage, l_className, l_functionName) CLASS PreLogUtil_jstatics
   LOCAL l_message
        l_message := LogFormatUtil_jcls():getInstance_0():getS_3( l_className, l_functionName, l_specialMessage )
        PlayN_jcls():getInstance_0():log_0():debug_1( ( PreLogUtil_jcls():f_LOG_SUCCESS + l_message ) )
    RETURN NIL

    
METHOD putSE_4(l_specialMessage, l_className, l_functionName, l_exception) CLASS PreLogUtil_jstatics
   LOCAL l_message
        l_message := LogFormatUtil_jcls():getInstance_0():get_4( l_className, l_functionName, l_specialMessage, l_exception )
        PlayN_jcls():getInstance_0():log_0():error_2( ( PreLogUtil_jcls():f_LOG_SUCCESS + l_message ), l_exception )
    RETURN NIL

    
METHOD getClassName_1(l_anyType) CLASS PreLogUtil_jstatics
   Break( JR_AbstractMethod( "getClassName" ) )
   RETURN NIL



