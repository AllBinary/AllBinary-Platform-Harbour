// Generated Code Do Not Modify
// package org.allbinary.animation.image.sprite
#include "hbclass.ch"

CREATE CLASS AllBinarySpriteRotationAnimation INHERIT HackRotationSpriteIndexedAnimation
   MESSAGE initFields_AllBinarySpriteRotationAnimation METHOD jm1()
   MESSAGE jinit_AllBinarySpriteRotationAnimation_3 METHOD jm2(l_sprite, l_image, l_animationBehavior)
   METHOD nextRotation_0()
   METHOD previousRotation_0()
   METHOD setFrameByDirection_1(l_direction)
   METHOD setFrameToAngle_1(l_angle)
   METHOD setFrame_1(l_index)
   METHOD adjustFrameToAngle_1(l_angle)
   METHOD adjustFrame_1(l_angle)
ENDCLASS

CREATE CLASS AllBinarySpriteRotationAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AllBinarySpriteRotationAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinarySpriteRotationAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinarySpriteRotationAnimation_jstatics
   RETURN Self

METHOD jm1() CLASS AllBinarySpriteRotationAnimation
   AllBinarySpriteRotationAnimation_jcls()
   RETURN Self

    
METHOD jm2(l_sprite, l_image, l_animationBehavior) CLASS AllBinarySpriteRotationAnimation
        ::HackRotationSpriteIndexedAnimation:jinit_HackRotationSpriteIndexedAnimation_4( l_sprite, l_image, AngleInfo_jcls():getInstance_1( JR_I16( (JR_IDiv( AngleFactory_jcls():getInstance_0():f_TOTAL_ANGLE, l_sprite:getRawFrameCount_0() )) ) ), l_animationBehavior )
        ::initFields_AllBinarySpriteRotationAnimation()
        Self:f_angleInfo:adjustAngle_1( Self:f_sprite:getFrame_0() )
   RETURN Self

    
METHOD nextRotation_0() CLASS AllBinarySpriteRotationAnimation
        Self:f_sprite:nextFrame_0()
        Self:f_angleInfo:adjustAngle_1( Self:f_sprite:getFrame_0() )
    RETURN NIL

    
METHOD previousRotation_0() CLASS AllBinarySpriteRotationAnimation
        Self:f_sprite:prevFrame_0()
        Self:f_angleInfo:adjustAngle_1( Self:f_sprite:getFrame_0() )
    RETURN NIL

    
METHOD setFrameByDirection_1(l_direction) CLASS AllBinarySpriteRotationAnimation
   LOCAL l_angle
        l_angle := Self:f_directionUtil:getFrameAngle_1( l_direction )
        ::adjustFrameToAngle_1( l_angle )
    RETURN NIL

    
METHOD setFrameToAngle_1(l_angle) CLASS AllBinarySpriteRotationAnimation
        ::adjustFrameToAngle_1( l_angle )
    RETURN NIL

    
METHOD setFrame_1(l_index) CLASS AllBinarySpriteRotationAnimation
        Self:f_sprite:setFrame_1( l_index )
        Self:f_angleInfo:adjustAngle_1( ::getFrame_0() )
    RETURN NIL

    
METHOD adjustFrameToAngle_1(l_angle) CLASS AllBinarySpriteRotationAnimation
        ::adjustFrame_1( l_angle:getValue_0() )
    RETURN NIL

    
METHOD adjustFrame_1(l_angle) CLASS AllBinarySpriteRotationAnimation
        ::setFrame_1( Self:f_frameUtil:getFrameForAngle_2( l_angle, Self:f_angleInfo:getAngleIncrementInfo_0():getAngleIncrement_0() ) )
    RETURN NIL



