// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.game
#include "hbclass.ch"

CREATE CLASS HitPointGameObjectInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_HitPointGameObjectInterface_0()
   METHOD isMoreThan_1(l_aFloat)
   METHOD isCloseDeath_0()
   METHOD isDamaged_0()
ENDCLASS

CREATE CLASS HitPointGameObjectInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HitPointGameObjectInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HitPointGameObjectInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HitPointGameObjectInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS HitPointGameObjectInterface
   RETURN " MeteredGameObjectInterface " + ::JObject:jifaces()

METHOD jinit_HitPointGameObjectInterface_0() CLASS HitPointGameObjectInterface
   RETURN Self

    
METHOD isMoreThan_1(l_aFloat) CLASS HitPointGameObjectInterface
   Break( JR_AbstractMethod( "isMoreThan" ) )
   RETURN NIL

    
METHOD isCloseDeath_0() CLASS HitPointGameObjectInterface
   Break( JR_AbstractMethod( "isCloseDeath" ) )
   RETURN NIL

    
METHOD isDamaged_0() CLASS HitPointGameObjectInterface
   Break( JR_AbstractMethod( "isDamaged" ) )
   RETURN NIL



