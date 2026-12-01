// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS ImageArrayRotationAnimationCache_60e3adea6a INHERIT JObject
   MESSAGE initFields_ImageArrayRotationAni_3b3ea57516 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ImageArrayRotationAnimatio_3093fe1540 METHOD jm2()
   METHOD getInstance_1(l_key)
ENDCLASS

CREATE CLASS ImageArrayRotationAnimationCache_60e3adea6a_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageArrayRotationAnimationCache_60e3adea6a_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageArrayRotationAnimationCache_60e3adea6a_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageArrayRotationAnimationCache_60e3adea6a_jstatics
   RETURN Self

METHOD jm1() CLASS ImageArrayRotationAnimationCache_60e3adea6a
   ImageArrayRotationAnimationCache_60e3adea6a_jcls()
   RETURN Self

METHOD jifaces() CLASS ImageArrayRotationAnimationCache_60e3adea6a
   RETURN " CacheableInterfaceFactoryInterface " + ::JObject:jifaces()

METHOD jm2() CLASS ImageArrayRotationAnimationCache_60e3adea6a
   ::JObject:jinit_JObject_0()
   ::initFields_ImageArrayRotationAni_3b3ea57516()
   RETURN Self

    
METHOD getInstance_1(l_key) CLASS ImageArrayRotationAnimationCache_60e3adea6a
        RETURN ImageArrayRotationAnimationCacheable():jinit_ImageArrayRotationAnimationCacheable_2( l_key, AnimationBehavior_jcls():getInstance_0() )



