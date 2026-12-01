// Generated Code Do Not Modify
// package org.allbinary.thread
#include "hbclass.ch"

CREATE CLASS ThreadPool INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_NULL_RUNNABLE
   VAR f_threadPoolStrings
   VAR f_threadObjectUtil
   VAR f_poolName
   VAR f_priority INIT 0
   VAR f_isAlive INIT .F.
   VAR f_taskQueue
   VAR f_threadID INIT 0
   VAR f_numThreads INIT 0
   VAR f_runningTask INIT .F.
   METHOD initFields_ThreadPool()
   METHOD jinit_ThreadPool_3(l_poolName, l_numThreads, l_priority)
   METHOD init_0()
   METHOD runAPriorityTask_0()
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
   METHOD createName_0()
ENDCLASS

CREATE CLASS ThreadPool_jstatics
   VAR f_ROOT_NAME INIT e"-PooledThread-"
   VAR f_NORMAL_PRIORITY INIT 0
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
    ::f_NORMAL_PRIORITY := JThread_jcls():f_NORM_PRIORITY
   RETURN Self

METHOD initFields_ThreadPool() CLASS ThreadPool
   ThreadPool_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_NULL_RUNNABLE := NullRunnable_jcls():getInstance_0()
    ::f_threadPoolStrings := ThreadPoolStrings_jcls():getInstance_0()
    ::f_threadObjectUtil := ThreadObjectUtil_jcls():getInstance_0()
    ::f_isAlive := .F.
    ::f_taskQueue := BasicArrayListUtil_jcls():getInstance_0():getImmutableInstance_0()
   RETURN Self

    
METHOD jinit_ThreadPool_3(l_poolName, l_numThreads, l_priority) CLASS ThreadPool
   ::JObject:jinit_JObject_0()
   ::initFields_ThreadPool()
        Self:f_poolName := l_poolName
        Self:f_priority := l_priority
        Self:f_numThreads := l_numThreads
   RETURN Self

    
METHOD init_0() CLASS ThreadPool
   LOCAL l_pooledThread, l_i, jvforN70726
        IF ( ! Self:f_isAlive )
            Self:f_isAlive := .T.
            Self:f_taskQueue := BasicArrayListD():jinit_BasicArrayListD_0()
            l_pooledThread := NIL
            l_i := 0
            jvforN70726 := .T.
            DO WHILE IIF( jvforN70726, ( jvforN70726 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < Self:f_numThreads ) )
                l_pooledThread := PooledThread():jinit_PooledThread_1( Self )
                l_pooledThread:setPriority_1( Self:f_priority )
                l_pooledThread:start_0()
            ENDDO
        ENDIF
    RETURN NIL

    
METHOD runAPriorityTask_0() CLASS ThreadPool
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD runTaskWithPriority_1(l_task) CLASS ThreadPool
   LOCAL l_size, l_runnable, l_lowerPriorityRunnable, l_index, jvforN71174
        // synchronized
            IF ( ! Self:f_isAlive )
                ::init_0()
            ENDIF
            IF ( l_task != NIL )
                l_size := Self:f_taskQueue:size_0()
                l_runnable := NIL
                l_lowerPriorityRunnable := Self:f_threadObjectUtil:f_NULL_PRIORITY_RUNNABLE
                l_index := 0
                jvforN71174 := .T.
                DO WHILE IIF( jvforN71174, ( jvforN71174 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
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
                ::notify_0()
            ENDIF
    RETURN NIL

    
METHOD runTask_1(l_task) CLASS ThreadPool
        // synchronized
            IF ( ! Self:f_isAlive )
                ::init_0()
            ENDIF
            IF ( l_task != NIL )
                Self:f_taskQueue:add_1( l_task )
                ::notify_0()
            ENDIF
    RETURN NIL

    
METHOD getTask_0() CLASS ThreadPool
   LOCAL l_runnable
        // synchronized
            DO WHILE ( Self:f_taskQueue:size_0() == 0 )
                IF ( ! Self:f_isAlive )
                    RETURN Self:f_NULL_RUNNABLE
                ENDIF
                ::wait_0()
            ENDDO
            l_runnable := Self:f_taskQueue:removeAt_1( 0 )
            RETURN l_runnable
    RETURN NIL

    
METHOD clear_0() CLASS ThreadPool
        // synchronized
            IF Self:f_isAlive
                Self:f_taskQueue:clear_0()
            ENDIF
    RETURN NIL

    
METHOD close_0() CLASS ThreadPool
        // synchronized
            IF Self:f_isAlive
                Self:f_isAlive := .F.
                Self:f_taskQueue:clear_0()
            ENDIF
    RETURN NIL

    
METHOD join_0() CLASS ThreadPool
        // synchronized
            Self:f_isAlive := .F.
            Self:f_taskQueue:clear_0()
            ::notifyAll_0()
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
        ENDIF
    RETURN NIL

    
METHOD startTask_1(l_task) CLASS ThreadPool
    RETURN NIL

    
METHOD completedTask_1(l_task) CLASS ThreadPool
    RETURN NIL

    
METHOD createName_0() CLASS ThreadPool
        RETURN StringMaker():jinit_StringMaker_0():append_1( Self:f_poolName ):append_1( ThreadPool_jcls():f_ROOT_NAME ):appendint_1( ( Self:f_threadID++ ) ):toString_0()



