// Generated Code Do Not Modify
// package org.allbinary.graphics.canvas.transition.progress
#include "hbclass.ch"

CREATE CLASS TitleProgressBarPortionSetProgressRunnable INHERIT ProgressRunnable
   VAR f_logUtil
   MESSAGE initFields_TitleProgressBarPorti_1bdad480c4 METHOD jm1()
   MESSAGE jinit_TitleProgressBarPortionSet_698a5b60b0 METHOD jm2(l_midletActivity, l_progressCanvas)
   METHOD run_0()
ENDCLASS

CREATE CLASS TitleProgressBarPortionSetProgressRunnable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TitleProgressBarPortionSetProgressRunnable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TitleProgressBarPortionSetProgressRunnable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TitleProgressBarPortionSetProgressRunnable_jstatics
   RETURN Self

METHOD jm1() CLASS TitleProgressBarPortionSetProgressRunnable
   TitleProgressBarPortionSetProgressRunnable_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2(l_midletActivity, l_progressCanvas) CLASS TitleProgressBarPortionSetProgressRunnable
        ::ProgressRunnable:jinit_ProgressRunnable_2( l_midletActivity, l_progressCanvas )
        ::initFields_TitleProgressBarPorti_1bdad480c4()
   RETURN Self

    
METHOD run_0() CLASS TitleProgressBarPortionSetProgressRunnable
   LOCAL l_progressCanvas, jvcN80442, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_progressCanvas := Self:f_progressCanvas
            Self:f_midletActivity:onSetProgress_2( JR_D2I( (JR_F32( Self:f_progressCanvas:getValue_0() + JR_F32( JR_FDiv( Self:f_progressCanvas:getMaxValue_0(), JR_F32( l_progressCanvas:getPortion_0() ) ) ) )) ), Self:f_progressCanvas:getText_0() )
        RECOVER USING jvcN80442
            IF ValType( jvcN80442 ) != "C"
                jvcN80442 := JR_Caught( jvcN80442 )
                IF JR_InstanceOf( jvcN80442, "Exception" )
                l_e := jvcN80442
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_RUN, l_e )
                ELSE
                    Break( jvcN80442 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



