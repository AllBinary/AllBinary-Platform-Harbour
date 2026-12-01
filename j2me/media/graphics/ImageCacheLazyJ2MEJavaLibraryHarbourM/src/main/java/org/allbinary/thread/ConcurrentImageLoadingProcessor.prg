// Generated Code Do Not Modify
// package org.allbinary.thread
#include "hbclass.ch"

CREATE CLASS ConcurrentImageLoadingProcessor INHERIT BaseImageLoadingProcessor
   VAR f_logUtil
   VAR f_runnable
   MESSAGE initFields_ConcurrentImageLoadingProcessor METHOD jm1()
   MESSAGE jinit_ConcurrentImageLoadingProcessor_1 METHOD jm2(l_imageCache)
   METHOD runTask_0()
ENDCLASS

CREATE CLASS ConcurrentImageLoadingProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ConcurrentImageLoadingProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ConcurrentImageLoadingProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ConcurrentImageLoadingProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS ConcurrentImageLoadingProcessor
   ConcurrentImageLoadingProcessor_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2(l_imageCache) CLASS ConcurrentImageLoadingProcessor
   ::BaseImageLoadingProcessor:jinit_BaseImageLoadingProcessor_0()
   ::initFields_ConcurrentImageLoadingProcessor()
        Self:f_runnable := ConcurrentImageLoadingProcessor__723f63fbae():jinit_ConcurrentImageLoadingProc_1092670ac5( l_imageCache )
   RETURN Self

    
METHOD runTask_0() CLASS ConcurrentImageLoadingProcessor
        IF ( ! Self:f_runnable:isRunning_0() )
            ImageThreadPool_jcls():getInstance_0():runTask_1( Self:f_runnable )
        ENDIF
    RETURN NIL


CREATE CLASS ConcurrentImageLoadingProcessor__723f63fbae INHERIT ABRunnable
   VAR f_imageCache
   MESSAGE initFields_ConcurrentImageLoadin_9e6dd6415a METHOD jm1()
   MESSAGE jinit_ConcurrentImageLoadingProc_1092670ac5 METHOD jm2(l_imageCache)
   METHOD run_0()
ENDCLASS

CREATE CLASS ConcurrentImageLoadingProcessor__723f63fbae_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ConcurrentImageLoadingProcessor__723f63fbae_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ConcurrentImageLoadingProcessor__723f63fbae_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ConcurrentImageLoadingProcessor__723f63fbae_jstatics
   RETURN Self

METHOD jm1() CLASS ConcurrentImageLoadingProcessor__723f63fbae
   ConcurrentImageLoadingProcessor__723f63fbae_jcls()
   RETURN Self

        
METHOD jm2(l_imageCache) CLASS ConcurrentImageLoadingProcessor__723f63fbae
   ::ABRunnable:jinit_ABRunnable_0()
   ::initFields_ConcurrentImageLoadin_9e6dd6415a()
            Self:f_imageCache := l_imageCache
   RETURN Self

        
METHOD run_0() CLASS ConcurrentImageLoadingProcessor__723f63fbae
   LOCAL l_logUtil, l_progressCanvas, jvcN81489, l_e, l_commonStrings
            l_logUtil := LogUtil_jcls():getInstance_0()
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                ::setRunning_1( .T. )
                Self:f_imageCache:waitForLoadNow_0()
                Self:f_imageCache:loadImages_0()
                Self:f_imageCache:loadRemainingAnimations_0()
                ::setRunning_1( .F. )
                l_progressCanvas := ProgressCanvasFactory_jcls():getInstance_0()
                IF ( ! l_progressCanvas:f_inProgress )
                    l_progressCanvas:endFromInitialLazyLoadingComplete_0()
                ENDIF
            RECOVER USING jvcN81489
                IF ValType( jvcN81489 ) != "C"
                    jvcN81489 := JR_Caught( jvcN81489 )
                    IF JR_InstanceOf( jvcN81489, "Exception" )
                    l_e := jvcN81489
                ::setRunning_1( .F. )
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                l_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_RUN, l_e )
                    ELSE
                        Break( jvcN81489 )
                    ENDIF
                ENDIF
            END SEQUENCE
        RETURN NIL



