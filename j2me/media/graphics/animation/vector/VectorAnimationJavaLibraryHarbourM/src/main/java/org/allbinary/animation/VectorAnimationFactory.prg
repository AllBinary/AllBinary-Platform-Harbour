// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS VectorAnimationFactory INHERIT JObject
   METHOD initFields_VectorAnimationFactory()
   METHOD jifaces()
   METHOD jinit_VectorAnimationFactory_0()
   METHOD getInstance_2(l_points, l_basicColor)
ENDCLASS

CREATE CLASS VectorAnimationFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION VectorAnimationFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := VectorAnimationFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS VectorAnimationFactory_jstatics
   RETURN Self

METHOD initFields_VectorAnimationFactory() CLASS VectorAnimationFactory
   VectorAnimationFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS VectorAnimationFactory
   RETURN " VectorAnimationFactoryInterface " + ::JObject:jifaces()

METHOD jinit_VectorAnimationFactory_0() CLASS VectorAnimationFactory
   ::JObject:jinit_JObject_0()
   ::initFields_VectorAnimationFactory()
   RETURN Self

    
METHOD getInstance_2(l_points, l_basicColor) CLASS VectorAnimationFactory
        RETURN VectorAnimation():jinit_VectorAnimation_3( l_points, l_basicColor, AnimationBehavior_jcls():getInstance_0() )



