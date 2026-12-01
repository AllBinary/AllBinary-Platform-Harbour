// Generated Code Do Not Modify
// package org.allbinary.thread
#include "hbclass.ch"

CREATE CLASS SecondaryThreadPool INHERIT ThreadPool
   METHOD initFields_SecondaryThreadPool()
   METHOD jinit_SecondaryThreadPool_3(l_poolName, l_numThreads, l_priority)
   METHOD runTask_1(l_task)
   METHOD startTask_1(l_task)
   METHOD completedTask_1(l_task)
ENDCLASS

CREATE CLASS SecondaryThreadPool_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION SecondaryThreadPool_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SecondaryThreadPool_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SecondaryThreadPool_jstatics
    ::f_instance := SecondaryThreadPool():jinit_SecondaryThreadPool_3( e"Secondary", 1, ThreadPool_jcls():f_NORMAL_PRIORITY )
   RETURN Self

METHOD initFields_SecondaryThreadPool() CLASS SecondaryThreadPool
   SecondaryThreadPool_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS SecondaryThreadPool_jstatics
        RETURN SecondaryThreadPool_jcls():f_instance

    
METHOD jinit_SecondaryThreadPool_3(l_poolName, l_numThreads, l_priority) CLASS SecondaryThreadPool
        ::ThreadPool:jinit_ThreadPool_3( l_poolName, l_numThreads, l_priority )
        ::initFields_SecondaryThreadPool()
   RETURN Self

    
METHOD runTask_1(l_task) CLASS SecondaryThreadPool
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( StringUtil_jcls():getInstance_0():toString_1( l_task ) ):appendlong_1( System_jcls():currentTimeMillis_0() ):toString_0(), Self, Self:f_threadPoolStrings:f_ADD_TASK )
        ::ThreadPool:runTask_1( l_task )
    RETURN NIL

    
METHOD startTask_1(l_task) CLASS SecondaryThreadPool
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_threadPoolStrings:f_START_TASK ):append_1( StringUtil_jcls():getInstance_0():toString_1( l_task ) ):appendlong_1( System_jcls():currentTimeMillis_0() ):toString_0(), Self, Self:f_commonStrings:f_RUN )
    RETURN NIL

    
METHOD completedTask_1(l_task) CLASS SecondaryThreadPool
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_threadPoolStrings:f_COMPLETE_TASK ):append_1( StringUtil_jcls():getInstance_0():toString_1( l_task ) ):appendlong_1( System_jcls():currentTimeMillis_0() ):toString_0(), Self, Self:f_commonStrings:f_RUN )
    RETURN NIL



