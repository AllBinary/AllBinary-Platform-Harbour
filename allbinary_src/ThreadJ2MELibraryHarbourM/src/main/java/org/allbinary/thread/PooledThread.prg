// Generated Code Do Not Modify
// package org.allbinary.thread
#include "hbclass.ch"

CREATE CLASS PooledThread INHERIT JThread
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_threadObjectUtil
   VAR f_threadPool
   VAR f_INTERRUPT_EXCEPTION
   METHOD initFields_PooledThread()
   METHOD jinit_PooledThread_1(l_threadPool)
   METHOD run_0()
ENDCLASS

CREATE CLASS PooledThread_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PooledThread_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PooledThread_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PooledThread_jstatics
   RETURN Self

METHOD initFields_PooledThread() CLASS PooledThread
   PooledThread_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_threadObjectUtil := ThreadObjectUtil_jcls():getInstance_0()
    ::f_INTERRUPT_EXCEPTION := e"Exit InterruptedException"
   RETURN Self

    
METHOD jinit_PooledThread_1(l_threadPool) CLASS PooledThread
        ::JThread:jinit_JThread_1( l_threadPool:createName_0() )
        ::initFields_PooledThread()
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_CONSTRUCTOR, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        Self:f_threadPool := l_threadPool
   RETURN Self

    
METHOD run_0() CLASS PooledThread
   LOCAL l_task2, jvcN70019, l_ex, l_logUtil, jvcN70322, l_e
        Self:f_threadPool:threadStarted_0()
        DO WHILE .T.
            l_task2 := Self:f_threadObjectUtil:f_NULL_PRIORITY_RUNNABLE
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_task2 := Self:f_threadPool:getTask_0()
                Self:f_threadPool:f_runningTask := .T.
                Self:f_threadPool:startTask_1( l_task2 )
            RECOVER USING jvcN70019
                IF ValType( jvcN70019 ) != "C"
                    jvcN70019 := JR_Caught( jvcN70019 )
                    IF JR_InstanceOf( jvcN70019, "InterruptedException" )
                    l_ex := jvcN70019
                l_logUtil := LogUtil_jcls():getInstance_0()
                l_logUtil:putF_3( Self:f_INTERRUPT_EXCEPTION, Self, Self:f_commonStrings:f_RUN )
                EXIT
                    ELSE
                        Break( jvcN70019 )
                    ENDIF
                ENDIF
            END SEQUENCE
            IF ( JR_Eq( l_task2, Self:f_threadObjectUtil:f_NULL_PRIORITY_RUNNABLE ) )
                EXIT
            ENDIF
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_task2:run_0()
                Self:f_threadPool:completedTask_1( l_task2 )
                Self:f_threadPool:f_runningTask := .F.
            RECOVER USING jvcN70322
                IF ValType( jvcN70322 ) != "C"
                    jvcN70322 := JR_Caught( jvcN70322 )
                    IF JR_InstanceOf( jvcN70322, "Exception" )
                    l_e := jvcN70322
                l_logUtil := LogUtil_jcls():getInstance_0()
                l_logUtil:put_4( StringMaker():jinit_StringMaker_0():append_1( Self:f_commonStrings:f_EXCEPTION_LABEL ):append_1( StringUtil_jcls():getInstance_0():toString_1( l_task2 ) ):toString_0(), Self, Self:f_commonStrings:f_RUN, l_e )
                    ELSE
                        Break( jvcN70322 )
                    ENDIF
                ENDIF
            END SEQUENCE
        ENDDO
        Self:f_threadPool:threadStopped_0()
    RETURN NIL



