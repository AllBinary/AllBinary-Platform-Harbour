// Generated Code Do Not Modify
// package org.allbinary.game.score
#include "hbclass.ch"

CREATE CLASS HighScore INHERIT JObject
   VAR f_id INIT 0
   VAR f_name
   VAR f_gameInfo
   VAR f_score INIT 0
   VAR f_scoreString
   METHOD initFields_HighScore()
   METHOD jinit_HighScore_4(l_id, l_name, l_gameInfo, l_score)
   METHOD getId_0()
   METHOD getName_0()
   METHOD getScore_0()
   METHOD getAsBytes_0()
   METHOD getGameInfo_0()
   METHOD getScoreString_0()
   METHOD setName_1(l_name)
   METHOD toString_0()
ENDCLASS

CREATE CLASS HighScore_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HighScore_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HighScore_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HighScore_jstatics
   RETURN Self

METHOD initFields_HighScore() CLASS HighScore
   HighScore_jcls()
   RETURN Self

    
METHOD jinit_HighScore_4(l_id, l_name, l_gameInfo, l_score) CLASS HighScore
   ::JObject:jinit_JObject_0()
   ::initFields_HighScore()
        Self:f_id := l_id
        Self:f_name := l_name
        Self:f_gameInfo := l_gameInfo
        Self:f_score := l_score
        Self:f_scoreString := Long_jcls():toString_1( Self:f_score )
   RETURN Self

    
METHOD getId_0() CLASS HighScore
        RETURN Self:f_id

    
METHOD getName_0() CLASS HighScore
        RETURN Self:f_name

    
METHOD getScore_0() CLASS HighScore
        RETURN Self:f_score

    
METHOD getAsBytes_0() CLASS HighScore
   LOCAL l_byteArrayOutputStream, l_outputStream
        l_byteArrayOutputStream := ByteArrayOutputStream():jinit_ByteArrayOutputStream_0()
        l_outputStream := DataOutputStream():jinit_DataOutputStream_1( l_byteArrayOutputStream )
        l_outputStream:writeUTF_1( ::getName_0() )
        l_outputStream:writeLong_1( ::getScore_0() )
        RETURN l_byteArrayOutputStream:toByteArray_0()

    
METHOD getGameInfo_0() CLASS HighScore
        RETURN Self:f_gameInfo

    
METHOD getScoreString_0() CLASS HighScore
        RETURN Self:f_scoreString

    
METHOD setName_1(l_name) CLASS HighScore
        Self:f_name := l_name
    RETURN NIL

    
METHOD toString_0() CLASS HighScore
   LOCAL l_commonSeps
        l_commonSeps := CommonSeps_jcls():getInstance_0()
        RETURN StringMaker():jinit_StringMaker_0():append_1( Self:f_name ):append_1( l_commonSeps:f_COLON ):appendlong_1( Self:f_score ):append_1( l_commonSeps:f_FORWARD_SLASH ):append_1( Self:f_scoreString ):toString_0()



