// Generated Code Do Not Modify
// package org.allbinary.animation.compound
#include "hbclass.ch"

CREATE CLASS CompoundRotationAnimation INHERIT RotationAnimation
   VAR f_animationInterfaceArray
   METHOD initFields_CompoundRotationAnimation()
   METHOD jifaces()
   METHOD jinit_CompoundRotationAnimation_2(l_animationInterfaceArray, l_animationBehavior)
   METHOD setFrame_1(l_index)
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
   METHOD getCurrentAnimation_0()
   METHOD nextAnimation_0()
   METHOD previousAnimation_0()
   METHOD setAnimation_1(l_index)
   METHOD setFrameByDirection_1(l_direction)
   METHOD setFrameToAngle_1(l_angle)
   METHOD adjustFrameToAngle_1(l_newAngle)
   METHOD adjustFrame_1(l_angle)
   METHOD getAngleInfoP_0()
   METHOD getAnimationInterfaceArray_0()
   METHOD setAnimationInterfaceArray_1(l_animationInterfaceArray)
   METHOD set_1(l_gl)
ENDCLASS

CREATE CLASS CompoundRotationAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CompoundRotationAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CompoundRotationAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CompoundRotationAnimation_jstatics
   RETURN Self

METHOD initFields_CompoundRotationAnimation() CLASS CompoundRotationAnimation
   CompoundRotationAnimation_jcls()
   RETURN Self

METHOD jifaces() CLASS CompoundRotationAnimation
   RETURN " CompoundAnimationInterface " + ::RotationAnimation:jifaces()

    
METHOD jinit_CompoundRotationAnimation_2(l_animationInterfaceArray, l_animationBehavior) CLASS CompoundRotationAnimation
        ::RotationAnimation:jinit_RotationAnimation_3( AngleInfo_jcls():getInstance_1( AngleFactory_jcls():getInstance_0():f_QUARTER_TOTAL_ANGLE ), CircularIndexUtil_jcls():createInstance_1( 4 ), l_animationBehavior )
        ::initFields_CompoundRotationAnimation()
        Self:f_animationInterfaceArray := l_animationInterfaceArray
        Self:f_circularIndexUtil := CircularIndexUtil_jcls():createInstance_1( Len( Self:f_animationInterfaceArray ) )
   RETURN Self

    
METHOD setFrame_1(l_index) CLASS CompoundRotationAnimation
        Self:f_animationInterfaceArray[ Self:f_circularIndexUtil:getIndex_0() + 1 ]:setFrame_1( l_index )
    RETURN NIL

    
METHOD getFrame_0() CLASS CompoundRotationAnimation
        RETURN Self:f_animationInterfaceArray[ Self:f_circularIndexUtil:getIndex_0() + 1 ]:getFrame_0()

    
METHOD getAnimationSize_0() CLASS CompoundRotationAnimation
        RETURN Self:f_animationInterfaceArray[ Self:f_circularIndexUtil:getIndex_0() + 1 ]:getAnimationSize_0()

    
METHOD getSize_0() CLASS CompoundRotationAnimation
        RETURN Self:f_animationInterfaceArray[ Self:f_circularIndexUtil:getIndex_0() + 1 ]:getSize_0()

    
METHOD previousFrame_0() CLASS CompoundRotationAnimation
        Self:f_animationInterfaceArray[ Self:f_circularIndexUtil:getIndex_0() + 1 ]:previousFrame_0()
    RETURN NIL

    
METHOD nextFrame_0() CLASS CompoundRotationAnimation
        Self:f_animationInterfaceArray[ Self:f_circularIndexUtil:getIndex_0() + 1 ]:nextFrame_0()
    RETURN NIL

    
METHOD previousRotation_0() CLASS CompoundRotationAnimation
        Self:f_animationInterfaceArray[ Self:f_circularIndexUtil:getIndex_0() + 1 ]:previousRotation_0()
    RETURN NIL

    
