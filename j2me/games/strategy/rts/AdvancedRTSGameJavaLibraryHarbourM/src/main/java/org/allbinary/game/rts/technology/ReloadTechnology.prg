// Generated Code Do Not Modify
// package org.allbinary.game.rts.technology
#include "hbclass.ch"

CREATE CLASS ReloadTechnology INHERIT JObject
   VAR f_level INIT 0
   VAR f_maxLevel INIT 0
   METHOD initFields_ReloadTechnology()
   METHOD jifaces()
   METHOD jinit_ReloadTechnology_1(l_maxLevel)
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

CREATE CLASS ReloadTechnology_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ReloadTechnology_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ReloadTechnology_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ReloadTechnology_jstatics
   RETURN Self

METHOD initFields_ReloadTechnology() CLASS ReloadTechnology
   ReloadTechnology_jcls()
   RETURN Self

METHOD jifaces() CLASS ReloadTechnology
   RETURN " RTSInterface " + ::JObject:jifaces()

    
METHOD jinit_ReloadTechnology_1(l_maxLevel) CLASS ReloadTechnology
   ::JObject:jinit_JObject_0()
   ::initFields_ReloadTechnology()
        Self:f_maxLevel := l_maxLevel
   RETURN Self

    
METHOD isCompleted_0() CLASS ReloadTechnology
        RETURN .F.

    
METHOD getPercentComplete_0() CLASS ReloadTechnology
        RETURN 0

    
METHOD getLevel_0() CLASS ReloadTechnology
        RETURN Self:f_level

    
METHOD getMaxLevel_0() CLASS ReloadTechnology
        RETURN Self:f_maxLevel

    
METHOD getCost_0() CLASS ReloadTechnology
        RETURN 0

    
METHOD downgrade_0() CLASS ReloadTechnology
    RETURN NIL

    
METHOD getDowngradeCost_0() CLASS ReloadTechnology
        RETURN 0

    
METHOD isDowngradeable_0() CLASS ReloadTechnology
        RETURN .F.

    
METHOD getUpgradeCost_0() CLASS ReloadTechnology
        RETURN JR_I32( (JR_I32( ::getLevel_0() * ::getLevel_0() )) * 1000 )

    
METHOD isUpgradeable_0() CLASS ReloadTechnology
        IF ( ::getLevel_0() < ::getMaxLevel_0() )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD upgrade_0() CLASS ReloadTechnology
   LOCAL l_unitTechnologySingletonFactory
        Self:f_level++
        l_unitTechnologySingletonFactory := UnitTechnologySingletonFactory_jcls():getInstance_0()
        l_unitTechnologySingletonFactory:setReload_1( JR_I32( l_unitTechnologySingletonFactory:getReload_0() + (JR_I32( ::getLevel_0() * 10 )) ) )
    RETURN NIL

    
METHOD isSelfUpgradeable_0() CLASS ReloadTechnology
        RETURN .F.



