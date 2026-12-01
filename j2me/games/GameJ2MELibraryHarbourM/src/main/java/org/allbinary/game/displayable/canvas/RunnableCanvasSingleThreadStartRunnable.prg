// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS RunnableCanvasSingleThreadStartRunnable INHERIT GameRunnable
   VAR f_logUtil
   VAR f_runnableCanvas
   MESSAGE initFields_RunnableCanvasSingleT_703836a727 METHOD jm1()
   MESSAGE jinit_RunnableCanvasSingleThread_6f8c7f4280 METHOD jm2(l_demoCanvas)
   METHOD run_0()
   METHOD processLoopSleep_0()
ENDCLASS

CREATE CLASS RunnableCanvasSingleThreadStartRunnable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RunnableCanvasSingleThreadStartRunnable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RunnableCanvasSingleThreadStartRunnable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RunnableCanvasSingleThreadStartRunnable_jstatics
   RETURN Self

METHOD jm1() CLASS RunnableCanvasSingleThreadStartRunnable
   RunnableCanvasSingleThreadStartRunnable_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2(l_demoCanvas) CLASS RunnableCanvasSingleThreadStartRunnable
   ::GameRunnable:jinit_GameRunnable_0()
   ::initFields_RunnableCanvasSingleT_703836a727()
        Self:f_runnableCanvas := l_demoCanvas
   RETURN Self

    
METHOD run_0() CLASS RunnableCanvasSingleThreadStartRunnable
   LOCAL jvcN76036, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_runnableCanvas:run_0()
        RECOVER USING jvcN76036
            IF ValType( jvcN76036 ) != "C"
                jvcN76036 := JR_Caught( jvcN76036 )
                IF JR_InstanceOf( jvcN76036, "Exception" )
                l_e := jvcN76036
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_RUN, l_e )
                ELSE
                    Break( jvcN76036 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD processLoopSleep_0() CLASS RunnableCanvasSingleThreadStartRunnable
        Self:f_runnableCanvas:processLoopSleep_0()
    RETURN NIL



