// Generated Code Do Not Modify
// package org.allbinary.thread
#include "hbclass.ch"

CREATE CLASS ThreadPool INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_NULL_RUNNABLE
   VAR f_threadPoolStrings
   VAR f_threadObjectUtil
   VAR f_isAlive INIT .F.
   VAR f_taskQueue
   VAR f_numThreads INIT 0
   VAR f_runningTask INIT .F.
   VAR f_currentPriorityRunnable
   METHOD initFields_ThreadPool()
   METHOD jinit_ThreadPool_3(l_poolName, l_numThreads, l_priority)
   METHOD runAPriorityTask_0()
   METHOD runATask_0()
   METHOD init_0()
   METHOD runTaskWithPriority_1(l_task)
   METHOD runTask_1(l_task)
   METHOD getTask_0()
   METHOD clear_0()
   METHOD close_0()
   METHOD join_0()
   METHOD isBusy_0()
   METHOD threadStarted_0()
   METHOD threadStopped_0()
   METHOD startTask_1(l_task)
   METHOD completedTask_1(l_task)
ENDCLASS

CREATE CLASS ThreadPool_jstatics
   VAR f_NORMAL_PRIORITY INIT 5
   METHOD jclinit()
ENDCLASS

FUNCTION ThreadPool_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ThreadPool_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ThreadPool_jstatics
   RETURN Self

METHOD initFields_ThreadPool() CLASS ThreadPool
   ThreadPool_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_NULL_RUNNABLE := NullRunnable_jcls():getInstance_0()
    ::f_threadPoolStrings := ThreadPoolStrings_jcls():getInstance_0()
    ::f_threadObjectUtil := ThreadObjectUtil_jcls():getInstance_0()
    ::f_taskQueue := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_currentPriorityRunnable := Self:f_threadObjectUtil:f_NULL_PRIORITY_RUNNABLE
   RETURN Self

    
METHOD jinit_ThreadPool_3(l_poolName, l_numThreads, l_priority) CLASS ThreadPool
   ::JObject:jinit_JObject_0()
   ::initFields_ThreadPool()
   RETURN Self

    
METHOD runAPriorityTask_0() CLASS ThreadPool
   LOCAL l_runnable
        IF ( ! Self:f_currentPriorityRunnable:isDone_0() )
            Self:f_currentPriorityRunnable:run_0()
        ELSE
            l_runnable := ::getTask_0()
            IF ( JR_Eq( l_runnable, Self:f_NULL_RUNNABLE ) )
                RETURN NIL
            ENDIF
            Self:f_currentPriorityRunnable := l_runnable
            IF ( ! (( JR_Eq( Self:f_currentPriorityRunnable, Self:f_threadObjectUtil:f_NULL_PRIORITY_RUNNABLE ) )) )
                Self:f_currentPriorityRunnable:reset_0()
                Self:f_currentPriorityRunnable:run_0()
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD runATask_0() CLASS ThreadPool
   LOCAL l_runnable
        l_runnable := ::getTask_0()
        IF ( l_runnable != NIL )
            l_runnable:run_0()
        ENDIF
    RETURN NIL

    
METHOD init_0() CLASS ThreadPool
        IF ( ! Self:f_isAlive )
            Self:f_isAlive := .T.
            Self:f_taskQueue := BasicArrayListD():jinit_BasicArrayListD_0()
        ENDIF
    RETURN NIL

    
METHOD runTaskWithPriority_1(l_task) CLASS ThreadPool
   LOCAL l_size, l_runnable, l_lowerPriorityRunnable, l_index, jvforN69289
        IF ( ! Self:f_isAlive )
            ::init_0()
        ENDIF
        IF ( l_task != NIL )
            l_size := Self:f_taskQueue:size_0()
            l_runnable := NIL
            l_lowerPriorityRunnable := Self:f_threadObjectUtil:f_NULL_PRIORITY_RUNNABLE
            l_index := 0
            jvforN69289 := .T.
            DO WHILE IIF( jvforN69289, ( jvforN69289 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_runnable := Self:f_taskQueue:get_1( l_index )
                IF ( l_runnable:getPriority_0() > l_task:getPriority_0() )
                    l_lowerPriorityRunnable := l_runnable
                    EXIT
                ENDIF
            ENDDO
            IF ( JR_Eq( l_lowerPriorityRunnable, Self:f_threadObjectUtil:f_NULL_PRIORITY_RUNNABLE ) )
                Self:f_taskQueue:add_1( l_task )
            ELSE
                l_index := Self:f_taskQueue:indexOf_1( l_lowerPriorityRunnable )
                Self:f_taskQueue:addAt_2( l_index, l_task )
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD runTask_1(l_task) CLASS ThreadPool
        IF ( ! Self:f_isAlive )
            ::init_0()
        ENDIF
        IF ( l_task != NIL )
            Self:f_taskQueue:add_1( l_task )
        ENDIF
    RETURN NIL

    
METHOD getTask_0() CLASS ThreadPool
        IF Self:f_taskQueue:isEmpty_0()
            RETURN Self:f_NULL_RUNNABLE
        ENDIF
        RETURN Self:f_taskQueue:removeAt_1( 0 )

    
METHOD clear_0() CLASS ThreadPool
        Self:f_taskQueue:clear_0()
    RETURN NIL

    
METHOD close_0() CLASS ThreadPool
        IF Self:f_isAlive
            Self:f_isAlive := .F.
            Self:f_taskQueue:clear_0()
            Self:f_currentPriorityRunnable := Self:f_threadObjectUtil:f_NULL_PRIORITY_RUNNABLE
        ENDIF
    RETURN NIL

    
METHOD join_0() CLASS ThreadPool
        Self:f_isAlive := .F.
        Self:f_taskQueue:clear_0()
        Self:f_currentPriorityRunnable := Self:f_threadObjectUtil:f_NULL_PRIORITY_RUNNABLE
    RETURN NIL

    
METHOD isBusy_0() CLASS ThreadPool
        IF ( ! Self:f_isAlive )
            RETURN .F.
        ENDIF
        IF ( Self:f_taskQueue:size_0() > 0 )
            RETURN .T.
        ENDIF
        IF Self:f_runningTask
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD threadStarted_0() CLASS ThreadPool
    RETURN NIL

    
METHOD threadStopped_0() CLASS ThreadPool
        IF ( Self:f_numThreads == 1 )
            Self:f_isAlive := .F.
            Self:f_taskQueue:clear_0()
            Self:f_currentPriorityRunnable := Self:f_threadObjectUtil:f_NULL_PRIORITY_RUNNABLE
        ENDIF
    RETURN NIL

    
METHOD startTask_1(l_task) CLASS ThreadPool
    RETURN NIL

    
METHOD completedTask_1(l_task) CLASS ThreadPool
    RETURN NIL



