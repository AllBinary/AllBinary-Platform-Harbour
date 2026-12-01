// Generated Code Do Not Modify
// package org.allbinary.game.combat.weapon
#include "hbclass.ch"

CREATE CLASS WeaponProperties INHERIT SimpleWeaponProperties
   VAR f_reloadTime INIT 0
   VAR f_targetingTime INIT 0
   VAR f_speed
   VAR f_MAX INIT 0
   VAR f_ZERO INIT 0
   METHOD initFields_WeaponProperties()
   METHOD jinit_WeaponProperties_5(l_reloadTime, l_targetingTime, l_speed, l_damage, l_dissipation)
   METHOD setReloadTime_1(l_reloadTime)
   METHOD getReloadTime_0()
   METHOD setTargetingTime_1(l_targetingTime)
   METHOD getTargetingTime_0()
   METHOD getSpeed_0()
   METHOD setSpeed_1(l_speed)
   METHOD getDamageI_1(l_range)
   METHOD toStringArray_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS WeaponProperties_jstatics
   VAR f_NULL_WEAPON_PROPERTIES
   VAR f_messageSent INIT .F.
   VAR f_DAMAGE INIT e"Damage: "
   VAR f_RANGE INIT e"Range: "
   VAR f_RELOAD INIT e"Reload: "
   METHOD jclinit()
ENDCLASS

FUNCTION WeaponProperties_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WeaponProperties_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WeaponProperties_jstatics
    ::f_NULL_WEAPON_PROPERTIES := WeaponProperties():jinit_WeaponProperties_5( 0, 0, 0, 0, JR_I16( 0 ) )
   RETURN Self

METHOD initFields_WeaponProperties() CLASS WeaponProperties
   WeaponProperties_jcls()
    ::f_speed := BasicDecimal_jcls():f_ZERO_BIGDECIMAL
    ::f_MAX := 10240
    ::f_ZERO := 0
   RETURN Self

    
METHOD jinit_WeaponProperties_5(l_reloadTime, l_targetingTime, l_speed, l_damage, l_dissipation) CLASS WeaponProperties
   LOCAL l_MESSAGE, l_commonStrings, l_unscaledDamage, l_scaledDissipation, l_value
   ::SimpleWeaponProperties:jinit_SimpleWeaponProperties_0()
   ::initFields_WeaponProperties()
        IF ( ( ( l_speed < Self:f_MAX ) .AND. ( l_speed != 0 ) ) .AND. ( ! WeaponProperties_jcls():f_messageSent ) )
            l_MESSAGE := e"Danger Danger Danger: Speed probably to slow if using 1 degree calculations as velocity for a single axis could be below 1024: "
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            PreLogUtil_jcls():put_3( StringMaker():jinit_StringMaker_0():append_1( l_MESSAGE ):appendlong_1( l_speed ):toString_0(), Self, l_commonStrings:f_CONSTRUCTOR )
            WeaponProperties_jcls():f_messageSent := .T.
        ENDIF
        ::setReloadTime_1( l_reloadTime )
        ::setTargetingTime_1( l_targetingTime )
        ::setDamage_1( l_damage )
        ::setDissipation_1( l_dissipation )
        ::setSpeed_1( BasicDecimal():jinit_BasicDecimal_1( l_speed ) )
        IF ( l_dissipation != Self:f_ZERO )
            l_unscaledDamage := JR_I64( Self:f_speed:getUnscaled_0() * l_damage )
            l_scaledDissipation := JR_I32( l_dissipation * Self:f_speed:getScaledFactorValue_0() )
            l_value := (JR_LDiv( l_unscaledDamage, l_scaledDissipation ))
            ::setRange_1( JR_IDiv( JR_I32( (JR_I64( l_value * 9 )) ), 10 ) )
        ENDIF
   RETURN Self

    
METHOD setReloadTime_1(l_reloadTime) CLASS WeaponProperties
        Self:f_reloadTime := l_reloadTime
    RETURN NIL

    
METHOD getReloadTime_0() CLASS WeaponProperties
        RETURN Self:f_reloadTime

    
METHOD setTargetingTime_1(l_targetingTime) CLASS WeaponProperties
        Self:f_targetingTime := l_targetingTime
    RETURN NIL

    
METHOD getTargetingTime_0() CLASS WeaponProperties
        RETURN Self:f_targetingTime

    
METHOD getSpeed_0() CLASS WeaponProperties
        RETURN Self:f_speed

    
METHOD setSpeed_1(l_speed) CLASS WeaponProperties
        Self:f_speed := l_speed
    RETURN NIL

    
METHOD getDamageI_1(l_range) CLASS WeaponProperties
        RETURN JR_I32( ::getDamage_0() - (JR_IDiv( (JR_I32( ::getDissipation_0() * l_range )), Self:f_speed:getScaled_0() )) )

    
METHOD toStringArray_0() CLASS WeaponProperties
   LOCAL l_index, l_stringArray, l_stringBuffer
        l_index := 0
        l_stringArray := JR_NewArray( 3, NIL )
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringArray[ ( l_index++ ) + 1 ] := l_stringBuffer:append_1( WeaponProperties_jcls():f_DAMAGE ):appendint_1( ::getDamage_0() ):toString_0()
        l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
        l_stringArray[ ( l_index++ ) + 1 ] := l_stringBuffer:append_1( WeaponProperties_jcls():f_RANGE ):appendint_1( ::getRange_0() ):toString_0()
        l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
        l_stringArray[ ( l_index++ ) + 1 ] := l_stringBuffer:append_1( WeaponProperties_jcls():f_RELOAD ):appendlong_1( ::getReloadTime_0() ):toString_0()
        RETURN l_stringArray

    
METHOD toString_0() CLASS WeaponProperties
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( WeaponProperties_jcls():f_DAMAGE ):appendint_1( ::getDamage_0() )
        l_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_SPACE )
        l_stringBuffer:append_1( WeaponProperties_jcls():f_RANGE ):appendint_1( ::getRange_0() )
        l_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_SPACE )
        l_stringBuffer:append_1( WeaponProperties_jcls():f_RELOAD ):appendlong_1( ::getReloadTime_0() )
        RETURN l_stringBuffer:toString_0()



