// Generated Code Do Not Modify
// package org.allbinary.game.part.weapon
#include "hbclass.ch"

CREATE CLASS ArcedMultiBeamWeaponPart INHERIT BasicWeaponPart
   VAR f_weaponLayerCircularStaticPool
   VAR f_total INIT 0
   VAR f_TOTAL_ANGLE INIT 0
   METHOD initFields_ArcedMultiBeamWeaponPart()
   METHOD jinit_ArcedMultiBeamWeaponPart_7(l_animationInterface, l_sourceLayerInterface, l_weaponLayerCircularStaticPool, l_total, l_weaponProperties, l_scoreableInterface, l_relativeRelationship)
   METHOD processScore_5(l_allbinaryLayerManager, l_angle, l_otherAngle, l_weaponProperties, l_scoreableInterface)
ENDCLASS

CREATE CLASS ArcedMultiBeamWeaponPart_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ArcedMultiBeamWeaponPart_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ArcedMultiBeamWeaponPart_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ArcedMultiBeamWeaponPart_jstatics
   RETURN Self

METHOD initFields_ArcedMultiBeamWeaponPart() CLASS ArcedMultiBeamWeaponPart
   ArcedMultiBeamWeaponPart_jcls()
    ::f_TOTAL_ANGLE := JR_D2I( AngleFactory_jcls():getInstance_0():f_TOTAL_ANGLE )
   RETURN Self

    
METHOD jinit_ArcedMultiBeamWeaponPart_7(l_animationInterface, l_sourceLayerInterface, l_weaponLayerCircularStaticPool, l_total, l_weaponProperties, l_scoreableInterface, l_relativeRelationship) CLASS ArcedMultiBeamWeaponPart
        ::BasicWeaponPart:jinit_BasicWeaponPart_5( l_animationInterface, l_sourceLayerInterface, l_weaponProperties, l_scoreableInterface, l_relativeRelationship )
        ::initFields_ArcedMultiBeamWeaponPart()
        Self:f_total := l_total
        Self:f_weaponLayerCircularStaticPool := l_weaponLayerCircularStaticPool
   RETURN Self

    
METHOD processScore_5(l_allbinaryLayerManager, l_angle, l_otherAngle, l_weaponProperties, l_scoreableInterface) CLASS ArcedMultiBeamWeaponPart
   LOCAL l_increment, l_minAngle, l_next, l_weaponLayer, l_index, jvforN73852
        l_increment := JR_I16( (JR_IDiv( (JR_I32( Self:f_total - 1 )), Self:f_TOTAL_ANGLE )) )
        l_minAngle := JR_I16( (JR_I32( l_angle - (hb_bitShift( (JR_I32( l_increment * Self:f_total )), - hb_bitAnd( 1, 31 ) )) )) )
        l_next := 0
        l_weaponLayer := NIL
        l_index := 0
        jvforN73852 := .T.
        DO WHILE IIF( jvforN73852, ( jvforN73852 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Self:f_total ) )
            l_weaponLayer := Self:f_weaponLayerCircularStaticPool:getInstanceWeaponLayer_8( ::getOwnerLayerInterface_0(), Self:f_relativeRelationship:getX_0(), Self:f_relativeRelationship:getY_0(), 0, (JR_I32( l_minAngle + l_increment )), l_otherAngle, l_weaponProperties, l_scoreableInterface )
            l_allbinaryLayerManager:append_1( l_weaponLayer )
            l_next := JR_I32( l_next + l_increment )
        ENDDO
    RETURN NIL



