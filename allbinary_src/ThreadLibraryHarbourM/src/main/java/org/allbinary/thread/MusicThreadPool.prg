// Generated Code Do Not Modify
// package org.allbinary.thread
#include "hbclass.ch"

CREATE CLASS MusicThreadPool INHERIT ThreadPool
   METHOD initFields_MusicThreadPool()
   METHOD jinit_MusicThreadPool_3(l_poolName, l_numThreads, l_priority)
   METHOD runTask_1(l_task)
   METHOD startTask_1(l_task)
   METHOD completedTask_1(l_task)
ENDCLASS

CREATE CLASS MusicThreadPool_jstatics
   VAR f_THREAD_POOL
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION MusicThreadPool_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MusicThreadPool_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MusicThreadPool_jstatics
    ::f_THREAD_POOL := ThreadPool():jinit_ThreadPool_3( e"Music", 2, ThreadPool_jcls():f_NORMAL_PRIORITY )
   RETURN Self

METHOD initFields_MusicThreadPool() CLASS MusicThreadPool
   MusicThreadPool_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS MusicThreadPool_jstatics
        RETURN MusicThreadPool_jcls():f_THREAD_POOL

    
METHOD jinit_MusicThreadPool_3(l_poolName, l_numThreads, l_priority) CLASS MusicThreadPool
        ::ThreadPool:jinit_ThreadPool_3( l_poolName, l_numThreads, l_priority )
        ::initFields_MusicThreadPool()
   RETURN Self

    
METHOD runTask_1(l_task) CLASS MusicThreadPool
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( StringUtil_jcls():getInstance_0():toString_1( l_task ) ):appendlong_1( System_jcls():currentTimeMillis_0() ):toString_0(), Self, Self:f_threadPoolStrings:f_ADD_TASK )
        ::ThreadPool:runTask_1( l_task )
    RETURN NIL

    
METHOD startTask_1(l_task) CLASS MusicThreadPool
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_threadPoolStrings:f_START_TASK ):append_1( StringUtil_jcls():getInstance_0():toString_1( l_task ) ):appendlong_1( System_jcls():currentTimeMillis_0() ):toString_0(), Self, Self:f_commonStrings:f_RUN )
    RETURN NIL

    
METHOD completedTask_1(l_task) CLASS MusicThreadPool
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_threadPoolStrings:f_COMPLETE_TASK ):append_1( StringUtil_jcls():getInstance_0():toString_1( l_task ) ):appendlong_1( System_jcls():currentTimeMillis_0() ):toString_0(), Self, Self:f_commonStrings:f_RUN )
    RETURN NIL



