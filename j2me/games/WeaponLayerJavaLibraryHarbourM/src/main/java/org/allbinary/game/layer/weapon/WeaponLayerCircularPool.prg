// Generated Code Do Not Modify
// package org.allbinary.game.layer.weapon
#include "hbclass.ch"

CREATE CLASS WeaponLayerCircularPool INHERIT AllBinaryLayerCircularPool
   METHOD initFields_WeaponLayerCircularPool()
   METHOD jinit_WeaponLayerCircularPool_0()
   METHOD getInstanceWeaponLayer_8(l_sourceLayerInterface, l_x, l_y, l_z, l_angle, l_otherAngle, l_weaponProperties, l_scoreable)
ENDCLASS

CREATE CLASS WeaponLayerCircularPool_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION WeaponLayerCircularPool_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WeaponLayerCircularPool_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WeaponLayerCircularPool_jstatics
   RETURN Self

METHOD initFields_WeaponLayerCircularPool() CLASS WeaponLayerCircularPool
   WeaponLayerCircularPool_jcls()
   RETURN Self

    
METHOD jinit_WeaponLayerCircularPool_0() CLASS WeaponLayerCircularPool
   ::AllBinaryLayerCircularPool:jinit_AllBinaryLayerCircularPool_0()
   ::initFields_WeaponLayerCircularPool()
   RETURN Self

    
METHOD getInstanceWeaponLayer_8(l_sourceLayerInterface, l_x, l_y, l_z, l_angle, l_otherAngle, l_weaponProperties, l_scoreable) CLASS WeaponLayerCircularPool
   LOCAL l_weaponLayer
        l_weaponLayer := ::AllBinaryLayerCircularPool:getNextInstance_0()
        l_weaponLayer:initXYZ_3( l_x, l_y, l_z )
        l_weaponLayer:init_5( l_sourceLayerInterface, l_angle, l_otherAngle, l_weaponProperties, l_scoreable )
        RETURN l_weaponLayer



