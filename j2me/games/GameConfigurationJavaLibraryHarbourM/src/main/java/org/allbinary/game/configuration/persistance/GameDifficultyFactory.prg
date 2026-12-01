// Generated Code Do Not Modify
// package org.allbinary.game.configuration.persistance
#include "hbclass.ch"

CREATE CLASS GameDifficultyFactory INHERIT JObject
   VAR f_level INIT 0
   METHOD initFields_GameDifficultyFactory()
   METHOD jinit_GameDifficultyFactory_0()
   METHOD setLevel_1(l_level)
   METHOD getLevel_0()
ENDCLASS

CREATE CLASS GameDifficultyFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GameDifficultyFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameDifficultyFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameDifficultyFactory_jstatics
    ::f_instance := GameDifficultyFactory():jinit_GameDifficultyFactory_0()
   RETURN Self

METHOD initFields_GameDifficultyFactory() CLASS GameDifficultyFactory
   GameDifficultyFactory_jcls()
    ::f_level := 0
   RETURN Self

METHOD jinit_GameDifficultyFactory_0() CLASS GameDifficultyFactory
   ::JObject:jinit_JObject_0()
   ::initFields_GameDifficultyFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS GameDifficultyFactory_jstatics
        RETURN GameDifficultyFactory_jcls():f_instance

    
METHOD setLevel_1(l_level) CLASS GameDifficultyFactory
        Self:f_level := l_level
    RETURN NIL

    
METHOD getLevel_0() CLASS GameDifficultyFactory
        RETURN Self:f_level



