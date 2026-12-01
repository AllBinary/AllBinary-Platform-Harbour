// Generated Code Do Not Modify
// package org.allbinary.animation.caption
#include "hbclass.ch"

CREATE CLASS CaptionIndexedAnimation INHERIT IndexedAnimation
   VAR f_animationInterface
   VAR f_movieIndexedAnimationInterface
   VAR f_captionDx INIT 0
   VAR f_captionDy INIT 0
   VAR f_dx INIT 0
   VAR f_dy INIT 0
   VAR f_time INIT 0
   VAR f_END_EVENT
   VAR f_timeDelayHelper
   VAR f_player
   METHOD initFields_CaptionIndexedAnimation()
   METHOD jinit_CaptionIndexedAnimation_9(l_animationInterface, l_movieIndexedAnimationInterface, l_player, l_captionDx, l_captionDy, l_dx, l_dy, l_time, l_animationBehavior)
   METHOD nextFrame_0()
   METHOD isLastFrame_0()
   METHOD previousFrame_0()
   METHOD setFrame_1(l_index)
   METHOD getFrame_0()
   METHOD getSize_0()
   METHOD setSequence_1(l_sequence)
   METHOD getSequence_0()
   METHOD paintXY_3(l_graphics, l_x, l_y)
   METHOD paintThreedXYZ_4(l_graphics, l_x, l_y, l_z)
ENDCLASS

CREATE CLASS CaptionIndexedAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CaptionIndexedAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CaptionIndexedAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CaptionIndexedAnimation_jstatics
   RETURN Self

METHOD initFields_CaptionIndexedAnimation() CLASS CaptionIndexedAnimation
   CaptionIndexedAnimation_jcls()
   RETURN Self

    
METHOD jinit_CaptionIndexedAnimation_9(l_animationInterface, l_movieIndexedAnimationInterface, l_player, l_captionDx, l_captionDy, l_dx, l_dy, l_time, l_animationBehavior) CLASS CaptionIndexedAnimation
   LOCAL l_timePerFrame
        ::IndexedAnimation:jinit_IndexedAnimation_1( l_animationBehavior )
        ::initFields_CaptionIndexedAnimation()
        Self:f_animationInterface := l_animationInterface
        Self:f_movieIndexedAnimationInterface := l_movieIndexedAnimationInterface
        Self:f_captionDx := l_captionDx
        Self:f_captionDy := l_captionDy
        Self:f_dx := l_dx
        Self:f_dy := l_dy
        Self:f_time := l_time
        Self:f_END_EVENT := AllBinaryEventObject():jinit_AllBinaryEventObject_1( Self )
        l_timePerFrame := JR_IDiv( Self:f_time, ::getSize_0() )
        Self:f_timeDelayHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( l_timePerFrame )
        Self:f_player := l_player
        Self:f_player:start_0()
   RETURN Self

    
METHOD nextFrame_0() CLASS CaptionIndexedAnimation
        IF Self:f_timeDelayHelper:isTime_1( GameTickTimeDelayHelperFactory_jcls():getInstance_0():f_startTime )
            Self:f_movieIndexedAnimationInterface:nextFrame_0()
        ENDIF
        IF ::isLastFrame_0()
            AnimationEventHandler_jcls():getInstance_0():fireEvent_1( Self:f_END_EVENT )
        ENDIF
    RETURN NIL

    
METHOD isLastFrame_0() CLASS CaptionIndexedAnimation
        IF ( JR_Eq( Self:f_movieIndexedAnimationInterface:getFrame_0(), JR_I32( ::getSize_0() - 1 ) ) )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD previousFrame_0() CLASS CaptionIndexedAnimation
        Self:f_movieIndexedAnimationInterface:previousFrame_0()
    RETURN NIL

    
METHOD setFrame_1(l_index) CLASS CaptionIndexedAnimation
        Self:f_movieIndexedAnimationInterface:setFrame_1( l_index )
    RETURN NIL

    
METHOD getFrame_0() CLASS CaptionIndexedAnimation
        RETURN Self:f_movieIndexedAnimationInterface:getFrame_0()

    
METHOD getSize_0() CLASS CaptionIndexedAnimation
        RETURN Self:f_movieIndexedAnimationInterface:getSize_0()

    
METHOD setSequence_1(l_sequence) CLASS CaptionIndexedAnimation
    RETURN NIL

    
METHOD getSequence_0() CLASS CaptionIndexedAnimation
        RETURN PrimitiveIntUtil_jcls():getArrayInstance_0()

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS CaptionIndexedAnimation
        Self:f_animationInterface:paintXY_3( l_graphics, JR_I32( l_x + Self:f_captionDx ), JR_I32( l_y + Self:f_captionDy ) )
        Self:f_movieIndexedAnimationInterface:paintXY_3( l_graphics, JR_I32( JR_I32( l_x + Self:f_captionDx ) + Self:f_dx ), JR_I32( JR_I32( l_y + Self:f_captionDy ) + Self:f_dy ) )
    RETURN NIL

    
METHOD paintThreedXYZ_4(l_graphics, l_x, l_y, l_z) CLASS CaptionIndexedAnimation
        Self:f_animationInterface:paintThreedXYZ_4( l_graphics, JR_I32( l_x + Self:f_captionDx ), JR_I32( l_y + Self:f_captionDy ), l_z )
        Self:f_movieIndexedAnimationInterface:paintThreedXYZ_4( l_graphics, JR_I32( JR_I32( l_x + Self:f_captionDx ) + Self:f_dx ), JR_I32( JR_I32( l_y + Self:f_captionDy ) + Self:f_dy ), l_z )
    RETURN NIL



