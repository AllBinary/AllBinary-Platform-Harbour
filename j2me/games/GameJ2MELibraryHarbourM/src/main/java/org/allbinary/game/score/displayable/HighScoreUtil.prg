// Generated Code Do Not Modify
// package org.allbinary.game.score.displayable
#include "hbclass.ch"

CREATE CLASS HighScoreUtil INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_highScoresFactoryInterface
   VAR f_highScoresArray
   VAR f_highScore
   VAR f_abeClientInformation
   VAR f_gameInfo
   VAR f_highScoresHelper
   VAR f_firstTime INIT .F.
   METHOD initFields_HighScoreUtil()
   METHOD jifaces()
   METHOD jinit_HighScoreUtil_7(l_highScoresFactoryInterface, l_highScoresHelper, l_abeClientInformation, l_gameInfo, l_cmdListener, l_name, l_highScore)
   METHOD setHighScoresArray_1(l_highScoresArray)
   METHOD update_1(l_name)
   METHOD saveHighScore_0()
   METHOD submit_1(l_myCanvas)
ENDCLASS

CREATE CLASS HighScoreUtil_jstatics
   VAR f_SUBMIT_TEXTBOX_COMMAND
   METHOD jclinit()
ENDCLASS

FUNCTION HighScoreUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HighScoreUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HighScoreUtil_jstatics
    ::f_SUBMIT_TEXTBOX_COMMAND := Command():jinit_Command_4( e"Submit", StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Command_jcls():f_SCREEN, 1 )
   RETURN Self

METHOD initFields_HighScoreUtil() CLASS HighScoreUtil
   HighScoreUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_firstTime := .T.
   RETURN Self

METHOD jifaces() CLASS HighScoreUtil
   RETURN " HighScoresResultsListener " + ::JObject:jifaces()

    
METHOD jinit_HighScoreUtil_7(l_highScoresFactoryInterface, l_highScoresHelper, l_abeClientInformation, l_gameInfo, l_cmdListener, l_name, l_highScore) CLASS HighScoreUtil
   ::JObject:jinit_JObject_0()
   ::initFields_HighScoreUtil()
        Self:f_highScoresFactoryInterface := l_highScoresFactoryInterface
        Self:f_highScoresHelper := l_highScoresHelper
        Self:f_highScoresArray := Self:f_highScoresHelper:getHighScoresArray_0()
        Self:f_highScore := l_highScore
        Self:f_abeClientInformation := l_abeClientInformation
        Self:f_gameInfo := l_gameInfo
   RETURN Self

    
METHOD setHighScoresArray_1(l_highScoresArray) CLASS HighScoreUtil
        Self:f_highScoresArray := l_highScoresArray
        Self:f_firstTime := .F.
        ::saveHighScore_0()
    RETURN NIL

    
METHOD update_1(l_name) CLASS HighScoreUtil
        HighScoreNamePersistanceSingleton_jcls():getInstance_0():save_3( Self:f_abeClientInformation, Self:f_gameInfo, l_name )
        Self:f_highScore:setName_1( l_name )
    RETURN NIL

    
METHOD saveHighScore_0() CLASS HighScoreUtil
   LOCAL l_size, l_highScores, l_highScoresAsString, l_index, jvforN80088
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_commonStrings:f_START ):append_1( StringUtil_jcls():getInstance_0():toString_1( Self:f_highScore ) ):toString_0(), Self, e"saveHighScore" )
        l_size := Len( Self:f_highScoresArray )
        IF ( Self:f_firstTime .AND. ( l_size == 0 ) )
            Self:f_logUtil:putF_3( e"Games canvas did not give us any HighScores", Self, e"saveHighScore" )
            Self:f_highScoresFactoryInterface:fetchHighScores_2( Self:f_gameInfo, Self )
            RETURN NIL
        ENDIF
        l_highScores := NIL
        l_highScoresAsString := NIL
        l_index := 0
        jvforN80088 := .T.
        DO WHILE IIF( jvforN80088, ( jvforN80088 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_highScores := Self:f_highScoresArray[ l_index + 1 ]
            l_highScores:addHighScore_1( Self:f_highScore )
            l_highScoresAsString := l_highScores:toString_0()
            Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"Added/Adding Score: " ):append_1( l_highScoresAsString ):toString_0(), Self, e"saveHighScore" )
        ENDDO
        Self:f_highScoresHelper:setHighScoresArray_1( Self:f_highScoresArray )
    RETURN NIL

    
METHOD submit_1(l_myCanvas) CLASS HighScoreUtil
   LOCAL l_commandListener
        l_commandListener := l_myCanvas:getCustomCommandListener_0()
        l_commandListener:commandAction_2( HighScoreUtil_jcls():f_SUBMIT_TEXTBOX_COMMAND, l_myCanvas )
    RETURN NIL



