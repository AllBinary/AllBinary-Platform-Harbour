// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS DemoGameRunnable INHERIT GameRunnable
   VAR f_logUtil
   VAR f_demoCanvas
   VAR f_gameTickTimeDelayHelper
   METHOD initFields_DemoGameRunnable()
   METHOD jinit_DemoGameRunnable_1(l_demoCanvas)
   METHOD run_0()
   METHOD processLoopSleep_0()
ENDCLASS

CREATE CLASS DemoGameRunnable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DemoGameRunnable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DemoGameRunnable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DemoGameRunnable_jstatics
   RETURN Self

METHOD initFields_DemoGameRunnable() CLASS DemoGameRunnable
   DemoGameRunnable_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_DemoGameRunnable_1(l_demoCanvas) CLASS DemoGameRunnable
   ::GameRunnable:jinit_GameRunnable_0()
   ::initFields_DemoGameRunnable()
        Self:f_demoCanvas := l_demoCanvas
   RETURN Self

    
METHOD run_0() CLASS DemoGameRunnable
   LOCAL jvcN82125, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_demoCanvas:getLoopTimeHelperP_0():setStartTime_1( Self:f_gameTickTimeDelayHelper:setStartTime_0() )
            Self:f_demoCanvas:processGame_0()
        RECOVER USING jvcN82125
            IF ValType( jvcN82125 ) != "C"
                jvcN82125 := JR_Caught( jvcN82125 )
                IF JR_InstanceOf( jvcN82125, "Exception" )
                l_e := jvcN82125
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_RUN, l_e )
                ELSE
                    Break( jvcN82125 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD processLoopSleep_0() CLASS DemoGameRunnable
        Self:f_demoCanvas:processLoopSleep_0()
    RETURN NIL



