// Generated Code Do Not Modify
// package org.allbinary.game.health
#include "hbclass.ch"

CREATE CLASS Health INHERIT JObject
   VAR f_health INIT 0
   VAR f_maxHealth INIT 0
   VAR f_healthListenerInterface
   METHOD initFields_Health()
   METHOD jifaces()
   METHOD jinit_Health_1(l_maxHealth)
   METHOD heal_1(l_ahealth)
   METHOD healMax_0()
   METHOD isDamaged_0()
   METHOD damage_1(l_ahealth)
   METHOD isAlive_0()
   METHOD getMaxHealth_0()
   METHOD setMaxHealth_1(l_maxHealth)
   METHOD setHealth_1(l_health)
   METHOD getHealth_0()
   METHOD addListener_1(l_healthGraphic)
   METHOD toString_0()
ENDCLASS

CREATE CLASS Health_jstatics
   VAR f_NULL_HEALTH
   VAR f_NAME INIT e"Health Resource"
   VAR f_HEALTH_LABEL INIT e"Health: "
   VAR f_MAX_HEALTH_LABEL INIT e" Max: "
   METHOD jclinit()
ENDCLASS

FUNCTION Health_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Health_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Health_jstatics
    ::f_NULL_HEALTH := Health():jinit_Health_1( 0 )
   RETURN Self

METHOD initFields_Health() CLASS Health
   Health_jcls()
    ::f_healthListenerInterface := NullHealthListener_jcls():f_NULL_HEALTH_LISTENER
   RETURN Self

METHOD jifaces() CLASS Health
   RETURN " HealthInterface " + ::JObject:jifaces()

    
METHOD jinit_Health_1(l_maxHealth) CLASS Health
   ::JObject:jinit_JObject_0()
   ::initFields_Health()
        ::setMaxHealth_1( l_maxHealth )
        ::setHealth_1( l_maxHealth )
   RETURN Self

    
METHOD heal_1(l_ahealth) CLASS Health
   LOCAL l_newHealth
        l_newHealth := JR_I32( ::getHealth_0() + l_ahealth )
        IF ( l_newHealth > ::getMaxHealth_0() )
            ::setHealth_1( ::getMaxHealth_0() )
        ELSE
            ::setHealth_1( l_newHealth )
        ENDIF
    RETURN NIL

    
METHOD healMax_0() CLASS Health
        ::setHealth_1( ::getMaxHealth_0() )
    RETURN NIL

    
METHOD isDamaged_0() CLASS Health
        IF ( ::getHealth_0() != ::getMaxHealth_0() )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD damage_1(l_ahealth) CLASS Health
   LOCAL l_stringBuffer, l_health
        IF ( l_ahealth < 0 )
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( e"******* Trying to heal when damaging. Damage: " )
            l_stringBuffer:appendint_1( l_ahealth )
            l_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_SPACE )
            l_stringBuffer:append_1( ::toString_0() )
            ForcedLogUtil_jcls():log_2( l_stringBuffer:toString_0(), Self )
            RETURN NIL
        ENDIF
        l_health := JR_I32( ::getHealth_0() - l_ahealth )
        ::setHealth_1( l_health )
    RETURN NIL

    
METHOD isAlive_0() CLASS Health
        IF ( ::getHealth_0() <= 0 )
            RETURN .F.
        ELSE
            RETURN .T.
        ENDIF
    RETURN NIL

    
METHOD getMaxHealth_0() CLASS Health
        RETURN Self:f_maxHealth

    
METHOD setMaxHealth_1(l_maxHealth) CLASS Health
        Self:f_maxHealth := l_maxHealth
    RETURN NIL

    
METHOD setHealth_1(l_health) CLASS Health
        IF ( l_health > ::getMaxHealth_0() )
            Self:f_health := ::getMaxHealth_0()
        ELSEIF ( l_health < 0 )
            Self:f_health := 0
        ELSE
            Self:f_health := l_health
        ENDIF
        IF ( Self:f_healthListenerInterface != NIL )
            Self:f_healthListenerInterface:onHealthChange_0()
        ENDIF
    RETURN NIL

    
METHOD getHealth_0() CLASS Health
        RETURN Self:f_health

    
METHOD addListener_1(l_healthGraphic) CLASS Health
        Self:f_healthListenerInterface := l_healthGraphic
    RETURN NIL

    
METHOD toString_0() CLASS Health
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Health_jcls():f_HEALTH_LABEL )
        l_stringBuffer:appendint_1( Self:f_health )
        l_stringBuffer:append_1( Health_jcls():f_MAX_HEALTH_LABEL )
        l_stringBuffer:appendint_1( Self:f_maxHealth )
        RETURN l_stringBuffer:toString_0()



