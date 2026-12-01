// Generated Code Do Not Modify
// package org.allbinary.game.ag.life
#include "hbclass.ch"

CREATE CLASS LifeInterface INHERIT JObject
   METHOD jinit_LifeInterface_0()
   METHOD get_0()
   METHOD set_1(l_lives)
   METHOD reset_0()
   METHOD add_1(l_lives)
   METHOD deaths_1(l_lives)
   METHOD getMaxlives_0()
   METHOD isAlive_0()
ENDCLASS

CREATE CLASS LifeInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LifeInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LifeInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LifeInterface_jstatics
   RETURN Self

METHOD jinit_LifeInterface_0() CLASS LifeInterface
   RETURN Self

    
METHOD get_0() CLASS LifeInterface
   Break( JR_AbstractMethod( "get" ) )
   RETURN NIL

    
METHOD set_1(l_lives) CLASS LifeInterface
   Break( JR_AbstractMethod( "set" ) )
   RETURN NIL

    
METHOD reset_0() CLASS LifeInterface
   Break( JR_AbstractMethod( "reset" ) )
   RETURN NIL

    
METHOD add_1(l_lives) CLASS LifeInterface
   Break( JR_AbstractMethod( "add" ) )
   RETURN NIL

    
METHOD deaths_1(l_lives) CLASS LifeInterface
   Break( JR_AbstractMethod( "deaths" ) )
   RETURN NIL

    
METHOD getMaxlives_0() CLASS LifeInterface
   Break( JR_AbstractMethod( "getMaxlives" ) )
   RETURN NIL

    
METHOD isAlive_0() CLASS LifeInterface
   Break( JR_AbstractMethod( "isAlive" ) )
   RETURN NIL



