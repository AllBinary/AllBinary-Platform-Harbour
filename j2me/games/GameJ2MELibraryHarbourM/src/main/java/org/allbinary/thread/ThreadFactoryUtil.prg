// Generated Code Do Not Modify
// package org.allbinary.thread
#include "hbclass.ch"

CREATE CLASS ThreadFactoryUtil INHERIT JObject
   VAR f_logUtil
   METHOD initFields_ThreadFactoryUtil()
   METHOD jinit_ThreadFactoryUtil_0()
   METHOD getInstanceGameCanvasRunnable_1(l_runnable)
   METHOD getInstanceForRunnable_1(l_runnable)
   METHOD getInstanceType_2(l_runnable, l_type)
   METHOD start_1(l_thread)
ENDCLASS

CREATE CLASS ThreadFactoryUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ThreadFactoryUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ThreadFactoryUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ThreadFactoryUtil_jstatics
    ::f_instance := ThreadFactoryUtil():jinit_ThreadFactoryUtil_0()
   RETURN Self

METHOD initFields_ThreadFactoryUtil() CLASS ThreadFactoryUtil
   ThreadFactoryUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jinit_ThreadFactoryUtil_0() CLASS ThreadFactoryUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ThreadFactoryUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS ThreadFactoryUtil_jstatics
        RETURN ThreadFactoryUtil_jcls():f_instance

    
METHOD getInstanceGameCanvasRunnable_1(l_runnable) CLASS ThreadFactoryUtil
        RETURN ::getInstanceType_2( l_runnable, l_runnable:getType_0() )

    
METHOD getInstanceForRunnable_1(l_runnable) CLASS ThreadFactoryUtil
        RETURN ::getInstanceType_2( l_runnable, l_runnable:getType_0() )

    
METHOD getInstanceType_2(l_runnable, l_type) CLASS ThreadFactoryUtil
   LOCAL l_commonStrings, l_demoGameSingleThreadStartRunnable, l_primaryThreadPool, l_thread
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        IF J2MEUtil_jcls():isHTML_0()
            IF ( ( l_type == DemoCanvas_jcls():f_TYPE ) .OR. ( l_type == AllBinaryGameCanvas_jcls():f_TYPE ) )
                l_demoGameSingleThreadStartRunnable := RunnableCanvasSingleThreadStartRunnable():jinit_RunnableCanvasSingleThread_6f8c7f4280( l_runnable )
                PreLogUtil_jcls():put_3( StringMaker():jinit_StringMaker_0():append_1( e"Using Pseudo Thread for DemoCanvas/AllBinaryGameCanvas under PlayN/HTML5: " ):append_1( StringUtil_jcls():getInstance_0():toString_1( l_runnable ) ):toString_0(), Self, l_commonStrings:f_CONSTRUCTOR )
                l_primaryThreadPool := PrimaryThreadPool_jcls():getInstance_0()
                l_primaryThreadPool:runTask_1( l_demoGameSingleThreadStartRunnable )
            ELSE
                PreLogUtil_jcls():put_3( StringMaker():jinit_StringMaker_0():append_1( e"Using Pseudo Thread for Runnable under PlayN/HTML5: " ):append_1( StringUtil_jcls():getInstance_0():toString_1( l_runnable ) ):toString_0(), Self, l_commonStrings:f_CONSTRUCTOR )
                l_primaryThreadPool := PrimaryThreadPool_jcls():getInstance_0()
                l_primaryThreadPool:runTask_1( l_runnable )
            ENDIF
        ENDIF
        l_thread := JThread():jinit_JThread_2( l_runnable, l_runnable:toString_0() )
        Self:f_logUtil:putF_3( l_thread:toString_0(), Self, l_commonStrings:f_CONSTRUCTOR )
        RETURN l_thread

    
METHOD start_1(l_thread) CLASS ThreadFactoryUtil
        l_thread:start_0()
    RETURN NIL



