// Generated Code Do Not Modify
// package org.allbinary.graphics.canvas.transition.progress
#include "hbclass.ch"

CREATE CLASS DismissTitleProgressBarRunnable INHERIT ProgressRunnable
   VAR f_logUtil
   VAR f_ZOOM_OUT_AND_IN
   MESSAGE initFields_DismissTitleProgressBarRunnable METHOD jm1()
   MESSAGE jinit_DismissTitleProgressBarRunnable_2 METHOD jm2(l_midletActivity, l_progressCanvas)
   METHOD run_0()
ENDCLASS

CREATE CLASS DismissTitleProgressBarRunnable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DismissTitleProgressBarRunnable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DismissTitleProgressBarRunnable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DismissTitleProgressBarRunnable_jstatics
   RETURN Self

METHOD jm1() CLASS DismissTitleProgressBarRunnable
   DismissTitleProgressBarRunnable_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_ZOOM_OUT_AND_IN := { TransistionTypes_jcls():getInstance_0():f_ZOOM_OUT, TransistionTypes_jcls():getInstance_0():f_ZOOM_IN }
   RETURN Self

    
METHOD jm2(l_midletActivity, l_progressCanvas) CLASS DismissTitleProgressBarRunnable
        ::ProgressRunnable:jinit_ProgressRunnable_2( l_midletActivity, l_progressCanvas )
        ::initFields_DismissTitleProgressBarRunnable()
   RETURN Self

    
METHOD run_0() CLASS DismissTitleProgressBarRunnable
   LOCAL jvcN79541, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_midletActivity:onDismissProgress_1( Self:f_ZOOM_OUT_AND_IN )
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



