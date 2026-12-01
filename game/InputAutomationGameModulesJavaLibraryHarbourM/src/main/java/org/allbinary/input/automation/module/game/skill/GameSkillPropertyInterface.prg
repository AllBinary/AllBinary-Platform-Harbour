// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.game.skill
#include "hbclass.ch"

CREATE CLASS GameSkillPropertyInterface INHERIT JObject
   METHOD jinit_GameSkillPropertyInterface_0()
   METHOD getName_0()
   METHOD getValue_0()
ENDCLASS

CREATE CLASS GameSkillPropertyInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameSkillPropertyInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameSkillPropertyInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameSkillPropertyInterface_jstatics
   RETURN Self

METHOD jinit_GameSkillPropertyInterface_0() CLASS GameSkillPropertyInterface
   RETURN Self

    
METHOD getName_0() CLASS GameSkillPropertyInterface
   Break( JR_AbstractMethod( "getName" ) )
   RETURN NIL

    
METHOD getValue_0() CLASS GameSkillPropertyInterface
   Break( JR_AbstractMethod( "getValue" ) )
   RETURN NIL



