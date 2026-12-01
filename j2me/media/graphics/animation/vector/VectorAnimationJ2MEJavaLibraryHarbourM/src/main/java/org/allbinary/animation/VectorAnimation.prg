// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS VectorAnimation INHERIT IndexedAnimation
   VAR f_currentPoints
   VAR f_circularIndexUtil
   METHOD initFields_VectorAnimation()
   METHOD jifaces()
   METHOD jinit_VectorAnimation_3(l_currentPoints, l_basicColor, l_animationBehavior)
   METHOD setBasicColorP_1(l_basicColor)
   METHOD changeBasicColor_1(l_basicColor)
   METHOD setAlpha_1(l_alpha)
   METHOD setScale_2(l_scaleX, l_scaleY)
   METHOD setMaxScale_2(l_maxScaleX, l_maxScaleY)
   METHOD updateModifiers_0()
   METHOD getAnimationSize_0()
   METHOD getSize_0()
   METHOD setSequence_1(l_sequence)
   METHOD getSequence_0()
   METHOD nextFrame_0()
   METHOD previousFrame_0()
   METHOD paintVectors_3(l_graphics, l_x, l_y)
   METHOD paintXY_3(l_graphics, l_x, l_y)
   METHOD getFrame_0()
   METHOD setFrame_1(l_index)
   METHOD getPoints_1(l_frame)
   METHOD setPoints_1(l_currentPoints)
   METHOD getBasicColorP_0()
ENDCLASS

CREATE CLASS VectorAnimation_jstatics
   METHOD jclinit()
   METHOD createVectorAnimation_3(l_currentPoints2, l_basicColor, l_animationBehavior)
ENDCLASS

FUNCTION VectorAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := VectorAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS VectorAnimation_jstatics
   RETURN Self

METHOD initFields_VectorAnimation() CLASS VectorAnimation
   VectorAnimation_jcls()
    ::f_currentPoints := NullUtil_jcls():getInstance_0():f_NULL_INT_ARRAY_ARRAY_ARRAY
    ::f_circularIndexUtil := CircularIndexUtil_jcls():createInstance_1( 0 )
   RETURN Self

METHOD jifaces() CLASS VectorAnimation
   RETURN " VectorAnimationInterface " + ::IndexedAnimation:jifaces()

    
