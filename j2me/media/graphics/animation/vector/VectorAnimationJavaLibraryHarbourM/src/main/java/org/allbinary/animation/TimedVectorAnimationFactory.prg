// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS TimedVectorAnimationFactory INHERIT JObject
   MESSAGE initFields_TimedVectorAnimationFactory METHOD jm1()
   METHOD jifaces()
   METHOD jinit_TimedVectorAnimationFactory_0()
   METHOD getInstance_2(l_points, l_basicColor)
ENDCLASS

CREATE CLASS TimedVectorAnimationFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TimedVectorAnimationFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TimedVectorAnimationFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TimedVectorAnimationFactory_jstatics
   RETURN Self

METHOD jm1() CLASS TimedVectorAnimationFactory
   TimedVectorAnimationFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS TimedVectorAnimationFactory
   RETURN " VectorAnimationFactoryInterface " + ::JObject:jifaces()

METHOD jinit_TimedVectorAnimationFactory_0() CLASS TimedVectorAnimationFactory
   ::JObject:jinit_JObject_0()
   ::initFields_TimedVectorAnimationFactory()
   RETURN Self

    
METHOD getInstance_2(l_points, l_basicColor) CLASS TimedVectorAnimationFactory
        RETURN TimedVectorAnimation():jinit_TimedVectorAnimation_3( l_points, l_basicColor, AnimationBehavior_jcls():getInstance_0() )



