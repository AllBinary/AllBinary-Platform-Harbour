// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS TimedVectorAnimation INHERIT VectorAnimation
   VAR f_timeElapsedHelper
   METHOD initFields_TimedVectorAnimation()
   METHOD jinit_TimedVectorAnimation_3(l_currentPoints, l_basicColor, l_animationBehavior)
   METHOD nextFrame_0()
ENDCLASS

CREATE CLASS TimedVectorAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TimedVectorAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TimedVectorAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TimedVectorAnimation_jstatics
   RETURN Self

METHOD initFields_TimedVectorAnimation() CLASS TimedVectorAnimation
   TimedVectorAnimation_jcls()
    ::f_timeElapsedHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 200 )
   RETURN Self

    
METHOD jinit_TimedVectorAnimation_3(l_currentPoints, l_basicColor, l_animationBehavior) CLASS TimedVectorAnimation
        ::VectorAnimation:jinit_VectorAnimation_3( l_currentPoints, l_basicColor, l_animationBehavior )
        ::initFields_TimedVectorAnimation()
   RETURN Self

    
METHOD nextFrame_0() CLASS TimedVectorAnimation
        IF Self:f_timeElapsedHelper:isTime_1( GameTickTimeDelayHelperFactory_jcls():getInstance_0():f_startTime )
            ::VectorAnimation:nextFrame_0()
        ENDIF
    RETURN NIL



