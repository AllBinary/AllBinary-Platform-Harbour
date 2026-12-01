// Generated Code Do Not Modify
// package org.allbinary.game.ag.life
#include "hbclass.ch"

CREATE CLASS LifeVisitorInterface INHERIT JObject
   METHOD jinit_LifeVisitorInterface_0()
   METHOD visit_1(l_lifeInterface)
ENDCLASS

CREATE CLASS LifeVisitorInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LifeVisitorInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LifeVisitorInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LifeVisitorInterface_jstatics
   RETURN Self

METHOD jinit_LifeVisitorInterface_0() CLASS LifeVisitorInterface
   RETURN Self

    
METHOD visit_1(l_lifeInterface) CLASS LifeVisitorInterface
   Break( JR_AbstractMethod( "visit" ) )
   RETURN NIL



