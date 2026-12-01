// Generated Code Do Not Modify
// package org.allbinary.animation.compound
#include "hbclass.ch"

CREATE CLASS SimultaneousCompoundRotationAnimation INHERIT RotationAnimation
   VAR f_animationInterfaceArray
   MESSAGE initFields_SimultaneousCompoundR_0b21975aef METHOD jm1()
   MESSAGE jinit_SimultaneousCompoundRotati_fb39d05209 METHOD jm2(l_animationInterfaceArray, l_animationBehavior)
   METHOD setFrame_1(l_frameIndex)
   METHOD getFrame_0()
   METHOD getAnimationSize_0()
   METHOD getSize_0()
   METHOD previousFrame_0()
   METHOD nextFrame_0()
   METHOD previousRotation_0()
   METHOD nextRotation_0()
   METHOD setSequence_1(l_sequence)
   METHOD getSequence_0()
   METHOD paintXY_3(l_graphics, l_x, l_y)
   METHOD paintThreedXYZ_4(l_graphics, l_x, l_y, l_z)
   METHOD setFrameByDirection_1(l_direction)
   METHOD setFrameToAngle_1(l_angle)
   METHOD adjustFrameToAngle_1(l_newAngle)
   METHOD adjustFrame_1(l_angle)
   METHOD getAngleInfoP_0()
   MESSAGE getAnimationInterfaceArray_0 METHOD jm3()
   MESSAGE setAnimationInterfaceArray_1 METHOD jm4(l_animationInterfaceArray)
   METHOD set_1(l_gl)
ENDCLASS

CREATE CLASS SimultaneousCompoundRotationAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SimultaneousCompoundRotationAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SimultaneousCompoundRotationAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SimultaneousCompoundRotationAnimation_jstatics
   RETURN Self

METHOD jm1() CLASS SimultaneousCompoundRotationAnimation
   SimultaneousCompoundRotationAnimation_jcls()
   RETURN Self

    
METHOD jm2(l_animationInterfaceArray, l_animationBehavior) CLASS SimultaneousCompoundRotationAnimation
        ::RotationAnimation:jinit_RotationAnimation_3( AngleInfo_jcls():getInstance_1( AngleFactory_jcls():getInstance_0():f_QUARTER_TOTAL_ANGLE ), CircularIndexUtil_jcls():createInstance_1( 4 ), l_animationBehavior )
        ::initFields_SimultaneousCompoundR_0b21975aef()
        Self:f_animationInterfaceArray := l_animationInterfaceArray
   RETURN Self

    
METHOD setFrame_1(l_frameIndex) CLASS SimultaneousCompoundRotationAnimation
   LOCAL l_index
        l_index := Len( Self:f_animationInterfaceArray )
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            Self:f_animationInterfaceArray[ l_index + 1 ]:setFrame_1( l_frameIndex )
        ENDDO
    RETURN NIL

    
METHOD getFrame_0() CLASS SimultaneousCompoundRotationAnimation
        RETURN Self:f_animationInterfaceArray[ 1 ]:getFrame_0()

    
METHOD getAnimationSize_0() CLASS SimultaneousCompoundRotationAnimation
        RETURN Self:f_animationInterfaceArray[ 1 ]:getAnimationSize_0()

    
METHOD getSize_0() CLASS SimultaneousCompoundRotationAnimation
        RETURN Self:f_animationInterfaceArray[ 1 ]:getSize_0()

    
METHOD previousFrame_0() CLASS SimultaneousCompoundRotationAnimation
   LOCAL l_index
        l_index := Len( Self:f_animationInterfaceArray )
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            Self:f_animationInterfaceArray[ l_index + 1 ]:previousFrame_0()
        ENDDO
    RETURN NIL

    
METHOD nextFrame_0() CLASS SimultaneousCompoundRotationAnimation
   LOCAL l_index
        l_index := Len( Self:f_animationInterfaceArray )
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            Self:f_animationInterfaceArray[ l_index + 1 ]:nextFrame_0()
        ENDDO
    RETURN NIL

    
