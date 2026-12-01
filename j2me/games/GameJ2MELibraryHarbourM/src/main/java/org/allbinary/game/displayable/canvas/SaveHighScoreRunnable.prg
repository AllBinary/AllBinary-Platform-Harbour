// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS SaveHighScoreRunnable INHERIT JObject
   VAR f_progressCanvas
   VAR f_isLast INIT .F.
   VAR f_textBox
   METHOD initFields_SaveHighScoreRunnable()
   METHOD jifaces()
   METHOD jinit_SaveHighScoreRunnable_2(l_isLast, l_textBox)
   METHOD run_0()
ENDCLASS

CREATE CLASS SaveHighScoreRunnable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SaveHighScoreRunnable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SaveHighScoreRunnable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SaveHighScoreRunnable_jstatics
   RETURN Self

METHOD initFields_SaveHighScoreRunnable() CLASS SaveHighScoreRunnable
   SaveHighScoreRunnable_jcls()
    ::f_progressCanvas := ProgressCanvasFactory_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS SaveHighScoreRunnable
   RETURN " Runnable " + ::JObject:jifaces()

    
METHOD jinit_SaveHighScoreRunnable_2(l_isLast, l_textBox) CLASS SaveHighScoreRunnable
   ::JObject:jinit_JObject_0()
   ::initFields_SaveHighScoreRunnable()
        Self:f_isLast := l_isLast
        Self:f_textBox := l_textBox
   RETURN Self

    
METHOD run_0() CLASS SaveHighScoreRunnable
   LOCAL l_logUtil, jvcN82654, l_e, l_commonStrings
        l_logUtil := LogUtil_jcls():getInstance_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF Self:f_isLast
                Self:f_textBox:submit_0()
            ELSE
                Self:f_textBox:saveHighScore_0()
            ENDIF
        RECOVER USING jvcN82654
            IF ValType( jvcN82654 ) != "C"
                jvcN82654 := JR_Caught( jvcN82654 )
                IF JR_InstanceOf( jvcN82654, "Exception" )
                l_e := jvcN82654
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            l_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, e"run", l_e )
            Self:f_progressCanvas:end_0()
                ELSE
                    Break( jvcN82654 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



