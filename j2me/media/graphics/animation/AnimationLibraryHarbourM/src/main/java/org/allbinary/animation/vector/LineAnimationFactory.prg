// Generated Code Do Not Modify
// package org.allbinary.animation.vector
#include "hbclass.ch"

CREATE CLASS LineAnimationFactory INHERIT JObject
   VAR f_basicColor
   METHOD initFields_LineAnimationFactory()
   METHOD jifaces()
   METHOD jinit_LineAnimationFactory_1(l_basicColor)
   METHOD getInstance_1(l_instanceId)
   METHOD setInitialScale_1(l_scaleProperties)
ENDCLASS

CREATE CLASS LineAnimationFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LineAnimationFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LineAnimationFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LineAnimationFactory_jstatics
   RETURN Self

METHOD initFields_LineAnimationFactory() CLASS LineAnimationFactory
   LineAnimationFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS LineAnimationFactory
   RETURN " AnimationInterfaceFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_LineAnimationFactory_1(l_basicColor) CLASS LineAnimationFactory
   ::JObject:jinit_JObject_0()
   ::initFields_LineAnimationFactory()
        Self:f_basicColor := l_basicColor
   RETURN Self

    
METHOD getInstance_1(l_instanceId) CLASS LineAnimationFactory
        RETURN LineAnimation():jinit_LineAnimation_1( Self:f_basicColor )

    
METHOD setInitialScale_1(l_scaleProperties) CLASS LineAnimationFactory
    RETURN NIL



