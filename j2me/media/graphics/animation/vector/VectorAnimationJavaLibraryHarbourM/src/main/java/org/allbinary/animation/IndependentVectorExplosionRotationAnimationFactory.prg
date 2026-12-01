// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS IndependentVectorExplosionRotati_a6b9e767a1 INHERIT JObject
   VAR f_framePoints
   VAR f_vectorInfo
   VAR f_basicColor
   VAR f_vectorAnimationFactoryInterface
   VAR f_vectorExplosionGenerator
   MESSAGE initFields_IndependentVectorExpl_d2e859ad4d METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_IndependentVectorExplosion_1079bf45fa METHOD jm2(l_vectorInfo, l_basicColor, l_vectorAnimationFactoryInterface)
   METHOD init_0()
   MESSAGE getInstanceAnimation_1 METHOD jm3(l_animationInterface)
ENDCLASS

CREATE CLASS IndependentVectorExplosionRotati_a6b9e767a1_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION IndependentVectorExplosionRotati_a6b9e767a1_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := IndependentVectorExplosionRotati_a6b9e767a1_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS IndependentVectorExplosionRotati_a6b9e767a1_jstatics
   RETURN Self

METHOD jm1() CLASS IndependentVectorExplosionRotati_a6b9e767a1
   IndependentVectorExplosionRotati_a6b9e767a1_jcls()
    ::f_framePoints := NullUtil_jcls():getInstance_0():f_NULL_INT_ARRAY_ARRAY_ARRAY
    ::f_vectorExplosionGenerator := VectorExplosionGenerator_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS IndependentVectorExplosionRotati_a6b9e767a1
   RETURN " ProceduralAnimationInterfaceFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2(l_vectorInfo, l_basicColor, l_vectorAnimationFactoryInterface) CLASS IndependentVectorExplosionRotati_a6b9e767a1
   ::JObject:jinit_JObject_0()
   ::initFields_IndependentVectorExpl_d2e859ad4d()
        Self:f_vectorInfo := l_vectorInfo
        Self:f_basicColor := l_basicColor
        Self:f_vectorAnimationFactoryInterface := l_vectorAnimationFactoryInterface
        ::init_0()
   RETURN Self

    
METHOD init_0() CLASS IndependentVectorExplosionRotati_a6b9e767a1
        Self:f_framePoints := VectorRotationGenerator_jcls():getInstance_0():getInstance_1( Self:f_vectorInfo )
    RETURN NIL

    
METHOD jm3(l_animationInterface) CLASS IndependentVectorExplosionRotati_a6b9e767a1
   LOCAL l_frame, l_rotationAnimationInterface, l_points
        l_frame := 0
        IF ( l_animationInterface != NIL )
            l_rotationAnimationInterface := l_animationInterface
            l_frame := l_rotationAnimationInterface:getFrame_0()
        ENDIF
        l_points := Self:f_vectorExplosionGenerator:getInstance_3( Self:f_framePoints[ l_frame + 1 ], 6, Self:f_vectorExplosionGenerator:f_ROTATION )
        RETURN Self:f_vectorAnimationFactoryInterface:getInstance_2( l_points, Self:f_basicColor )



