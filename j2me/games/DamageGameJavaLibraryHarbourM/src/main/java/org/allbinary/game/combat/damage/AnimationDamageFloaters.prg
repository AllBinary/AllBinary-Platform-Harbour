// Generated Code Do Not Modify
// package org.allbinary.game.combat.damage
#include "hbclass.ch"

CREATE CLASS AnimationDamageFloaters INHERIT DamageFloaters
   VAR f_logUtil
   VAR f_layerInterface
   VAR f_animationInterfaceArray
   VAR f_circularIndexUtil
   VAR f_dx INIT 0
   VAR f_dy INIT 0
   METHOD initFields_AnimationDamageFloaters()
   METHOD jinit_AnimationDamageFloaters_4(l_layerInterface, l_animationInterfaceArray, l_dx, l_dy)
   METHOD add_1(l_damage)
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS AnimationDamageFloaters_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AnimationDamageFloaters_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AnimationDamageFloaters_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AnimationDamageFloaters_jstatics
   RETURN Self

METHOD initFields_AnimationDamageFloaters() CLASS AnimationDamageFloaters
   AnimationDamageFloaters_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_AnimationDamageFloaters_4(l_layerInterface, l_animationInterfaceArray, l_dx, l_dy) CLASS AnimationDamageFloaters
   LOCAL l_index, jvforN71424
   ::DamageFloaters:jinit_DamageFloaters_0()
   ::initFields_AnimationDamageFloaters()
        Self:f_animationInterfaceArray := l_animationInterfaceArray
        l_index := JR_I32( Len( Self:f_animationInterfaceArray ) - 1 )
        jvforN71424 := .T.
        DO WHILE IIF( jvforN71424, ( jvforN71424 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            Self:f_animationInterfaceArray[ l_index + 1 ]:setFrame_1( JR_I32( Self:f_animationInterfaceArray[ l_index + 1 ]:getSize_0() - 1 ) )
        ENDDO
        Self:f_layerInterface := l_layerInterface
        Self:f_circularIndexUtil := CircularIndexUtil_jcls():createInstance_1( Len( Self:f_animationInterfaceArray ) )
        Self:f_dx := l_dx
        Self:f_dy := l_dy
   RETURN Self

    
METHOD add_1(l_damage) CLASS AnimationDamageFloaters
   LOCAL l_i
        l_i := Self:f_circularIndexUtil:getIndex_0()
        Self:f_animationInterfaceArray[ l_i + 1 ]:setFrame_1( 0 )
        Self:f_circularIndexUtil:next_0()
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS AnimationDamageFloaters
   LOCAL l_viewPosition, l_x, l_y, l_index, jvforN72154, l_animationInterface, l_delta, jvcN72001, l_e, l_commonStrings, l_canvasStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_viewPosition := Self:f_layerInterface:getViewPosition_0()
            l_x := l_viewPosition:getX_0()
            l_y := l_viewPosition:getY_0()
            l_index := 0
            jvforN72154 := .T.
            DO WHILE IIF( jvforN72154, ( jvforN72154 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( Self:f_animationInterfaceArray ) ) )
                l_animationInterface := Self:f_animationInterfaceArray[ l_index + 1 ]
                IF ( l_animationInterface:getFrame_0() < JR_I32( l_animationInterface:getAnimationSize_0() - 1 ) )
                    l_delta := JR_I32( l_animationInterface:getFrame_0() * 20 )
                    l_animationInterface:paintXY_3( l_graphics, JR_I32( l_x + Self:f_dx ), JR_I32( JR_I32( l_y - l_delta ) + Self:f_dy ) )
                    l_animationInterface:nextFrame_0()
                ENDIF
            ENDDO
        RECOVER USING jvcN72001
            IF ValType( jvcN72001 ) != "C"
                jvcN72001 := JR_Caught( jvcN72001 )
                IF JR_InstanceOf( jvcN72001, "Exception" )
                l_e := jvcN72001
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            l_canvasStrings := CanvasStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_canvasStrings:f_PAINT, l_e )
                ELSE
                    Break( jvcN72001 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



