// Generated Code Do Not Modify
// package org.allbinary.thread
#include "hbclass.ch"

CREATE CLASS ThreadObjectUtil INHERIT JObject
   VAR f_NULL_PRIORITY_RUNNABLE
   METHOD initFields_ThreadObjectUtil()
   METHOD jinit_ThreadObjectUtil_0()
   METHOD notifyObject_1(l_anyType)
   METHOD waitObject_1(l_anyType)
   METHOD waitObjectFor_2(l_anyType, l_delay)
   METHOD processThread_1(l_runnable)
ENDCLASS

CREATE CLASS ThreadObjectUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ThreadObjectUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ThreadObjectUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ThreadObjectUtil_jstatics
    ::f_instance := ThreadObjectUtil():jinit_ThreadObjectUtil_0()
   RETURN Self

METHOD initFields_ThreadObjectUtil() CLASS ThreadObjectUtil
   ThreadObjectUtil_jcls()
    ::f_NULL_PRIORITY_RUNNABLE := NullPriorityRunnable():jinit_NullPriorityRunnable_0()
   RETURN Self

METHOD jinit_ThreadObjectUtil_0() CLASS ThreadObjectUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ThreadObjectUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS ThreadObjectUtil_jstatics
        RETURN ThreadObjectUtil_jcls():f_instance

    
METHOD notifyObject_1(l_anyType) CLASS ThreadObjectUtil
        l_anyType:notify_0()
    RETURN NIL

    
METHOD waitObject_1(l_anyType) CLASS ThreadObjectUtil
        l_anyType:wait_0()
    RETURN NIL

    
METHOD waitObjectFor_2(l_anyType, l_delay) CLASS ThreadObjectUtil
        TsUtil_jcls():getInstance_0():waitFor_2( l_anyType, l_delay )
    RETURN NIL

    
METHOD processThread_1(l_runnable) CLASS ThreadObjectUtil
   LOCAL l_thread
        l_thread := JThread():jinit_JThread_1( l_runnable )
        l_thread:start_0()
    RETURN NIL



