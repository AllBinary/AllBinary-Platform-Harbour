// Generated Code Do Not Modify
// package org.allbinary.game.rts.technology
#include "hbclass.ch"

CREATE CLASS UnitTechnologySingletonFactory INHERIT JObject
   VAR f_damage INIT 0
   VAR f_health INIT 0
   VAR f_reload INIT 0
   VAR f_repair INIT 0
   VAR f_speed INIT 0
   MESSAGE initFields_UnitTechnologySingletonFactory METHOD jm1()
   MESSAGE jinit_UnitTechnologySingletonFactory_0 METHOD jm2()
   METHOD init_0()
   METHOD getDamage_0()
   METHOD setDamage_1(l_damage)
   METHOD getHealth_0()
   METHOD setHealth_1(l_health)
   METHOD getReload_0()
   METHOD setReload_1(l_reload)
   METHOD getRepair_0()
   METHOD setRepair_1(l_repair)
   METHOD getSpeed_0()
   METHOD setSpeed_1(l_speed)
ENDCLASS

CREATE CLASS UnitTechnologySingletonFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION UnitTechnologySingletonFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UnitTechnologySingletonFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UnitTechnologySingletonFactory_jstatics
    ::f_instance := UnitTechnologySingletonFactory():jinit_UnitTechnologySingletonFactory_0()
   RETURN Self

METHOD jm1() CLASS UnitTechnologySingletonFactory
   UnitTechnologySingletonFactory_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS UnitTechnologySingletonFactory_jstatics
        RETURN UnitTechnologySingletonFactory_jcls():f_instance

    
METHOD jm2() CLASS UnitTechnologySingletonFactory
   ::JObject:jinit_JObject_0()
   ::initFields_UnitTechnologySingletonFactory()
   RETURN Self

    
METHOD init_0() CLASS UnitTechnologySingletonFactory
        ::setDamage_1( 0 )
        ::setHealth_1( 0 )
        ::setReload_1( 0 )
        ::setRepair_1( 0 )
        ::setSpeed_1( 0 )
    RETURN NIL

    
METHOD getDamage_0() CLASS UnitTechnologySingletonFactory
        RETURN Self:f_damage

    
METHOD setDamage_1(l_damage) CLASS UnitTechnologySingletonFactory
        Self:f_damage := l_damage
    RETURN NIL

    
METHOD getHealth_0() CLASS UnitTechnologySingletonFactory
        RETURN Self:f_health

    
METHOD setHealth_1(l_health) CLASS UnitTechnologySingletonFactory
        Self:f_health := l_health
    RETURN NIL

    
METHOD getReload_0() CLASS UnitTechnologySingletonFactory
        RETURN Self:f_reload

    
METHOD setReload_1(l_reload) CLASS UnitTechnologySingletonFactory
        Self:f_reload := l_reload
    RETURN NIL

    
METHOD getRepair_0() CLASS UnitTechnologySingletonFactory
        RETURN Self:f_repair

    
METHOD setRepair_1(l_repair) CLASS UnitTechnologySingletonFactory
        Self:f_repair := l_repair
    RETURN NIL

    
METHOD getSpeed_0() CLASS UnitTechnologySingletonFactory
        RETURN Self:f_speed

    
METHOD setSpeed_1(l_speed) CLASS UnitTechnologySingletonFactory
        Self:f_speed := l_speed
    RETURN NIL



