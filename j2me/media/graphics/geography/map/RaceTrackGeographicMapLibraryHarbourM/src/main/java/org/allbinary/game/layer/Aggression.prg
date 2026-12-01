// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS Aggression INHERIT JObject
   VAR f_ram
   VAR f_projectile
   VAR f_drops
   METHOD initFields_Aggression()
   METHOD jinit_Aggression_3(l_ram, l_projectile, l_drops)
   METHOD getRam_0()
   METHOD setRam_1(l_ram)
   METHOD getProjectile_0()
   METHOD setProjectile_1(l_projectile)
   METHOD getDrops_0()
   METHOD setDrops_1(l_drops)
ENDCLASS

CREATE CLASS Aggression_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Aggression_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Aggression_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Aggression_jstatics
   RETURN Self

METHOD initFields_Aggression() CLASS Aggression
   Aggression_jcls()
    ::f_ram := SmallIntegerSingletonFactory_jcls():getInstance_0():getAt_1( 0 )
    ::f_projectile := SmallIntegerSingletonFactory_jcls():getInstance_0():getAt_1( 0 )
    ::f_drops := SmallIntegerSingletonFactory_jcls():getInstance_0():getAt_1( 0 )
   RETURN Self

    
METHOD jinit_Aggression_3(l_ram, l_projectile, l_drops) CLASS Aggression
   ::JObject:jinit_JObject_0()
   ::initFields_Aggression()
        ::setRam_1( l_ram )
        ::setProjectile_1( l_projectile )
        ::setDrops_1( l_drops )
   RETURN Self

    
METHOD getRam_0() CLASS Aggression
        RETURN Self:f_ram

    
METHOD setRam_1(l_ram) CLASS Aggression
        Self:f_ram := l_ram
    RETURN NIL

    
METHOD getProjectile_0() CLASS Aggression
        RETURN Self:f_projectile

    
METHOD setProjectile_1(l_projectile) CLASS Aggression
        Self:f_projectile := l_projectile
    RETURN NIL

    
METHOD getDrops_0() CLASS Aggression
        RETURN Self:f_drops

    
METHOD setDrops_1(l_drops) CLASS Aggression
        Self:f_drops := l_drops
    RETURN NIL



