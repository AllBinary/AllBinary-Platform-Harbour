// Generated Code Do Not Modify
// package org.allbinary.animation.caption
#include "hbclass.ch"

CREATE CLASS CaptionAnimationHelper INHERIT CaptionAnimationHelperBase
   VAR f_timeHelper
   VAR f_textAnimation
   VAR f_captionAnimation
   VAR f_animation
   METHOD initFields_CaptionAnimationHelper()
   METHOD jinit_CaptionAnimationHelper_5(l_captionAnimation, l_captionDx, l_captionDy, l_dx, l_dy)
   METHOD isShowing_0()
   METHOD tick_0()
   METHOD update_2(l_message, l_basicColor)
   METHOD paintXY_3(l_graphics, l_x, l_y)
ENDCLASS

CREATE CLASS CaptionAnimationHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CaptionAnimationHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CaptionAnimationHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CaptionAnimationHelper_jstatics
   RETURN Self

METHOD initFields_CaptionAnimationHelper() CLASS CaptionAnimationHelper
   CaptionAnimationHelper_jcls()
    ::f_timeHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 620 )
    ::f_textAnimation := TextAnimation():jinit_TextAnimation_2( StringUtil_jcls():getInstance_0():f_EMPTY_STRING, AnimationBehavior_jcls():getInstance_0() )
    ::f_animation := NullAnimationFactory_jcls():getFactoryInstance_0():getInstance_1( 0 )
   RETURN Self

    
METHOD jinit_CaptionAnimationHelper_5(l_captionAnimation, l_captionDx, l_captionDy, l_dx, l_dy) CLASS CaptionAnimationHelper
   ::CaptionAnimationHelperBase:jinit_CaptionAnimationHelperBase_0()
   ::initFields_CaptionAnimationHelper()
        Self:f_captionAnimation := CaptionAnimation():jinit_CaptionAnimation_6( l_captionAnimation, Self:f_textAnimation, l_captionDx, l_captionDy, l_dx, l_dy )
   RETURN Self

    
METHOD isShowing_0() CLASS CaptionAnimationHelper
        IF ( JR_Eq( Self:f_animation, Self:f_captionAnimation ) )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD tick_0() CLASS CaptionAnimationHelper
        IF Self:f_timeHelper:isTime_1( GameTickTimeDelayHelperFactory_jcls():getInstance_0():f_startTime )
            Self:f_animation := NullAnimationFactory_jcls():getFactoryInstance_0():getInstance_1( 0 )
        ENDIF
    RETURN NIL

    
METHOD update_2(l_message, l_basicColor) CLASS CaptionAnimationHelper
        Self:f_textAnimation:setBasicColorP_1( l_basicColor )
        Self:f_textAnimation:setText_1( l_message )
        Self:f_animation := Self:f_captionAnimation
        Self:f_timeHelper:setStartTimeTNT_0()
    RETURN NIL

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS CaptionAnimationHelper
        Self:f_animation:paintXY_3( l_graphics, l_x, l_y )
    RETURN NIL



