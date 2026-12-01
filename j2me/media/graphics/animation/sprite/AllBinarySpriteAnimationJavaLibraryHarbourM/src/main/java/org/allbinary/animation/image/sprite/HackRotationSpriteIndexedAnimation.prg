// Generated Code Do Not Modify
// package org.allbinary.animation.image.sprite
#include "hbclass.ch"

CREATE CLASS HackRotationSpriteIndexedAnimation INHERIT RotationAnimation
   VAR f_sprite
   VAR f_image
   MESSAGE initFields_HackRotationSpriteInd_dd5873b388 METHOD jm1()
   MESSAGE jinit_HackRotationSpriteIndexedAnimation_4 METHOD jm2(l_sprite, l_image, l_angleInfo, l_animationBehavior)
   METHOD getAnimationSize_0()
   METHOD paintFrame_4(l_g, l_frame, l_x, l_y)
   METHOD paintXY_3(l_g, l_x, l_y)
   METHOD paint_1(l_g)
   METHOD nextRotation_0()
   METHOD previousRotation_0()
   METHOD getSize_0()
   METHOD setFrame_1(l_frame)
   METHOD getFrame_0()
   METHOD setSequence_1(l_sequence)
   METHOD getSequence_0()
ENDCLASS

CREATE CLASS HackRotationSpriteIndexedAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HackRotationSpriteIndexedAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HackRotationSpriteIndexedAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HackRotationSpriteIndexedAnimation_jstatics
   RETURN Self

METHOD jm1() CLASS HackRotationSpriteIndexedAnimation
   HackRotationSpriteIndexedAnimation_jcls()
   RETURN Self

    
METHOD jm2(l_sprite, l_image, l_angleInfo, l_animationBehavior) CLASS HackRotationSpriteIndexedAnimation
        ::RotationAnimation:jinit_RotationAnimation_3( l_angleInfo, CircularIndexUtil_jcls():createInstance_1( JR_IDiv( 360, l_angleInfo:getAngleIncrementInfo_0():getAngleIncrement_0() ) ), l_animationBehavior )
        ::initFields_HackRotationSpriteInd_dd5873b388()
        Self:f_sprite := l_sprite
        Self:f_image := l_image
   RETURN Self

    
METHOD getAnimationSize_0() CLASS HackRotationSpriteIndexedAnimation
        RETURN ::getSize_0()

    
METHOD paintFrame_4(l_g, l_frame, l_x, l_y) CLASS HackRotationSpriteIndexedAnimation
        ::setFrame_1( l_frame )
        ::paintXY_3( l_g, l_x, l_y )
    RETURN NIL

    
METHOD paintXY_3(l_g, l_x, l_y) CLASS HackRotationSpriteIndexedAnimation
        Self:f_sprite:setPosition_2( l_x, l_y )
        ::paint_1( l_g )
    RETURN NIL

    
METHOD paint_1(l_g) CLASS HackRotationSpriteIndexedAnimation
        Self:f_sprite:paint_1( l_g )
    RETURN NIL

    
METHOD nextRotation_0() CLASS HackRotationSpriteIndexedAnimation
        Self:f_sprite:nextFrame_0()
    RETURN NIL

    
METHOD previousRotation_0() CLASS HackRotationSpriteIndexedAnimation
        Self:f_sprite:prevFrame_0()
    RETURN NIL

    
METHOD getSize_0() CLASS HackRotationSpriteIndexedAnimation
        RETURN Self:f_sprite:getRawFrameCount_0()

    
METHOD setFrame_1(l_frame) CLASS HackRotationSpriteIndexedAnimation
        Self:f_sprite:setFrame_1( l_frame )
    RETURN NIL

    
METHOD getFrame_0() CLASS HackRotationSpriteIndexedAnimation
        RETURN Self:f_sprite:getFrame_0()

    
METHOD setSequence_1(l_sequence) CLASS HackRotationSpriteIndexedAnimation
    RETURN NIL

    
METHOD getSequence_0() CLASS HackRotationSpriteIndexedAnimation
        RETURN PrimitiveIntUtil_jcls():getArrayInstance_0()



