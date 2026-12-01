// Generated Code Do Not Modify
// package org.allbinary.animation.compound
#include "hbclass.ch"

CREATE CLASS CompoundAnimationInterfaceFactory INHERIT JObject
   VAR f_basicAnimationInterfaceFactory_10d2b0c56b
   VAR f_animationBehaviorFactory
   MESSAGE initFields_CompoundAnimationInterfaceFactory METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_CompoundAnimationInterfaceFactory_2 METHOD jm2(l_basicAnimationInterfaceFactory_22c2b1fd3f, l_animationBehaviorFactory)
   METHOD getInstance_1(l_instanceId)
   METHOD createArray_1(l_size)
   METHOD createAnimation_1(l_animationInterfaceArray)
   MESSAGE getBasicAnimationInterfaceFactor_0504ac66c9 METHOD jm3()
   METHOD setInitialScale_1(l_scaleProperties)
ENDCLASS

CREATE CLASS CompoundAnimationInterfaceFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CompoundAnimationInterfaceFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CompoundAnimationInterfaceFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CompoundAnimationInterfaceFactory_jstatics
   RETURN Self

METHOD jm1() CLASS CompoundAnimationInterfaceFactory
   CompoundAnimationInterfaceFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS CompoundAnimationInterfaceFactory
   RETURN " AnimationInterfaceFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2(l_basicAnimationInterfaceFactory_22c2b1fd3f, l_animationBehaviorFactory) CLASS CompoundAnimationInterfaceFactory
   ::JObject:jinit_JObject_0()
   ::initFields_CompoundAnimationInterfaceFactory()
        Self:f_basicAnimationInterfaceFactory_10d2b0c56b := l_basicAnimationInterfaceFactory_22c2b1fd3f
        Self:f_animationBehaviorFactory := l_animationBehaviorFactory
   RETURN Self

    
METHOD getInstance_1(l_instanceId) CLASS CompoundAnimationInterfaceFactory
   LOCAL l_size, l_animationInterfaceArray, l_index, jvforN67165
        l_size := Len( Self:f_basicAnimationInterfaceFactory_10d2b0c56b )
        l_animationInterfaceArray := ::createArray_1( l_size )
        l_index := 0
        jvforN67165 := .T.
        DO WHILE IIF( jvforN67165, ( jvforN67165 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_animationInterfaceArray[ l_index + 1 ] := Self:f_basicAnimationInterfaceFactory_10d2b0c56b[ l_index + 1 ]:getInstance_1( l_instanceId )
        ENDDO
        RETURN ::createAnimation_1( l_animationInterfaceArray )

    
METHOD createArray_1(l_size) CLASS CompoundAnimationInterfaceFactory
        RETURN NullAnimationFactory_jcls():getFactoryInstance_0():f_EMPTY_ARRAY

    
METHOD createAnimation_1(l_animationInterfaceArray) CLASS CompoundAnimationInterfaceFactory
        RETURN NullAnimationFactory_jcls():getFactoryInstance_0():getInstance_1( 0 )

    
METHOD jm3() CLASS CompoundAnimationInterfaceFactory
        RETURN Self:f_basicAnimationInterfaceFactory_10d2b0c56b

    
METHOD setInitialScale_1(l_scaleProperties) CLASS CompoundAnimationInterfaceFactory
   LOCAL l_size, l_index, jvforN67697
        l_size := Len( Self:f_basicAnimationInterfaceFactory_10d2b0c56b )
        l_index := 0
        jvforN67697 := .T.
        DO WHILE IIF( jvforN67697, ( jvforN67697 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            Self:f_basicAnimationInterfaceFactory_10d2b0c56b[ l_index + 1 ]:setInitialScale_1( l_scaleProperties )
        ENDDO
    RETURN NIL



