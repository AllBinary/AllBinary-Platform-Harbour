// Generated Code Do Not Modify
// package org.allbinary.game.rts.technology
#include "hbclass.ch"

CREATE CLASS HealthTechnology INHERIT JObject
   VAR f_level INIT 0
   VAR f_maxLevel INIT 0
   METHOD initFields_HealthTechnology()
   METHOD jifaces()
   METHOD jinit_HealthTechnology_1(l_maxLevel)
   METHOD isCompleted_0()
   METHOD getPercentComplete_0()
   METHOD getLevel_0()
   METHOD getMaxLevel_0()
   METHOD getCost_0()
   METHOD downgrade_0()
   METHOD getDowngradeCost_0()
   METHOD isDowngradeable_0()
   METHOD getUpgradeCost_0()
   METHOD isUpgradeable_0()
   METHOD upgrade_0()
   METHOD isSelfUpgradeable_0()
ENDCLASS

CREATE CLASS HealthTechnology_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HealthTechnology_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HealthTechnology_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HealthTechnology_jstatics
   RETURN Self

METHOD initFields_HealthTechnology() CLASS HealthTechnology
   HealthTechnology_jcls()
   RETURN Self

METHOD jifaces() CLASS HealthTechnology
   RETURN " RTSInterface " + ::JObject:jifaces()

    
METHOD jinit_HealthTechnology_1(l_maxLevel) CLASS HealthTechnology
   ::JObject:jinit_JObject_0()
   ::initFields_HealthTechnology()
        Self:f_maxLevel := l_maxLevel
   RETURN Self

    
METHOD isCompleted_0() CLASS HealthTechnology
        RETURN .F.

    
METHOD getPercentComplete_0() CLASS HealthTechnology
        RETURN 0

    
METHOD getLevel_0() CLASS HealthTechnology
        RETURN Self:f_level

    
METHOD getMaxLevel_0() CLASS HealthTechnology
        RETURN Self:f_maxLevel

    
METHOD getCost_0() CLASS HealthTechnology
        RETURN 0

    
METHOD downgrade_0() CLASS HealthTechnology
    RETURN NIL

    
METHOD getDowngradeCost_0() CLASS HealthTechnology
        RETURN 0

    
METHOD isDowngradeable_0() CLASS HealthTechnology
        RETURN .F.

    
METHOD getUpgradeCost_0() CLASS HealthTechnology
        RETURN JR_I32( (JR_I32( ::getLevel_0() * ::getLevel_0() )) * 1000 )

    
METHOD isUpgradeable_0() CLASS HealthTechnology
        IF ( ::getLevel_0() < ::getMaxLevel_0() )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD upgrade_0() CLASS HealthTechnology
   LOCAL l_unitTechnologySingletonFactory
        Self:f_level++
        l_unitTechnologySingletonFactory := UnitTechnologySingletonFactory_jcls():getInstance_0()
        l_unitTechnologySingletonFactory:setHealth_1( JR_I32( l_unitTechnologySingletonFactory:getHealth_0() + (JR_I32( ::getLevel_0() * 100 )) ) )
    RETURN NIL

    
METHOD isSelfUpgradeable_0() CLASS HealthTechnology
        RETURN .F.



