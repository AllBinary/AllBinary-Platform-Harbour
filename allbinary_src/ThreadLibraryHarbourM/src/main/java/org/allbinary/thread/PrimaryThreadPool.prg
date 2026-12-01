// Generated Code Do Not Modify
// package org.allbinary.thread
#include "hbclass.ch"

CREATE CLASS PrimaryThreadPool INHERIT ThreadPool
   METHOD initFields_PrimaryThreadPool()
   METHOD jinit_PrimaryThreadPool_3(l_poolName, l_numThreads, l_priority)
   METHOD runTask_1(l_task)
   METHOD startTask_1(l_task)
   METHOD completedTask_1(l_task)
ENDCLASS

CREATE CLASS PrimaryThreadPool_jstatics
   VAR f_THREAD_POOL
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION PrimaryThreadPool_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PrimaryThreadPool_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PrimaryThreadPool_jstatics
    ::f_THREAD_POOL := ThreadPool():jinit_ThreadPool_3( e"Primary", 1, ThreadPool_jcls():f_NORMAL_PRIORITY )
   RETURN Self

METHOD initFields_PrimaryThreadPool() CLASS PrimaryThreadPool
   PrimaryThreadPool_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS PrimaryThreadPool_jstatics
        RETURN PrimaryThreadPool_jcls():f_THREAD_POOL

    
METHOD jinit_PrimaryThreadPool_3(l_poolName, l_numThreads, l_priority) CLASS PrimaryThreadPool
        ::ThreadPool:jinit_ThreadPool_3( l_poolName, l_numThreads, l_priority )
        ::initFields_PrimaryThreadPool()
   RETURN Self

    
METHOD runTask_1(l_task) CLASS PrimaryThreadPool
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( StringUtil_jcls():getInstance_0():toString_1( l_task ) ):appendlong_1( System_jcls():currentTimeMillis_0() ):toString_0(), Self, Self:f_threadPoolStrings:f_ADD_TASK )
        ::ThreadPool:runTask_1( l_task )
    RETURN NIL

    
METHOD startTask_1(l_task) CLASS PrimaryThreadPool
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_threadPoolStrings:f_START_TASK ):append_1( StringUtil_jcls():getInstance_0():toString_1( l_task ) ):toString_0(), Self, Self:f_commonStrings:f_RUN )
    RETURN NIL

    
METHOD completedTask_1(l_task) CLASS PrimaryThreadPool
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_threadPoolStrings:f_COMPLETE_TASK ):append_1( StringUtil_jcls():getInstance_0():toString_1( l_task ) ):toString_0(), Self, Self:f_commonStrings:f_RUN )
    RETURN NIL



