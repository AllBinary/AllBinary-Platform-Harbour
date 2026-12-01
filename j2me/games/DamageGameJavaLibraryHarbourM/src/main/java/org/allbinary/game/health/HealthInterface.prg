// Generated Code Do Not Modify
// package org.allbinary.game.health
#include "hbclass.ch"

CREATE CLASS HealthInterface INHERIT JObject
   METHOD jinit_HealthInterface_0()
   METHOD isAlive_0()
   METHOD damage_1(l_ahealth)
   METHOD heal_1(l_ahealth)
   METHOD healMax_0()
   METHOD getMaxHealth_0()
   METHOD setMaxHealth_1(l_maxHealth)
   METHOD getHealth_0()
   METHOD addListener_1(l_healthListenerInterface)
ENDCLASS

CREATE CLASS HealthInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HealthInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HealthInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HealthInterface_jstatics
   RETURN Self

METHOD jinit_HealthInterface_0() CLASS HealthInterface
   RETURN Self

    
METHOD isAlive_0() CLASS HealthInterface
   Break( JR_AbstractMethod( "isAlive" ) )
   RETURN NIL

    
METHOD damage_1(l_ahealth) CLASS HealthInterface
   Break( JR_AbstractMethod( "damage" ) )
   RETURN NIL

    
METHOD heal_1(l_ahealth) CLASS HealthInterface
   Break( JR_AbstractMethod( "heal" ) )
   RETURN NIL

    
METHOD healMax_0() CLASS HealthInterface
   Break( JR_AbstractMethod( "healMax" ) )
   RETURN NIL

    
METHOD getMaxHealth_0() CLASS HealthInterface
   Break( JR_AbstractMethod( "getMaxHealth" ) )
   RETURN NIL

    
METHOD setMaxHealth_1(l_maxHealth) CLASS HealthInterface
   Break( JR_AbstractMethod( "setMaxHealth" ) )
   RETURN NIL

    
METHOD getHealth_0() CLASS HealthInterface
   Break( JR_AbstractMethod( "getHealth" ) )
   RETURN NIL

    
METHOD addListener_1(l_healthListenerInterface) CLASS HealthInterface
   Break( JR_AbstractMethod( "addListener" ) )
   RETURN NIL



