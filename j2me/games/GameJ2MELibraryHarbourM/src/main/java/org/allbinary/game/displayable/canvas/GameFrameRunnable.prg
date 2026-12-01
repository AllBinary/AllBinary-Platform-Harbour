// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS GameFrameRunnable INHERIT GameRunnable
   VAR f_logUtil
   VAR f_gameTickDisplayInfoSingleton
   VAR f_allBinaryGameCanvas
   VAR f_gameTickTimeDelayHelper
   METHOD initFields_GameFrameRunnable()
   METHOD jinit_GameFrameRunnable_1(l_allBinaryGameCanvas)
   METHOD run_0()
ENDCLASS

CREATE CLASS GameFrameRunnable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameFrameRunnable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameFrameRunnable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameFrameRunnable_jstatics
   RETURN Self

METHOD initFields_GameFrameRunnable() CLASS GameFrameRunnable
   GameFrameRunnable_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton_jcls():getInstance_0()
    ::f_gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_GameFrameRunnable_1(l_allBinaryGameCanvas) CLASS GameFrameRunnable
   ::GameRunnable:jinit_GameRunnable_0()
   ::initFields_GameFrameRunnable()
        Self:f_allBinaryGameCanvas := l_allBinaryGameCanvas
   RETURN Self

    
METHOD run_0() CLASS GameFrameRunnable
   LOCAL l_allBinaryGameCanvas, jvcN81706, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_allBinaryGameCanvas := Self:f_allBinaryGameCanvas
            l_allBinaryGameCanvas:getLoopTimeHelperP_0():setStartTime_1( Self:f_gameTickTimeDelayHelper:setStartTime_0() )
            Self:f_gameTickDisplayInfoSingleton:update_0()
            l_allBinaryGameCanvas:processGame_0()
            IF ( ( ! l_allBinaryGameCanvas:isRunning_0() ) .OR. l_allBinaryGameCanvas:isPaused_0() )
                l_allBinaryGameCanvas:notifyDonePainting_0()
            ENDIF
        RECOVER USING jvcN81706
            IF ValType( jvcN81706 ) != "C"
                jvcN81706 := JR_Caught( jvcN81706 )
                IF JR_InstanceOf( jvcN81706, "Exception" )
                l_e := jvcN81706
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_RUN, l_e )
                ELSE
                    Break( jvcN81706 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



