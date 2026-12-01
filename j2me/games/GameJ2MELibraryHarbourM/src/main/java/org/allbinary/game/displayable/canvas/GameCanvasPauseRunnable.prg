// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS GameCanvasPauseRunnable INHERIT GameRunnable
   VAR f_logUtil
   VAR f_allBinaryGameCanvas
   METHOD initFields_GameCanvasPauseRunnable()
   METHOD jinit_GameCanvasPauseRunnable_1(l_allBinaryGameCanvas)
   METHOD run_0()
   METHOD processLoopSleep_0()
ENDCLASS

CREATE CLASS GameCanvasPauseRunnable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameCanvasPauseRunnable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameCanvasPauseRunnable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameCanvasPauseRunnable_jstatics
   RETURN Self

METHOD initFields_GameCanvasPauseRunnable() CLASS GameCanvasPauseRunnable
   GameCanvasPauseRunnable_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_GameCanvasPauseRunnable_1(l_allBinaryGameCanvas) CLASS GameCanvasPauseRunnable
   ::GameRunnable:jinit_GameRunnable_0()
   ::initFields_GameCanvasPauseRunnable()
        Self:f_allBinaryGameCanvas := l_allBinaryGameCanvas
   RETURN Self

    
METHOD run_0() CLASS GameCanvasPauseRunnable
    RETURN NIL

    
METHOD processLoopSleep_0() CLASS GameCanvasPauseRunnable
   LOCAL l_features, l_isOpenGL, jvcN81826, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_features := Features_jcls():getInstance_0()
            l_isOpenGL := l_features:isDefault_1( OpenGLFeatureFactory_jcls():getInstance_0():f_OPENGL )
            IF l_isOpenGL
                Self:f_allBinaryGameCanvas:processSleep_0()
            ENDIF
        RECOVER USING jvcN81826
            IF ValType( jvcN81826 ) != "C"
                jvcN81826 := JR_Caught( jvcN81826 )
                IF JR_InstanceOf( jvcN81826, "Exception" )
                l_e := jvcN81826
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_RUN, l_e )
                ELSE
                    Break( jvcN81826 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



