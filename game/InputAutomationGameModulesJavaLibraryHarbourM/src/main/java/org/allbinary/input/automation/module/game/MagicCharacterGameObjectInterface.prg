// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.game
#include "hbclass.ch"

CREATE CLASS MagicCharacterGameObjectInterface INHERIT JObject
   MESSAGE jinit_MagicCharacterGameObjectInterface_0 METHOD jm1()
   MESSAGE getHitPointGameObjectInterface_0 METHOD jm2()
   METHOD getMagicGameObjectInterface_0()
ENDCLASS

CREATE CLASS MagicCharacterGameObjectInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MagicCharacterGameObjectInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MagicCharacterGameObjectInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MagicCharacterGameObjectInterface_jstatics
   RETURN Self

METHOD jm1() CLASS MagicCharacterGameObjectInterface
   RETURN Self

    
METHOD jm2() CLASS MagicCharacterGameObjectInterface
   Break( JR_AbstractMethod( "getHitPointGameObjectInterface" ) )
   RETURN NIL

    
METHOD getMagicGameObjectInterface_0() CLASS MagicCharacterGameObjectInterface
   Break( JR_AbstractMethod( "getMagicGameObjectInterface" ) )
   RETURN NIL



