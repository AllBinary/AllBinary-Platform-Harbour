// Generated Code Do Not Modify
// package org.allbinary.thread
#include "hbclass.ch"

CREATE CLASS ImageThreadPool INHERIT ThreadPool
   VAR f_logUtil
   METHOD initFields_ImageThreadPool()
   METHOD jinit_ImageThreadPool_3(l_poolName, l_numThreads, l_priority)
   METHOD runTask_1(l_task)
   METHOD startTask_1(l_task)
   METHOD completedTask_1(l_task)
ENDCLASS

CREATE CLASS ImageThreadPool_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ImageThreadPool_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageThreadPool_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageThreadPool_jstatics
    ::f_instance := ImageThreadPool():jinit_ImageThreadPool_3( e"ImageLoader", 1, ThreadPool_jcls():f_NORMAL_PRIORITY )
   RETURN Self

METHOD initFields_ImageThreadPool() CLASS ImageThreadPool
   ImageThreadPool_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS ImageThreadPool_jstatics
        RETURN ImageThreadPool_jcls():f_instance

    
METHOD jinit_ImageThreadPool_3(l_poolName, l_numThreads, l_priority) CLASS ImageThreadPool
        ::ThreadPool:jinit_ThreadPool_3( l_poolName, l_numThreads, l_priority )
        ::initFields_ImageThreadPool()
   RETURN Self

    
METHOD runTask_1(l_task) CLASS ImageThreadPool
        ::ThreadPool:runTask_1( l_task )
    RETURN NIL

    
METHOD startTask_1(l_task) CLASS ImageThreadPool
    RETURN NIL

    
METHOD completedTask_1(l_task) CLASS ImageThreadPool
    RETURN NIL