METHOD previousRotation_0() CLASS SimultaneousCompoundRotationAnimation
   LOCAL l_index
        l_index := Len( Self:f_animationInterfaceArray )
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            Self:f_animationInterfaceArray[ l_index + 1 ]:previousRotation_0()
        ENDDO
    RETURN NIL

    
METHOD nextRotation_0() CLASS SimultaneousCompoundRotationAnimation
   LOCAL l_index
        l_index := Len( Self:f_animationInterfaceArray )
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            Self:f_animationInterfaceArray[ l_index + 1 ]:nextRotation_0()
        ENDDO
    RETURN NIL

    
METHOD setSequence_1(l_sequence) CLASS SimultaneousCompoundRotationAnimation
    RETURN NIL

    
METHOD getSequence_0() CLASS SimultaneousCompoundRotationAnimation
        RETURN PrimitiveIntUtil_jcls():getArrayInstance_0()

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS SimultaneousCompoundRotationAnimation
   LOCAL l_index
        l_index := Len( Self:f_animationInterfaceArray )
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            Self:f_animationInterfaceArray[ l_index + 1 ]:paintXY_3( l_graphics, l_x, l_y )
        ENDDO
    RETURN NIL

    
METHOD paintThreedXYZ_4(l_graphics, l_x, l_y, l_z) CLASS SimultaneousCompoundRotationAnimation
   LOCAL l_index
        l_index := Len( Self:f_animationInterfaceArray )
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            Self:f_animationInterfaceArray[ l_index + 1 ]:paintThreedXYZ_4( l_graphics, l_x, l_y, l_z )
        ENDDO
    RETURN NIL

    
METHOD setFrameByDirection_1(l_direction) CLASS SimultaneousCompoundRotationAnimation
   LOCAL l_index
        l_index := Len( Self:f_animationInterfaceArray )
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            Self:f_animationInterfaceArray[ l_index + 1 ]:setFrameByDirection_1( l_direction )
        ENDDO
    RETURN NIL

    
METHOD setFrameToAngle_1(l_angle) CLASS SimultaneousCompoundRotationAnimation
   LOCAL l_index
        l_index := Len( Self:f_animationInterfaceArray )
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            Self:f_animationInterfaceArray[ l_index + 1 ]:setFrameToAngle_1( l_angle )
        ENDDO
    RETURN NIL

    
METHOD adjustFrameToAngle_1(l_newAngle) CLASS SimultaneousCompoundRotationAnimation
        ::adjustFrame_1( l_newAngle:getValue_0() )
    RETURN NIL

    
METHOD adjustFrame_1(l_angle) CLASS SimultaneousCompoundRotationAnimation
   LOCAL l_index
        l_index := Len( Self:f_animationInterfaceArray )
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            Self:f_animationInterfaceArray[ l_index + 1 ]:adjustFrame_1( l_angle )
        ENDDO
    RETURN NIL

    
METHOD getAngleInfoP_0() CLASS SimultaneousCompoundRotationAnimation
        RETURN Self:f_animationInterfaceArray[ 1 ]:getAngleInfoP_0()

    
METHOD jm3() CLASS SimultaneousCompoundRotationAnimation
        RETURN Self:f_animationInterfaceArray

    
METHOD jm4(l_animationInterfaceArray) CLASS SimultaneousCompoundRotationAnimation
        Self:f_animationInterfaceArray := l_animationInterfaceArray
    RETURN NIL

    
METHOD set_1(l_gl) CLASS SimultaneousCompoundRotationAnimation
   LOCAL l_index
        l_index := Len( Self:f_animationInterfaceArray )
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            Self:f_animationInterfaceArray[ l_index + 1 ]:set_1( l_gl )
        ENDDO
    RETURN NIL



