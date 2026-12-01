// Generated Code Do Not Modify
// package org.allbinary.game.score
#include "hbclass.ch"

CREATE CLASS HighScoresHelper2 INHERIT HighScoresHelperBase
   VAR f_circularIndexUtil
   VAR f_selectedHighScores
   METHOD initFields_HighScoresHelper2()
   METHOD jinit_HighScoresHelper2_0()
   METHOD setSelectedHighScores_1(l_selectedHighScores)
   METHOD getSelectedHighScores_0()
   METHOD setHighScoresArray_1(l_highScoresArrayP)
   METHOD selectHighScores_0()
ENDCLASS

CREATE CLASS HighScoresHelper2_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HighScoresHelper2_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HighScoresHelper2_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HighScoresHelper2_jstatics
   RETURN Self

METHOD initFields_HighScoresHelper2() CLASS HighScoresHelper2
   HighScoresHelper2_jcls()
    ::f_circularIndexUtil := CircularIndexUtil_jcls():createInstanceAt_2( 0, 0 )
    ::f_selectedHighScores := NullHighScoresSingletonFactory_jcls():getInstance_0()
   RETURN Self

METHOD jinit_HighScoresHelper2_0() CLASS HighScoresHelper2
   ::HighScoresHelperBase:jinit_HighScoresHelperBase_0()
   ::initFields_HighScoresHelper2()
   RETURN Self

    
METHOD setSelectedHighScores_1(l_selectedHighScores) CLASS HighScoresHelper2
        Self:f_selectedHighScores := l_selectedHighScores
    RETURN NIL

    
METHOD getSelectedHighScores_0() CLASS HighScoresHelper2
        RETURN Self:f_selectedHighScores

    
METHOD setHighScoresArray_1(l_highScoresArrayP) CLASS HighScoresHelper2
        ::HighScoresHelperBase:setHighScoresArray_1( l_highScoresArrayP )
        Self:f_circularIndexUtil:setSize_1( Len( Self:f_highScoresArrayP ) )
        ::selectHighScores_0()
    RETURN NIL

    
METHOD selectHighScores_0() CLASS HighScoresHelper2
   LOCAL l_highScores, l_index
        IF ( Len( Self:f_highScoresArrayP ) == 0 )
            ::setSelectedHighScores_1( NullHighScoresSingletonFactory_jcls():getInstance_0() )
            RETURN NIL
        ENDIF
        Self:f_circularIndexUtil:next_0()
        l_highScores := Self:f_highScoresArrayP[ Self:f_circularIndexUtil:getIndex_0() + 1 ]
        l_index := 0
        DO WHILE ( ( l_highScores:getTotal_0() < 1 ) .AND. ( l_index < Len( Self:f_highScoresArrayP ) ) )
            l_highScores := Self:f_highScoresArrayP[ Self:f_circularIndexUtil:next_0() + 1 ]
            l_index++
        ENDDO
        ::setSelectedHighScores_1( l_highScores )
    RETURN NIL



