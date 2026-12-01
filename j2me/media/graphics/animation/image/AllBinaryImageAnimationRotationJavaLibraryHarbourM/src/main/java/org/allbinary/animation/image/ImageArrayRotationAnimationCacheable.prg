// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS ImageArrayRotationAnimationCacheable INHERIT AdjustedImageArrayRotationAnimation
   MESSAGE initFields_ImageArrayRotationAni_adfbf1e165 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ImageArrayRotationAnimationCacheable_2 METHOD jm2(l_anyType, l_animationBehavior)
   METHOD getKey_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS ImageArrayRotationAnimationCacheable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageArrayRotationAnimationCacheable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageArrayRotationAnimationCacheable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageArrayRotationAnimationCacheable_jstatics
   RETURN Self

METHOD jm1() CLASS ImageArrayRotationAnimationCacheable
   ImageArrayRotationAnimationCacheable_jcls()
   RETURN Self

METHOD jifaces() CLASS ImageArrayRotationAnimationCacheable
   RETURN " CacheableInterface " + ::AdjustedImageArrayRotationAnimation:jifaces()

    
METHOD jm2(l_anyType, l_animationBehavior) CLASS ImageArrayRotationAnimationCacheable
        ::AdjustedImageArrayRotationAnimation:jinit_AdjustedImageArrayRotationAnimation_6( (l_anyType):getImageArray_0(), (l_anyType):getAngleInfoP_0(), (l_anyType):getTotalAngle_0(), (l_anyType):getDx_0(), (l_anyType):getDy_0(), l_animationBehavior )
        ::initFields_ImageArrayRotationAni_adfbf1e165()
   RETURN Self

    
METHOD getKey_0() CLASS ImageArrayRotationAnimationCacheable
        RETURN NullUtil_jcls():getInstance_0():f_NULL_OBJECT

    
METHOD toString_0() CLASS ImageArrayRotationAnimationCacheable
        RETURN StringUtil_jcls():getInstance_0():f_EMPTY_STRING



