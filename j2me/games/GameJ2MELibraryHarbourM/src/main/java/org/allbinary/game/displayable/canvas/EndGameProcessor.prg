// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS EndGameProcessor INHERIT Processor
   VAR f_gameStateFactory
   VAR f_gameCanvas
   VAR f_WAIT INIT 0
   METHOD initFields_EndGameProcessor()
   METHOD jinit_EndGameProcessor_1(l_gameCanvas)
   METHOD process_0()
ENDCLASS

CREATE CLASS EndGameProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION EndGameProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := EndGameProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS EndGameProcessor_jstatics
   RETURN Self

METHOD initFields_EndGameProcessor() CLASS EndGameProcessor
   EndGameProcessor_jcls()
    ::f_gameStateFactory := GameStateFactory_jcls():getInstance_0()
    ::f_WAIT := 5000
   RETURN Self

    
METHOD jinit_EndGameProcessor_1(l_gameCanvas) CLASS EndGameProcessor
   ::Processor:jinit_Processor_0()
   ::initFields_EndGameProcessor()
        Self:f_gameCanvas := l_gameCanvas
   RETURN Self

    
METHOD process_0() CLASS EndGameProcessor
   LOCAL l_highScoresBase, l_highScores
        IF Self:f_gameCanvas:isHighScoreSubmitted_0()
            IF Self:f_gameCanvas:getGameStateTimeHelper_0():isElapsedTNT_1( Self:f_WAIT )
                IF ( JR_Eq( Self:f_gameCanvas:getGameState_0(), Self:f_gameStateFactory:f_SHOW_END_RESULT_GAME_STATE ) )
                    l_highScoresBase := Self:f_gameCanvas:f_highScoresHelper
                    l_highScores := l_highScoresBase:getSelectedHighScores_0()
                    IF ( ! JR_Eq( l_highScores, NullHighScoresSingletonFactory_jcls():getInstance_0() ) )
                        l_highScoresBase:selectHighScores_0()
                        Self:f_gameCanvas:getRealHighScoresPaintable_0():setHighScores_1( l_highScores )
                        Self:f_gameCanvas:setGameState_1( Self:f_gameStateFactory:f_SHOW_HIGH_SCORE_GAME_STATE )
                        Self:f_gameCanvas:setHighScoresPaintable_1( Self:f_gameCanvas:getRealHighScoresPaintable_0() )
                    ENDIF
                ELSEIF ( JR_Eq( Self:f_gameCanvas:getGameState_0(), Self:f_gameStateFactory:f_SHOW_HIGH_SCORE_GAME_STATE ) )
                    Self:f_gameCanvas:setGameState_1( Self:f_gameStateFactory:f_SHOW_END_RESULT_GAME_STATE )
                    Self:f_gameCanvas:setHighScoresPaintable_1( NullPaintable_jcls():getInstance_0() )
                ENDIF
            ENDIF
        ENDIF
    RETURN NIL



