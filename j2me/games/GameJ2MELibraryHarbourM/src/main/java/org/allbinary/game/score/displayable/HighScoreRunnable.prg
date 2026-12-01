// Generated Code Do Not Modify
// package org.allbinary.game.score.displayable
#include "hbclass.ch"

CREATE CLASS HighScoreRunnable INHERIT ARunnable
   VAR f_highScoresCanvas
   METHOD initFields_HighScoreRunnable()
   METHOD jinit_HighScoreRunnable_1(l_highScoresCanvas)
   METHOD run_0()
ENDCLASS

CREATE CLASS HighScoreRunnable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HighScoreRunnable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HighScoreRunnable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HighScoreRunnable_jstatics
   RETURN Self

METHOD initFields_HighScoreRunnable() CLASS HighScoreRunnable
   HighScoreRunnable_jcls()
   RETURN Self

    
METHOD jinit_HighScoreRunnable_1(l_highScoresCanvas) CLASS HighScoreRunnable
   ::ARunnable:jinit_ARunnable_0()
   ::initFields_HighScoreRunnable()
        Self:f_highScoresCanvas := l_highScoresCanvas
   RETURN Self

    
METHOD run_0() CLASS HighScoreRunnable
   LOCAL l_commonStrings, l_logUtil, l_highScoresCanvas, l_isHTML, l_stringMaker, l_systemWrapper, l_currentTimeMillis, jvcN78822, l_e
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        l_logUtil := LogUtil_jcls():getInstance_0()
        l_highScoresCanvas := Self:f_highScoresCanvas
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_isHTML := J2MEUtil_jcls():isHTML_0()
            IF ( ! l_isHTML )
                DO WHILE ( ! l_highScoresCanvas:f_hasPainted )
                ENDDO
                l_highScoresCanvas:f_hasPainted := .F.
            ENDIF
            l_stringMaker := StringMaker():jinit_StringMaker_0()
            l_systemWrapper := ABSystemWrapper_jcls():getInstance_0()
            l_currentTimeMillis := l_systemWrapper:currentTimeMillis_0()
            l_logUtil:putF_3( l_stringMaker:append_1( e"HighScoresCanvas - Request repaint to be sure: " ):appendlong_1( l_currentTimeMillis ):toString_0(), Self, l_commonStrings:f_RUN )
            l_highScoresCanvas:f_repaintBehavior:onChangeRepaint_1( l_highScoresCanvas )
            IF ( ! l_isHTML )
                DO WHILE ( ! l_highScoresCanvas:f_hasPainted )
                ENDDO
            ENDIF
            l_stringMaker:delete_2( 0, l_stringMaker:length_0() )
            l_logUtil:putF_3( l_stringMaker:append_1( e"HighScoresCanvas - Now that the canvas has completed repaint go ahead and fetch the scores: " ):appendlong_1( l_currentTimeMillis ):toString_0(), Self, l_commonStrings:f_RUN )
            l_highScoresCanvas:executeUpdate_0()
        RECOVER USING jvcN78822
            IF ValType( jvcN78822 ) != "C"
                jvcN78822 := JR_Caught( jvcN78822 )
                IF JR_InstanceOf( jvcN78822, "Exception" )
                l_e := jvcN78822
            l_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_RUN, l_e )
                ELSE
                    Break( jvcN78822 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



