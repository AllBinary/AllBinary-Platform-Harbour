// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS GameCanvasRunnable INHERIT GameRunnable
   VAR f_logUtil
   VAR f_gameTickDisplayInfoSingleton
   VAR f_allBinaryGameCanvas
   VAR f_gameTickTimeDelayHelper
   METHOD initFields_GameCanvasRunnable()
   METHOD jinit_GameCanvasRunnable_1(l_allBinaryGameCanvas)
   METHOD run_0()
   METHOD processLoopSleep_0()
ENDCLASS

CREATE CLASS GameCanvasRunnable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameCanvasRunnable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameCanvasRunnable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameCanvasRunnable_jstatics
   RETURN Self

METHOD initFields_GameCanvasRunnable() CLASS GameCanvasRunnable
   GameCanvasRunnable_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton_jcls():getInstance_0()
    ::f_gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_GameCanvasRunnable_1(l_allBinaryGameCanvas) CLASS GameCanvasRunnable
   ::GameRunnable:jinit_GameRunnable_0()
   ::initFields_GameCanvasRunnable()
        Self:f_allBinaryGameCanvas := l_allBinaryGameCanvas
   RETURN Self

    
METHOD run_0() CLASS GameCanvasRunnable
   LOCAL jvcN81669, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_allBinaryGameCanvas:getLoopTimeHelperP_0():setStartTime_1( Self:f_gameTickTimeDelayHelper:setStartTime_0() )
            Self:f_gameTickDisplayInfoSingleton:update_0()
            Self:f_allBinaryGameCanvas:processGame_0()
        RECOVER USING jvcN81669
            IF ValType( jvcN81669 ) != "C"
                jvcN81669 := JR_Caught( jvcN81669 )
                IF JR_InstanceOf( jvcN81669, "Exception" )
                l_e := jvcN81669
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_RUN, l_e )
                ELSE
                    Break( jvcN81669 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD processLoopSleep_0() CLASS GameCanvasRunnable
        Self:f_allBinaryGameCanvas:processLoopSleep_0()
    RETURN NIL



