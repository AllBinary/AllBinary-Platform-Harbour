// Generated Code Do Not Modify
// package org.allbinary.thread
#include "hbclass.ch"

CREATE CLASS ThreadUtil INHERIT JObject
   VAR f_logUtil
   VAR f_JOIN
   METHOD initFields_ThreadUtil()
   METHOD jinit_ThreadUtil_0()
   METHOD isRunning_1(l_thread)
   METHOD join_1(l_thread)
ENDCLASS

CREATE CLASS ThreadUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ThreadUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ThreadUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ThreadUtil_jstatics
    ::f_instance := ThreadUtil():jinit_ThreadUtil_0()
   RETURN Self

METHOD initFields_ThreadUtil() CLASS ThreadUtil
   ThreadUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_JOIN := e"join"
   RETURN Self

METHOD jinit_ThreadUtil_0() CLASS ThreadUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ThreadUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS ThreadUtil_jstatics
        RETURN ThreadUtil_jcls():f_instance

    
METHOD isRunning_1(l_thread) CLASS ThreadUtil
        IF ( ( l_thread != NIL ) .AND. l_thread:isAlive_0() )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD join_1(l_thread) CLASS ThreadUtil
        IF ThreadUtil_jcls():getInstance_0():isRunning_1( l_thread )
            Self:f_logUtil:putF_3( e"Waiting for Thread To Join/End", Self, Self:f_JOIN )
            l_thread:join_0()
        ENDIF
    RETURN NIL



