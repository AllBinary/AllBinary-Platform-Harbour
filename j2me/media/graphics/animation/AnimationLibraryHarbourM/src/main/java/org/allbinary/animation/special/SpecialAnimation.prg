// Generated Code Do Not Modify
// package org.allbinary.animation.special
#include "hbclass.ch"

CREATE CLASS SpecialAnimation INHERIT IndexedAnimation
   METHOD initFields_SpecialAnimation()
   METHOD jifaces()
   METHOD jinit_SpecialAnimation_1(l_animationBehavior)
   METHOD nextFrame_0()
   METHOD setLastFrame_0()
   METHOD isComplete_0()
   METHOD open_0()
   METHOD close_0()
   METHOD process_0()
ENDCLASS

CREATE CLASS SpecialAnimation_jstatics
   VAR f_NULL_SPECIAL_ANIMATION
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION SpecialAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpecialAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpecialAnimation_jstatics
    ::f_NULL_SPECIAL_ANIMATION := SpecialAnimation():jinit_SpecialAnimation_1( IndexedAnimationBehavior():jinit_IndexedAnimationBehavior_2( 1, 250 ) )
   RETURN Self

METHOD initFields_SpecialAnimation() CLASS SpecialAnimation
   SpecialAnimation_jcls()
   RETURN Self

METHOD jifaces() CLASS SpecialAnimation
   RETURN " SpecialAnimationInterface " + ::IndexedAnimation:jifaces()

    
METHOD getInstance_0() CLASS SpecialAnimation_jstatics
        RETURN SpecialAnimation_jcls():f_NULL_SPECIAL_ANIMATION

    
METHOD jinit_SpecialAnimation_1(l_animationBehavior) CLASS SpecialAnimation
        ::IndexedAnimation:jinit_IndexedAnimation_1( l_animationBehavior )
        ::initFields_SpecialAnimation()
   RETURN Self

    
METHOD nextFrame_0() CLASS SpecialAnimation
   LOCAL l_indexedAnimationBehavior
        l_indexedAnimationBehavior := (Self:f_animationBehaviorP)
        l_indexedAnimationBehavior:f_loopIndex++
    RETURN NIL

    
METHOD setLastFrame_0() CLASS SpecialAnimation
    RETURN NIL

    
METHOD isComplete_0() CLASS SpecialAnimation
        RETURN .F.

    
METHOD open_0() CLASS SpecialAnimation
    RETURN NIL

    
METHOD close_0() CLASS SpecialAnimation
    RETURN NIL

    
METHOD process_0() CLASS SpecialAnimation
    RETURN NIL