METHOD nextRotation_0() CLASS CompoundRotationAnimation
        Self:f_animationInterfaceArray[ Self:f_circularIndexUtil:getIndex_0() + 1 ]:nextRotation_0()
    RETURN NIL

    
METHOD setSequence_1(l_sequence) CLASS CompoundRotationAnimation
    RETURN NIL

    
METHOD getSequence_0() CLASS CompoundRotationAnimation
        RETURN PrimitiveIntUtil_jcls():getArrayInstance_0()

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS CompoundRotationAnimation
        Self:f_animationInterfaceArray[ Self:f_circularIndexUtil:getIndex_0() + 1 ]:paintXY_3( l_graphics, l_x, l_y )
    RETURN NIL

    
METHOD paintThreedXYZ_4(l_graphics, l_x, l_y, l_z) CLASS CompoundRotationAnimation
        Self:f_animationInterfaceArray[ Self:f_circularIndexUtil:getIndex_0() + 1 ]:paintThreedXYZ_4( l_graphics, l_x, l_y, l_z )
    RETURN NIL

    
METHOD getCurrentAnimation_0() CLASS CompoundRotationAnimation
        RETURN Self:f_animationInterfaceArray[ Self:f_circularIndexUtil:getIndex_0() + 1 ]

    
METHOD nextAnimation_0() CLASS CompoundRotationAnimation
   LOCAL l_frame
        l_frame := ::getFrame_0()
        Self:f_circularIndexUtil:next_0()
        ::setFrame_1( l_frame )
    RETURN NIL

    
METHOD previousAnimation_0() CLASS CompoundRotationAnimation
   LOCAL l_frame
        l_frame := ::getFrame_0()
        Self:f_circularIndexUtil:previous_0()
        ::setFrame_1( l_frame )
    RETURN NIL

    
METHOD setAnimation_1(l_index) CLASS CompoundRotationAnimation
   LOCAL l_frame
        l_frame := ::getFrame_0()
        Self:f_circularIndexUtil:setIndex_1( l_index )
        ::setFrame_1( l_frame )
    RETURN NIL

    
METHOD setFrameByDirection_1(l_direction) CLASS CompoundRotationAnimation
        Self:f_animationInterfaceArray[ Self:f_circularIndexUtil:getIndex_0() + 1 ]:setFrameByDirection_1( l_direction )
    RETURN NIL

    
METHOD setFrameToAngle_1(l_angle) CLASS CompoundRotationAnimation
        Self:f_animationInterfaceArray[ Self:f_circularIndexUtil:getIndex_0() + 1 ]:setFrameToAngle_1( l_angle )
    RETURN NIL

    
METHOD adjustFrameToAngle_1(l_newAngle) CLASS CompoundRotationAnimation
        ::adjustFrame_1( l_newAngle:getValue_0() )
    RETURN NIL

    
METHOD adjustFrame_1(l_angle) CLASS CompoundRotationAnimation
        Self:f_animationInterfaceArray[ Self:f_circularIndexUtil:getIndex_0() + 1 ]:adjustFrame_1( l_angle )
    RETURN NIL

    
METHOD getAngleInfoP_0() CLASS CompoundRotationAnimation
        RETURN Self:f_animationInterfaceArray[ Self:f_circularIndexUtil:getIndex_0() + 1 ]:getAngleInfoP_0()

    
METHOD getAnimationInterfaceArray_0() CLASS CompoundRotationAnimation
        RETURN Self:f_animationInterfaceArray

    
METHOD setAnimationInterfaceArray_1(l_animationInterfaceArray) CLASS CompoundRotationAnimation
        Self:f_animationInterfaceArray := l_animationInterfaceArray
    RETURN NIL

    
METHOD set_1(l_gl) CLASS CompoundRotationAnimation
   LOCAL l_index
        l_index := Len( Self:f_animationInterfaceArray )
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            Self:f_animationInterfaceArray[ l_index + 1 ]:set_1( l_gl )
        ENDDO
    RETURN NIL



