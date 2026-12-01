// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS DemoGameStartupRunnable INHERIT ABRunnable
   VAR f_logUtil
   VAR f_demoCanvas
   METHOD initFields_DemoGameStartupRunnable()
   METHOD jinit_DemoGameStartupRunnable_1(l_demoCanvas)
   METHOD run_0()
   METHOD getType_0()
ENDCLASS

CREATE CLASS DemoGameStartupRunnable_jstatics
   VAR f_TYPE INIT 4
   METHOD jclinit()
ENDCLASS

FUNCTION DemoGameStartupRunnable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DemoGameStartupRunnable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DemoGameStartupRunnable_jstatics
   RETURN Self

METHOD initFields_DemoGameStartupRunnable() CLASS DemoGameStartupRunnable
   DemoGameStartupRunnable_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_DemoGameStartupRunnable_1(l_demoCanvas) CLASS DemoGameStartupRunnable
   ::ABRunnable:jinit_ABRunnable_0()
   ::initFields_DemoGameStartupRunnable()
        Self:f_demoCanvas := l_demoCanvas
   RETURN Self

    
METHOD run_0() CLASS DemoGameStartupRunnable
   LOCAL jvcN81946, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::setRunning_1( .T. )
            Self:f_demoCanvas:stopGameDemo_0()
            Self:f_demoCanvas:create_0()
            Self:f_demoCanvas:start_0()
            ::setRunning_1( .F. )
        RECOVER USING jvcN81946
            IF ValType( jvcN81946 ) != "C"
                jvcN81946 := JR_Caught( jvcN81946 )
                IF JR_InstanceOf( jvcN81946, "Exception" )
                l_e := jvcN81946
            ::setRunning_1( .F. )
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_RUN, l_e )
                ELSE
                    Break( jvcN81946 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD getType_0() CLASS DemoGameStartupRunnable
        RETURN DemoGameStartupRunnable_jcls():f_TYPE



