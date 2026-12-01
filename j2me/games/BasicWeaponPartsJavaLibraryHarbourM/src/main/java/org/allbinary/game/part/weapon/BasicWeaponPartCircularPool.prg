// Generated Code Do Not Modify
// package org.allbinary.game.part.weapon
#include "hbclass.ch"

CREATE CLASS BasicWeaponPartCircularPool INHERIT JObject
   VAR f_basicWeaponPart
   MESSAGE initFields_BasicWeaponPartCircularPool METHOD jm1()
   METHOD jinit_BasicWeaponPartCircularPool_0()
   METHOD init_1(l_basicWeaponPartFactoryInterface)
   METHOD getInstance_4(l_sourceLayerInterface, l_weaponProperties, l_scoreableInterface, l_relativeRelationship)
ENDCLASS

CREATE CLASS BasicWeaponPartCircularPool_jstatics
   VAR f_NULL_BASIC_WEAPON_PART_CIRCULAR_POOL
   METHOD jclinit()
ENDCLASS

FUNCTION BasicWeaponPartCircularPool_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicWeaponPartCircularPool_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicWeaponPartCircularPool_jstatics
    ::f_NULL_BASIC_WEAPON_PART_CIRCULAR_POOL := BasicWeaponPartCircularPool():jinit_BasicWeaponPartCircularPool_0()
   RETURN Self

METHOD jm1() CLASS BasicWeaponPartCircularPool
   BasicWeaponPartCircularPool_jcls()
    ::f_basicWeaponPart := BasicWeaponPart_jcls():f_NULL_BASIC_WEAPON_PART
   RETURN Self

METHOD jinit_BasicWeaponPartCircularPool_0() CLASS BasicWeaponPartCircularPool
   ::JObject:jinit_JObject_0()
   ::initFields_BasicWeaponPartCircularPool()
   RETURN Self

    
METHOD init_1(l_basicWeaponPartFactoryInterface) CLASS BasicWeaponPartCircularPool
        Self:f_basicWeaponPart := l_basicWeaponPartFactoryInterface:getInstance_0()
    RETURN NIL

    
METHOD getInstance_4(l_sourceLayerInterface, l_weaponProperties, l_scoreableInterface, l_relativeRelationship) CLASS BasicWeaponPartCircularPool
        Self:f_basicWeaponPart:init_4( l_sourceLayerInterface, l_weaponProperties, l_scoreableInterface, l_relativeRelationship )
        RETURN Self:f_basicWeaponPart



