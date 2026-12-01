// Generated Code Do Not Modify
// package org.allbinary.game.combat.damage
#include "hbclass.ch"

CREATE CLASS PtsDamageFloaters INHERIT DamageFloaters
   VAR f_basicSetColorUtil
   VAR f_layerInterface
   VAR f_lastDamage
   VAR f_lastDamageString
   VAR f_lastDamageStringSizeArray
   VAR f_circularIndexUtil
   VAR f_primitiveLongUtil
   VAR f_myRandomFactory
   METHOD initFields_PtsDamageFloaters()
   METHOD jinit_PtsDamageFloaters_1(l_layerInterface)
   METHOD add_1(l_damage)
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS PtsDamageFloaters_jstatics
   VAR f_basicColorArrayIndexer
   METHOD jclinit()
ENDCLASS

FUNCTION PtsDamageFloaters_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PtsDamageFloaters_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PtsDamageFloaters_jstatics
    ::f_basicColorArrayIndexer := BasicColorArrayIndexer():jinit_BasicColorArrayIndexer_1( { BasicColorFactory_jcls():getInstance_0():f_WHITE, BasicColorFactory_jcls():getInstance_0():f_RED, BasicColorFactory_jcls():getInstance_0():f_YELLOW, BasicColorFactory_jcls():getInstance_0():f_BLUE } )
   RETURN Self

METHOD initFields_PtsDamageFloaters() CLASS PtsDamageFloaters
   PtsDamageFloaters_jcls()
    ::f_basicSetColorUtil := BasicColorSetUtil_jcls():getInstance_0()
    ::f_lastDamage := JR_NewArray( 5, 0 )
    ::f_lastDamageString := JR_NewArray2( 5, 0, 0 )
    ::f_lastDamageStringSizeArray := JR_NewArray( 5, 0 )
    ::f_circularIndexUtil := CircularIndexUtil_jcls():createInstance_1( 5 )
    ::f_myRandomFactory := MyRandomFactory_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_PtsDamageFloaters_1(l_layerInterface) CLASS PtsDamageFloaters
   LOCAL l_CHAR_ARRAY, l_index, jvforN70660
   ::DamageFloaters:jinit_DamageFloaters_0()
   ::initFields_PtsDamageFloaters()
        Self:f_primitiveLongUtil := PrimitiveLongUtil_jcls():createPowerOfTen_1( 100000 )
        Self:f_layerInterface := l_layerInterface
        l_CHAR_ARRAY := CharArrayFactory_jcls():getInstance_0():getZeroCharArray_0()
        l_index := JR_I32( Len( Self:f_lastDamageString ) - 1 )
        jvforN70660 := .T.
        DO WHILE IIF( jvforN70660, ( jvforN70660 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            Self:f_lastDamageString[ l_index + 1 ] := l_CHAR_ARRAY
        ENDDO
   RETURN Self

    
METHOD add_1(l_damage) CLASS PtsDamageFloaters
   LOCAL l_index
        l_index := Self:f_circularIndexUtil:getIndex_0()
        Self:f_lastDamage[ l_index + 1 ] := l_damage
        Self:f_lastDamageString[ l_index + 1 ] := Self:f_primitiveLongUtil:getCharArray_1( Self:f_lastDamage[ l_index + 1 ] )
        Self:f_lastDamageStringSizeArray[ l_index + 1 ] := Self:f_primitiveLongUtil:getCurrentTotalDigits_0()
        Self:f_circularIndexUtil:next_0()
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS PtsDamageFloaters
   LOCAL l_viewPosition, l_x, l_y, l_index, jvforN71322, l_delta
        l_viewPosition := Self:f_layerInterface:getViewPosition_0()
        l_x := l_viewPosition:getX_0()
        l_y := l_viewPosition:getY_0()
        l_index := JR_I32( Len( Self:f_lastDamage ) - 1 )
        jvforN71322 := .T.
        DO WHILE IIF( jvforN71322, ( jvforN71322 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            IF ( Self:f_lastDamage[ l_index + 1 ] != 0 )
                l_delta := JR_I32( 10 * (JR_I32( l_index + 2 )) )
                Self:f_basicSetColorUtil:setBasicColorP_2( l_graphics, PtsDamageFloaters_jcls():f_basicColorArrayIndexer:get_0() )
                l_graphics:drawChars_6( Self:f_lastDamageString[ l_index + 1 ], 0, Self:f_lastDamageStringSizeArray[ l_index + 1 ], JR_I32( l_x - Self:f_myRandomFactory:getNextInt_1( l_delta ) ), JR_I32( l_y - l_delta ), 0 )
                PtsDamageFloaters_jcls():f_basicColorArrayIndexer:next_0()
            ENDIF
            Self:f_lastDamage[ l_index + 1 ] := 0
        ENDDO
    RETURN NIL



