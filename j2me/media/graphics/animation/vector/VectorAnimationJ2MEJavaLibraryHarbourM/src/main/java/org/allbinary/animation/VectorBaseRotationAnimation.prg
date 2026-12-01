// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS VectorBaseRotationAnimation INHERIT RotationAnimation
   VAR f_currentPoints
   MESSAGE initFields_VectorBaseRotationAnimation METHOD jm1()
   METHOD jifaces()
   METHOD jinit_VectorBaseRotationAnimation_4(l_angleInfo, l_currentPoints, l_basicColor, l_animationBehavior)
   METHOD getAnimationSize_0()
   METHOD getFrame_0()
   METHOD setFrame_1(l_index)
   METHOD nextFrame_0()
   METHOD previousFrame_0()
   METHOD getSize_0()
   METHOD setSequence_1(l_sequence)
   METHOD getSequence_0()
   METHOD paintXY_3(l_graphics, l_x, l_y)
   METHOD getPoints_1(l_frame)
   METHOD setPoints_1(l_currentPoints)
   METHOD getBasicColorP_0()
   METHOD setBasicColorP_1(l_basicColor)
ENDCLASS

CREATE CLASS VectorBaseRotationAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION VectorBaseRotationAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := VectorBaseRotationAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS VectorBaseRotationAnimation_jstatics
   RETURN Self

METHOD jm1() CLASS VectorBaseRotationAnimation
   VectorBaseRotationAnimation_jcls()
    ::f_currentPoints := NullUtil_jcls():getInstance_0():f_NULL_INT_ARRAY_ARRAY_ARRAY
   RETURN Self

METHOD jifaces() CLASS VectorBaseRotationAnimation
   RETURN " VectorAnimationInterface " + ::RotationAnimation:jifaces()

    
METHOD jinit_VectorBaseRotationAnimation_4(l_angleInfo, l_currentPoints, l_basicColor, l_animationBehavior) CLASS VectorBaseRotationAnimation
        ::RotationAnimation:jinit_RotationAnimation_3( l_angleInfo, CircularIndexUtil_jcls():createInstance_1( JR_IDiv( 360, l_angleInfo:getAngleIncrementInfo_0():getAngleIncrement_0() ) ), l_animationBehavior )
        ::initFields_VectorBaseRotationAnimation()
        ::setPoints_1( l_currentPoints )
        ::setBasicColorP_1( l_basicColor )
   RETURN Self

    
METHOD getAnimationSize_0() CLASS VectorBaseRotationAnimation
        RETURN ::getSize_0()

    
METHOD getFrame_0() CLASS VectorBaseRotationAnimation
        RETURN Self:f_circularIndexUtil:getIndex_0()

    
METHOD setFrame_1(l_index) CLASS VectorBaseRotationAnimation
        Self:f_circularIndexUtil:setIndex_1( l_index )
    RETURN NIL

    
METHOD nextFrame_0() CLASS VectorBaseRotationAnimation
        Self:f_circularIndexUtil:next_0()
    RETURN NIL

    
METHOD previousFrame_0() CLASS VectorBaseRotationAnimation
        Self:f_circularIndexUtil:previous_0()
    RETURN NIL

    
METHOD getSize_0() CLASS VectorBaseRotationAnimation
        RETURN Len( Self:f_currentPoints )

    
METHOD setSequence_1(l_sequence) CLASS VectorBaseRotationAnimation
    RETURN NIL

    
METHOD getSequence_0() CLASS VectorBaseRotationAnimation
        RETURN PrimitiveIntUtil_jcls():getArrayInstance_0()

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS VectorBaseRotationAnimation
   LOCAL l_nextPointX, l_nextPointY, l_nextPoint, l_point, l_currentPointsFrame, l_size, l_index, jvcN69619, l_e
        Self:f_basicSetColorUtil:setBasicColorP_2( l_graphics, Self:f_basicColor )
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
        RECOVER USING jvcN69619
            IF ValType( jvcN69619 ) != "C"
                jvcN69619 := JR_Caught( jvcN69619 )
                IF JR_InstanceOf( jvcN69619, "Exception" )
                l_e := jvcN69619
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"paintVectors", l_e )
                ELSE
                    Break( jvcN69619 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD getPoints_1(l_frame) CLASS VectorBaseRotationAnimation
        RETURN Self:f_currentPoints[ l_frame + 1 ]

    
METHOD setPoints_1(l_currentPoints) CLASS VectorBaseRotationAnimation
        Self:f_currentPoints := l_currentPoints
        Self:f_circularIndexUtil := CircularIndexUtil_jcls():createInstance_1( Len( Self:f_currentPoints ) )
    RETURN NIL

    
METHOD getBasicColorP_0() CLASS VectorBaseRotationAnimation
        RETURN ::RotationAnimation:getBasicColorP_0()

    
METHOD setBasicColorP_1(l_basicColor) CLASS VectorBaseRotationAnimation
        ::RotationAnimation:setBasicColorP_1( l_basicColor )
    RETURN NIL



