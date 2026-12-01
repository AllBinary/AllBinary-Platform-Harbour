// Generated Code Do Not Modify
// package org.allbinary.game.score
#include "hbclass.ch"

CREATE CLASS HighScoresHelperBase INHERIT JObject
   VAR f_logUtil
   VAR f_highScoresArrayP
   METHOD initFields_HighScoresHelperBase()
   METHOD jifaces()
   METHOD jinit_HighScoresHelperBase_0()
   METHOD setHighScoresArray_1(l_highScoresArrayP)
   METHOD getNextHighScores_0()
   METHOD isAnyHighScores_0()
   METHOD setSelectedHighScores_1(l_selectedHighScores)
   METHOD getSelectedHighScores_0()
   METHOD getHighScoresArray_0()
   METHOD selectHighScores_0()
ENDCLASS

CREATE CLASS HighScoresHelperBase_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HighScoresHelperBase_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HighScoresHelperBase_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HighScoresHelperBase_jstatics
   RETURN Self

METHOD initFields_HighScoresHelperBase() CLASS HighScoresHelperBase
   HighScoresHelperBase_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_highScoresArrayP := LastFetchHighScoresFactory_jcls():getInstance_0():f_highScoresArray
   RETURN Self

METHOD jifaces() CLASS HighScoresHelperBase
   RETURN " HighScoresHelperBaseInterface " + ::JObject:jifaces()

METHOD jinit_HighScoresHelperBase_0() CLASS HighScoresHelperBase
   ::JObject:jinit_JObject_0()
   ::initFields_HighScoresHelperBase()
   RETURN Self

    
METHOD setHighScoresArray_1(l_highScoresArrayP) CLASS HighScoresHelperBase
   LOCAL l_commonStrings
        IF ( l_highScoresArrayP != NIL )
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( l_commonStrings:f_START ):appendint_1( Len( l_highScoresArrayP ) ):toString_0(), Self, e"setHighScoresArray" )
        ELSE
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:putF_3( l_commonStrings:f_START, Self, e"setHighScoresArray" )
        ENDIF
        Self:f_highScoresArrayP := l_highScoresArrayP
    RETURN NIL

    
METHOD getNextHighScores_0() CLASS HighScoresHelperBase
        RETURN NullHighScoresSingletonFactory_jcls():getInstance_0()

    
METHOD isAnyHighScores_0() CLASS HighScoresHelperBase
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD setSelectedHighScores_1(l_selectedHighScores) CLASS HighScoresHelperBase
    RETURN NIL

    
METHOD getSelectedHighScores_0() CLASS HighScoresHelperBase
        RETURN NullHighScoresSingletonFactory_jcls():getInstance_0()

    
METHOD getHighScoresArray_0() CLASS HighScoresHelperBase
        RETURN Self:f_highScoresArrayP

    
METHOD selectHighScores_0() CLASS HighScoresHelperBase
    RETURN NIL