METHOD createVectorAnimation_3(l_currentPoints2, l_basicColor, l_animationBehavior) CLASS VectorAnimation_jstatics
   LOCAL l_currentPoints, l_size, l_index, jvforN69155
        l_currentPoints := JR_NewArray3( 1, Len( l_currentPoints2 ), 2, 0 )
        l_size := Len( l_currentPoints2 )
        l_index := 0
        jvforN69155 := .T.
        DO WHILE IIF( jvforN69155, ( jvforN69155 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_currentPoints[ 1 ][ l_index + 1 ][ 1 ] := l_currentPoints2[ l_index + 1 ][ 1 ]
            l_currentPoints[ 1 ][ l_index + 1 ][ 2 ] := l_currentPoints2[ l_index + 1 ][ 2 ]
        ENDDO
        RETURN VectorAnimation():jinit_VectorAnimation_3( l_currentPoints, l_basicColor, l_animationBehavior )

    
METHOD jinit_VectorAnimation_3(l_currentPoints, l_basicColor, l_animationBehavior) CLASS VectorAnimation
        ::IndexedAnimation:jinit_IndexedAnimation_1( l_animationBehavior )
        ::initFields_VectorAnimation()
        ::setPoints_1( l_currentPoints )
        ::setBasicColorP_1( l_basicColor )
   RETURN Self

    
METHOD setBasicColorP_1(l_basicColor) CLASS VectorAnimation
   LOCAL l_changed
        l_changed := .F.
        IF ( ( ::getBasicColorP_0() == NIL ) .OR. ( ::getBasicColorP_0():intValue_0() != l_basicColor:intValue_0() ) )
            l_changed := .T.
        ENDIF
        ::IndexedAnimation:setBasicColorP_1( l_basicColor )
        IF l_changed
            ::updateModifiers_0()
        ENDIF
    RETURN NIL

    
METHOD changeBasicColor_1(l_basicColor) CLASS VectorAnimation
   LOCAL l_changed
        l_changed := .F.
        IF ( ( ::getChangeBasicColor_0() == NIL ) .OR. ( ::getChangeBasicColor_0():intValue_0() != l_basicColor:intValue_0() ) )
            l_changed := .T.
        ENDIF
        ::IndexedAnimation:changeBasicColor_1( l_basicColor )
        IF l_changed
            ::updateModifiers_0()
        ENDIF
    RETURN NIL

    
METHOD setAlpha_1(l_alpha) CLASS VectorAnimation
   LOCAL l_changed
        l_changed := .F.
        IF ( ! JR_Eq( Self:f_alphaP, l_alpha ) )
            l_changed := .T.
        ENDIF
        ::IndexedAnimation:setAlpha_1( l_alpha )
        IF l_changed
            ::updateModifiers_0()
        ENDIF
    RETURN NIL

    
METHOD setScale_2(l_scaleX, l_scaleY) CLASS VectorAnimation
    RETURN NIL

    
METHOD setMaxScale_2(l_maxScaleX, l_maxScaleY) CLASS VectorAnimation
    RETURN NIL

    
METHOD updateModifiers_0() CLASS VectorAnimation
    RETURN NIL

    
METHOD getAnimationSize_0() CLASS VectorAnimation
        RETURN ::getSize_0()

    
METHOD getSize_0() CLASS VectorAnimation
        RETURN Len( Self:f_currentPoints )

    
METHOD setSequence_1(l_sequence) CLASS VectorAnimation
    RETURN NIL

    
METHOD getSequence_0() CLASS VectorAnimation
        RETURN PrimitiveIntUtil_jcls():getArrayInstance_0()

    
METHOD nextFrame_0() CLASS VectorAnimation
        Self:f_circularIndexUtil:next_0()
    RETURN NIL

    
METHOD previousFrame_0() CLASS VectorAnimation
        Self:f_circularIndexUtil:previous_0()
    RETURN NIL

    
METHOD paintVectors_3(l_graphics, l_x, l_y) CLASS VectorAnimation
   LOCAL l_nextPointX, l_nextPointY, l_nextPoint, l_point, l_currentPointsFrame, l_size, l_index, jvcN71085, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_nextPointX := 0
            l_nextPointY := 0
            l_nextPoint := NIL
            l_point := NIL
            l_currentPointsFrame := Self:f_currentPoints[ Self:f_circularIndexUtil:getIndex_0() + 1 ]
            l_size := Len( l_currentPointsFrame )
            l_index := JR_I32( l_size - 2 )
            DO WHILE ( ( --l_index ) >= 0 )
                l_nextPoint := l_currentPointsFrame[ l_index + 1 ]
                l_point := l_currentPointsFrame[ JR_I32( l_index + 1 ) + 1 ]
                l_nextPointX := l_nextPoint[ 1 ]
                l_nextPointY := l_nextPoint[ 2 ]
                IF ( l_nextPointX != 1000 )
                    l_graphics:drawLine_4( JR_I32( l_point[ 1 ] + l_x ), JR_I32( l_point[ 2 ] + l_y ), JR_I32( l_nextPointX + l_x ), JR_I32( l_nextPointY + l_y ) )
                ELSE
                    l_index--
                ENDIF
            ENDDO
        RECOVER USING jvcN71085
            IF ValType( jvcN71085 ) != "C"
                jvcN71085 := JR_Caught( jvcN71085 )
                IF JR_InstanceOf( jvcN71085, "Exception" )
                l_e := jvcN71085
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"paintVectors", l_e )
                ELSE
                    Break( jvcN71085 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS VectorAnimation
        Self:f_basicSetColorUtil:setBasicColorP_2( l_graphics, Self:f_basicColor )
        ::paintVectors_3( l_graphics, l_x, l_y )
    RETURN NIL

    
METHOD getFrame_0() CLASS VectorAnimation
        RETURN Self:f_circularIndexUtil:getIndex_0()

    
METHOD setFrame_1(l_index) CLASS VectorAnimation
        Self:f_circularIndexUtil:setIndex_1( l_index )
    RETURN NIL

    
METHOD getPoints_1(l_frame) CLASS VectorAnimation
        RETURN Self:f_currentPoints[ l_frame + 1 ]

    
METHOD setPoints_1(l_currentPoints) CLASS VectorAnimation
        Self:f_currentPoints := l_currentPoints
        Self:f_circularIndexUtil := CircularIndexUtil_jcls():createInstance_1( Len( l_currentPoints ) )
    RETURN NIL

    
METHOD getBasicColorP_0() CLASS VectorAnimation
        RETURN ::IndexedAnimation:getBasicColorP_0()



