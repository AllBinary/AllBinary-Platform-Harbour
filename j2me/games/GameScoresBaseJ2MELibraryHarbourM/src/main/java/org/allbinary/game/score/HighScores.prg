// Generated Code Do Not Modify
// package org.allbinary.game.score
#include "hbclass.ch"

CREATE CLASS HighScores INHERIT JObject
   VAR f_orderedHighScoresList
   VAR f_name
   VAR f_heading
   VAR f_columnOneHeading
   VAR f_columnTwoHeading
   METHOD initFields_HighScores()
   METHOD jifaces()
   METHOD jinit_HighScores_3(l_name, l_heading, l_columnTwoHeading)
   METHOD setList_1(l_orderedHighScoresList)
   METHOD getList_0()
   METHOD getName_0()
   METHOD getTotal_0()
   METHOD addHighScore_1(l_newHighScore)
   METHOD getHeading_0()
   METHOD getColumnOneHeading_0()
   METHOD getColumnTwoHeading_0()
   METHOD isBestScore_1(l_newHighScore)
   METHOD toString_0()
ENDCLASS

CREATE CLASS HighScores_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HighScores_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HighScores_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HighScores_jstatics
   RETURN Self

METHOD initFields_HighScores() CLASS HighScores
   HighScores_jcls()
    ::f_orderedHighScoresList := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_columnOneHeading := e"Name"
   RETURN Self

METHOD jifaces() CLASS HighScores
   RETURN " HighScoresInterface " + ::JObject:jifaces()

    
METHOD jinit_HighScores_3(l_name, l_heading, l_columnTwoHeading) CLASS HighScores
   ::JObject:jinit_JObject_0()
   ::initFields_HighScores()
        Self:f_name := l_name
        Self:f_heading := l_heading
        Self:f_columnTwoHeading := l_columnTwoHeading
   RETURN Self

    
METHOD setList_1(l_orderedHighScoresList) CLASS HighScores
        Self:f_orderedHighScoresList := l_orderedHighScoresList
    RETURN NIL

    
METHOD getList_0() CLASS HighScores
        RETURN Self:f_orderedHighScoresList

    
METHOD getName_0() CLASS HighScores
        RETURN Self:f_name

    
METHOD getTotal_0() CLASS HighScores
        RETURN ::getList_0():size_0()

    
METHOD addHighScore_1(l_newHighScore) CLASS HighScores
        Self:f_orderedHighScoresList:add_1( l_newHighScore )
    RETURN NIL

    
METHOD getHeading_0() CLASS HighScores
        RETURN Self:f_heading

    
METHOD getColumnOneHeading_0() CLASS HighScores
        RETURN Self:f_columnOneHeading

    
METHOD getColumnTwoHeading_0() CLASS HighScores
        RETURN Self:f_columnTwoHeading

    
METHOD isBestScore_1(l_newHighScore) CLASS HighScores
        RETURN .F.

    
METHOD toString_0() CLASS HighScores
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"HighScores: " )
        l_stringBuffer:append_1( Self:f_heading )
        l_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_SPACE )
        l_stringBuffer:append_1( CommonLabels_jcls():getInstance_0():f_TOTAL_LABEL )
        l_stringBuffer:appendint_1( Self:f_orderedHighScoresList:size_0() )
        RETURN l_stringBuffer:toString_0()



