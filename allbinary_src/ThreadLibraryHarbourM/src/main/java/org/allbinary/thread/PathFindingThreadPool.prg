// Generated Code Do Not Modify
// package org.allbinary.thread
#include "hbclass.ch"

CREATE CLASS PathFindingThreadPool INHERIT ThreadPool
   METHOD initFields_PathFindingThreadPool()
   METHOD jinit_PathFindingThreadPool_3(l_poolName, l_numThreads, l_priority)
   METHOD runTaskWithPriority_1(l_task)
   METHOD runTask_1(l_task)
   METHOD startTask_1(l_task)
   METHOD completedTask_1(l_task)
ENDCLASS

CREATE CLASS PathFindingThreadPool_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION PathFindingThreadPool_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PathFindingThreadPool_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PathFindingThreadPool_jstatics
    ::f_instance := PathFindingThreadPool():jinit_PathFindingThreadPool_3( e"PathFinding", 1, 1 )
   RETURN Self

METHOD initFields_PathFindingThreadPool() CLASS PathFindingThreadPool
   PathFindingThreadPool_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS PathFindingThreadPool_jstatics
        RETURN PathFindingThreadPool_jcls():f_instance

    
METHOD jinit_PathFindingThreadPool_3(l_poolName, l_numThreads, l_priority) CLASS PathFindingThreadPool
        ::ThreadPool:jinit_ThreadPool_3( l_poolName, l_numThreads, ThreadPool_jcls():f_NORMAL_PRIORITY )
        ::initFields_PathFindingThreadPool()
   RETURN Self

    
METHOD runTaskWithPriority_1(l_task) CLASS PathFindingThreadPool
        ::ThreadPool:runTaskWithPriority_1( l_task )
    RETURN NIL

    
METHOD runTask_1(l_task) CLASS PathFindingThreadPool
        ::ThreadPool:runTask_1( l_task )
    RETURN NIL

    
METHOD startTask_1(l_task) CLASS PathFindingThreadPool
    RETURN NIL

    
METHOD completedTask_1(l_task) CLASS PathFindingThreadPool
    RETURN NIL



