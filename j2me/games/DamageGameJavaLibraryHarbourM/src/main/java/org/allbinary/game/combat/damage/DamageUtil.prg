// Generated Code Do Not Modify
// package org.allbinary.game.combat.damage
#include "hbclass.ch"

CREATE CLASS DamageUtil INHERIT JObject
   VAR f_logUtil
   VAR f_COLLIDE
   METHOD initFields_DamageUtil()
   METHOD jinit_DamageUtil_0()
   METHOD process_2(l_damageableInterface, l_damageableInterface2)
   METHOD debugDamage_2(l_collidableInterfaceCompositeInterface1, l_collidableInterfaceCompositeInterface)
ENDCLASS

CREATE CLASS DamageUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION DamageUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DamageUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DamageUtil_jstatics
    ::f_instance := DamageUtil():jinit_DamageUtil_0()
   RETURN Self

METHOD initFields_DamageUtil() CLASS DamageUtil
   DamageUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_COLLIDE := e"collide"
   RETURN Self

    
METHOD getInstance_0() CLASS DamageUtil_jstatics
        RETURN DamageUtil_jcls():f_instance

    
METHOD jinit_DamageUtil_0() CLASS DamageUtil
   ::JObject:jinit_JObject_0()
   ::initFields_DamageUtil()
   RETURN Self

    
METHOD process_2(l_damageableInterface, l_damageableInterface2) CLASS DamageUtil
        l_damageableInterface:damage_2( l_damageableInterface2:getDamage_1( 0 ), 0 )
    RETURN NIL

    
METHOD debugDamage_2(l_collidableInterfaceCompositeInterface1, l_collidableInterfaceCompositeInterface) CLASS DamageUtil
   LOCAL l_collidableDestroyableDamageableLayer, l_damage, l_stringBuffer
        l_collidableDestroyableDamageableLayer := l_collidableInterfaceCompositeInterface
        l_damage := l_collidableDestroyableDamageableLayer:getDamage_1( 0 )
        IF ( l_damage > 20000 )
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( e"Collision " )
            l_stringBuffer:append_1( l_collidableInterfaceCompositeInterface1:toString_0() )
            l_stringBuffer:append_1( e" with: " )
            l_stringBuffer:append_1( l_collidableInterfaceCompositeInterface:toString_0() )
            l_stringBuffer:append_1( e" damage: " )
            l_stringBuffer:appendint_1( l_damage )
            Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), l_collidableInterfaceCompositeInterface1, Self:f_COLLIDE )
        ENDIF
    RETURN NIL



