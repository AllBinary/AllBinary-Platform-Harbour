// Generated Code Do Not Modify
// package org.allbinary.game.score
#include "hbclass.ch"

CREATE CLASS HighScoreCommandsFactory INHERIT HighScoreCommandsBaseFactory
   METHOD initFields_HighScoreCommandsFactory()
   METHOD jinit_HighScoreCommandsFactory_0()
ENDCLASS

CREATE CLASS HighScoreCommandsFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION HighScoreCommandsFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HighScoreCommandsFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HighScoreCommandsFactory_jstatics
    ::f_instance := HighScoreCommandsFactory():jinit_HighScoreCommandsFactory_0()
   RETURN Self

METHOD initFields_HighScoreCommandsFactory() CLASS HighScoreCommandsFactory
   HighScoreCommandsFactory_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS HighScoreCommandsFactory_jstatics
        RETURN HighScoreCommandsFactory_jcls():f_instance

    
METHOD jinit_HighScoreCommandsFactory_0() CLASS HighScoreCommandsFactory
        ::HighScoreCommandsBaseFactory:jinit_HighScoreCommandsBaseFactory_1( { HighScoreCommands_jcls():getInstance_0():f_PERSONAL, HighScoreCommands_jcls():getInstance_0():f_WORLD } )
        ::initFields_HighScoreCommandsFactory()
   RETURN Self



