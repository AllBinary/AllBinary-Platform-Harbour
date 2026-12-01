// Generated Code Do Not Modify
// package org.allbinary.graphics.canvas.transition.progress
#include "hbclass.ch"

CREATE CLASS TitleProgressBarSetProgressRunnable INHERIT ProgressRunnable
   VAR f_logUtil
   MESSAGE initFields_TitleProgressBarSetPr_d6750ebe8d METHOD jm1()
   MESSAGE jinit_TitleProgressBarSetProgressRunnable_2 METHOD jm2(l_midletActivity, l_progressCanvas)
   METHOD run_0()
ENDCLASS

CREATE CLASS TitleProgressBarSetProgressRunnable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TitleProgressBarSetProgressRunnable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TitleProgressBarSetProgressRunnable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TitleProgressBarSetProgressRunnable_jstatics
   RETURN Self

METHOD jm1() CLASS TitleProgressBarSetProgressRunnable
   TitleProgressBarSetProgressRunnable_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2(l_midletActivity, l_progressCanvas) CLASS TitleProgressBarSetProgressRunnable
        ::ProgressRunnable:jinit_ProgressRunnable_2( l_midletActivity, l_progressCanvas )
        ::initFields_TitleProgressBarSetPr_d6750ebe8d()
   RETURN Self

    
METHOD run_0() CLASS TitleProgressBarSetProgressRunnable
   LOCAL jvcN79352, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_midletActivity:onSetProgress_2( JR_D2I( Self:f_progressCanvas:getValue_0() ), Self:f_progressCanvas:getText_0() )
        RECOVER USING jvcN79352
            IF ValType( jvcN79352 ) != "C"
                jvcN79352 := JR_Caught( jvcN79352 )
                IF JR_InstanceOf( jvcN79352, "Exception" )
                l_e := jvcN79352
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_RUN, l_e )
                ELSE
                    Break( jvcN79352 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



