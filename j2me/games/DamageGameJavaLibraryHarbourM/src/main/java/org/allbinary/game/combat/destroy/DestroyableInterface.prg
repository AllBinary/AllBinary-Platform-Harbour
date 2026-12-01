// Generated Code Do Not Modify
// package org.allbinary.game.combat.destroy
#include "hbclass.ch"

CREATE CLASS DestroyableInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_DestroyableInterface_0()
   METHOD isDestroyed_0()
ENDCLASS

CREATE CLASS DestroyableInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DestroyableInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DestroyableInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DestroyableInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS DestroyableInterface
   RETURN " NamedInterface " + ::JObject:jifaces()

METHOD jinit_DestroyableInterface_0() CLASS DestroyableInterface
   RETURN Self

    
METHOD isDestroyed_0() CLASS DestroyableInterface
   Break( JR_AbstractMethod( "isDestroyed" ) )
   RETURN NIL



