// Generated Code Do Not Modify
// package org.allbinary.game.score.remote
#include "hbclass.ch"

CREATE CLASS RemoteHighScoresData INHERIT JObject
   VAR f_HIGH_SCORES
   VAR f_CUSTOMER_USER_NAME
   VAR f_DISPLAY_NAME
   VAR f_SCORE
   VAR f_GAME_INFO
   VAR f_GAME_CONFIGURATION
   METHOD initFields_RemoteHighScoresData()
   METHOD jinit_RemoteHighScoresData_0()
ENDCLASS

CREATE CLASS RemoteHighScoresData_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION RemoteHighScoresData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RemoteHighScoresData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RemoteHighScoresData_jstatics
    ::f_SINGLETON := RemoteHighScoresData():jinit_RemoteHighScoresData_0()
   RETURN Self

METHOD initFields_RemoteHighScoresData() CLASS RemoteHighScoresData
   RemoteHighScoresData_jcls()
    ::f_HIGH_SCORES := e"HIGH_SCORES"
    ::f_CUSTOMER_USER_NAME := e"CUSTOMER_USER_NAME"
    ::f_DISPLAY_NAME := e"DISPLAY_NAME"
    ::f_SCORE := e"SCORE"
    ::f_GAME_INFO := e"GAME_INFO"
    ::f_GAME_CONFIGURATION := e"GAME_CONFIGURATION"
   RETURN Self

METHOD jinit_RemoteHighScoresData_0() CLASS RemoteHighScoresData
   ::JObject:jinit_JObject_0()
   ::initFields_RemoteHighScoresData()
   RETURN Self

    
METHOD getInstance_0() CLASS RemoteHighScoresData_jstatics
        RETURN RemoteHighScoresData_jcls():f_SINGLETON



