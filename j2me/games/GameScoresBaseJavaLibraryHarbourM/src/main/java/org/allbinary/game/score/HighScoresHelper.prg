// Generated Code Do Not Modify
// package org.allbinary.game.score
#include "hbclass.ch"

CREATE CLASS HighScoresHelper INHERIT HighScoresHelperBase
   VAR f_circularIndexUtil
   VAR f_lastIndex INIT 0
   METHOD initFields_HighScoresHelper()
   METHOD jinit_HighScoresHelper_0()
   METHOD setHighScoresArray_1(l_highScoresArrayP)
   METHOD getNextHighScores_0()
   METHOD isAnyHighScores_0()
ENDCLASS

CREATE CLASS HighScoresHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HighScoresHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HighScoresHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HighScoresHelper_jstatics
   RETURN Self

METHOD initFields_HighScoresHelper() CLASS HighScoresHelper
   HighScoresHelper_jcls()
    ::f_circularIndexUtil := CircularIndexUtil_jcls():createInstanceAt_2( 0, 0 )
    ::f_lastIndex := JR_I32( - ( 1 ) )
   RETURN Self

METHOD jinit_HighScoresHelper_0() CLASS HighScoresHelper
   ::HighScoresHelperBase:jinit_HighScoresHelperBase_0()
   ::initFields_HighScoresHelper()
   RETURN Self

    
METHOD setHighScoresArray_1(l_highScoresArrayP) CLASS HighScoresHelper
        ::HighScoresHelperBase:setHighScoresArray_1( l_highScoresArrayP )
        Self:f_circularIndexUtil:setSize_1( Len( Self:f_highScoresArrayP ) )
    RETURN NIL

    
METHOD getNextHighScores_0() CLASS HighScoresHelper
   LOCAL l_highScores, l_index
        l_highScores := Self:f_highScoresArrayP[ Self:f_circularIndexUtil:getIndex_0() + 1 ]
        l_index := 0
        DO WHILE ( (( ( l_highScores:getTotal_0() < 1 ) .OR. ( Self:f_lastIndex == Self:f_circularIndexUtil:getIndex_0() ) )) .AND. ( l_index < Len( Self:f_highScoresArrayP ) ) )
            Self:f_circularIndexUtil:next_0()
            l_highScores := Self:f_highScoresArrayP[ Self:f_circularIndexUtil:getIndex_0() + 1 ]
            l_index++
        ENDDO
        Self:f_lastIndex := Self:f_circularIndexUtil:getIndex_0()
        RETURN l_highScores

    
METHOD isAnyHighScores_0() CLASS HighScoresHelper
   LOCAL l_anyScores, l_highScores, l_index, jvforN67272
        IF ( Len( Self:f_highScoresArrayP ) < 1 )
            RETURN .F.
        ENDIF
        l_anyScores := .F.
        l_highScores := NIL
        l_index := JR_I32( Len( Self:f_highScoresArrayP ) - 1 )
        jvforN67272 := .T.
        DO WHILE IIF( jvforN67272, ( jvforN67272 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_highScores := Self:f_highScoresArrayP[ l_index + 1 ]
            IF ( l_highScores:getTotal_0() > 0 )
                l_anyScores := .T.
            ENDIF
        ENDDO
        RETURN l_anyScores



