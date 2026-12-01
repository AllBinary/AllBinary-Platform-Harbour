// Generated Code Do Not Modify
// package org.allbinary.game.part.weapon
#include "hbclass.ch"

CREATE CLASS StraightMultiProjectileWeaponPart INHERIT BasicWeaponPart
   VAR f_weaponLayerCircularStaticPool
   VAR f_total INIT 0
   VAR f_noDecimalTrigTable
   MESSAGE initFields_StraightMultiProjectileWeaponPart METHOD jm1()
   MESSAGE jinit_StraightMultiProjectileWeaponPart_7 METHOD jm2(l_animationInterface, l_sourceLayerInterface, l_weaponLayerCircularStaticPool, l_total, l_weaponProperties, l_scoreableInterface, l_relativeRelationship)
   METHOD processScore_5(l_allbinaryLayerManager, l_angle, l_otherAngle, l_weaponProperties, l_scoreableInterface)
ENDCLASS

CREATE CLASS StraightMultiProjectileWeaponPart_jstatics
   METHOD jclinit()
   MESSAGE createStraightMultiProjectileWeaponPart_2 METHOD jm1(l_animationInterface, l_weaponLayerCircularStaticPool)
ENDCLASS

FUNCTION StraightMultiProjectileWeaponPart_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StraightMultiProjectileWeaponPart_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StraightMultiProjectileWeaponPart_jstatics
   RETURN Self

METHOD jm1() CLASS StraightMultiProjectileWeaponPart
   StraightMultiProjectileWeaponPart_jcls()
    ::f_noDecimalTrigTable := NoDecimalTrigTable_jcls():getInstance_0()
   RETURN Self

    
METHOD jm1(l_animationInterface, l_weaponLayerCircularStaticPool) CLASS StraightMultiProjectileWeaponPart_jstatics
        RETURN StraightMultiProjectileWeaponPart():jinit_StraightMultiProjectileWeaponPart_7( l_animationInterface, AllBinaryLayer_jcls():f_NULL_ALLBINARY_LAYER, l_weaponLayerCircularStaticPool, 2, WeaponProperties_jcls():f_NULL_WEAPON_PROPERTIES, NoScoreable_jcls():getInstance_0(), RelativeRelationship_jcls():f_NULL_RELATIVE_RELATIONSHIP )

    
METHOD jm2(l_animationInterface, l_sourceLayerInterface, l_weaponLayerCircularStaticPool, l_total, l_weaponProperties, l_scoreableInterface, l_relativeRelationship) CLASS StraightMultiProjectileWeaponPart
        ::BasicWeaponPart:jinit_BasicWeaponPart_5( l_animationInterface, l_sourceLayerInterface, l_weaponProperties, l_scoreableInterface, l_relativeRelationship )
        ::initFields_StraightMultiProjectileWeaponPart()
        Self:f_total := l_total
        Self:f_weaponLayerCircularStaticPool := l_weaponLayerCircularStaticPool
   RETURN Self

    
METHOD processScore_5(l_allbinaryLayerManager, l_angle, l_otherAngle, l_weaponProperties, l_scoreableInterface) CLASS StraightMultiProjectileWeaponPart
   LOCAL l_sourceLayerInterface, l_reducedWidth, l_halfWidth, l_x, l_y, l_sine, l_beamX, l_cosine, l_beamY, l_weaponLayer, l_increment, l_next, l_index, jvforN74360
        l_sourceLayerInterface := ::getOwnerLayerInterface_0()
        l_reducedWidth := (JR_IDiv( JR_I32( l_sourceLayerInterface:getWidth_0() * 8 ), 10 ))
        l_halfWidth := (hb_bitShift( l_reducedWidth, - hb_bitAnd( 1, 31 ) ))
        l_x := Self:f_relativeRelationship:getX_0()
        l_y := Self:f_relativeRelationship:getY_0()
        l_sine := 0
        l_beamX := 0
        l_cosine := 0
        l_beamY := 0
        l_weaponLayer := NIL
        l_increment := JR_IDiv( l_reducedWidth, (JR_I32( Self:f_total - 1 )) )
        l_next := JR_I32( - ( l_halfWidth ) )
        l_index := 0
        jvforN74360 := .T.
        DO WHILE IIF( jvforN74360, ( jvforN74360 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Self:f_total ) )
            l_sine := (JR_I64( l_next * Self:f_noDecimalTrigTable:sin_1( l_angle ) ))
            l_beamX := JR_I32( (JR_LDiv( l_sine, Self:f_noDecimalTrigTable:f_SCALE )) )
            l_cosine := (JR_I64( l_next * Self:f_noDecimalTrigTable:cos_1( l_angle ) ))
            l_beamY := JR_I32( - ( JR_I32( (JR_LDiv( l_cosine, Self:f_noDecimalTrigTable:f_SCALE )) ) ) )
            l_weaponLayer := Self:f_weaponLayerCircularStaticPool:getInstanceWeaponLayer_8( l_sourceLayerInterface, JR_I32( l_x + l_beamX ), JR_I32( l_y + l_beamY ), 0, l_angle, l_otherAngle, l_weaponProperties, l_scoreableInterface )
            l_allbinaryLayerManager:append_1( l_weaponLayer )
            l_next := JR_I32( l_next + l_increment )
        ENDDO
    RETURN NIL



