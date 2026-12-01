// Generated Code Do Not Modify
// package org.allbinary.graphics.canvas.transition.progress
#include "hbclass.ch"

CREATE CLASS ShowTitleProgressBarRunnable INHERIT ProgressRunnable
   VAR f_logUtil
   VAR f_FADE_IN_HALF
   MESSAGE initFields_ShowTitleProgressBarRunnable METHOD jm1()
   MESSAGE jinit_ShowTitleProgressBarRunnable_2 METHOD jm2(l_midletActivity, l_progressCanvas)
   METHOD run_0()
ENDCLASS

CREATE CLASS ShowTitleProgressBarRunnable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ShowTitleProgressBarRunnable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ShowTitleProgressBarRunnable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ShowTitleProgressBarRunnable_jstatics
   RETURN Self

METHOD jm1() CLASS ShowTitleProgressBarRunnable
   ShowTitleProgressBarRunnable_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_FADE_IN_HALF := { TransistionTypes_jcls():getInstance_0():f_FADE_IN_TO_HALF_ALPHA, TransistionTypes_jcls():getInstance_0():f_FADE_IN_FROM_HALF_ALPHA }
   RETURN Self

    
METHOD jm2(l_midletActivity, l_progressCanvas) CLASS ShowTitleProgressBarRunnable
        ::ProgressRunnable:jinit_ProgressRunnable_2( l_midletActivity, l_progressCanvas )
        ::initFields_ShowTitleProgressBarRunnable()
   RETURN Self

    
METHOD run_0() CLASS ShowTitleProgressBarRunnable
   LOCAL jvcN79541, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_midletActivity:onShowProgress_2( .F., Self:f_FADE_IN_HALF )
        RECOVER USING jvcN79541
            IF ValType( jvcN79541 ) != "C"
                jvcN79541 := JR_Caught( jvcN79541 )
                IF JR_InstanceOf( jvcN79541, "Exception" )
                l_e := jvcN79541
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_RUN, l_e )
                ELSE
                    Break( jvcN79541 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



