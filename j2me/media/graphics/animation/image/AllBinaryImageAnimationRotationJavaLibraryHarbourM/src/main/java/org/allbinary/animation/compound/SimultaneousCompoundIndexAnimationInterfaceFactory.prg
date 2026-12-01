// Generated Code Do Not Modify
// package org.allbinary.animation.compound
#include "hbclass.ch"

CREATE CLASS SimultaneousCompoundIndexAnimati_085fc8302e INHERIT JObject
   VAR f_basicAnimationInterfaceFactory_7c69e4ab85
   VAR f_animationBehaviorFactory
   MESSAGE initFields_SimultaneousCompoundI_348e3a75da METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_SimultaneousCompoundIndexA_a02a901f46 METHOD jm2(l_basicAnimationInterfaceFactory_22c2b1fd3f, l_animationBehaviorFactory)
   METHOD getInstance_1(l_instanceId)
   METHOD getOrCreate_1(l_animationInterfaceArray)
   MESSAGE getBasicAnimationInterfaceFactor_0504ac66c9 METHOD jm3()
   METHOD setInitialScale_1(l_scaleProperties)
ENDCLASS

CREATE CLASS SimultaneousCompoundIndexAnimati_085fc8302e_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SimultaneousCompoundIndexAnimati_085fc8302e_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SimultaneousCompoundIndexAnimati_085fc8302e_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SimultaneousCompoundIndexAnimati_085fc8302e_jstatics
   RETURN Self

METHOD jm1() CLASS SimultaneousCompoundIndexAnimati_085fc8302e
   SimultaneousCompoundIndexAnimati_085fc8302e_jcls()
   RETURN Self

METHOD jifaces() CLASS SimultaneousCompoundIndexAnimati_085fc8302e
   RETURN " AnimationInterfaceFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2(l_basicAnimationInterfaceFactory_22c2b1fd3f, l_animationBehaviorFactory) CLASS SimultaneousCompoundIndexAnimati_085fc8302e
   ::JObject:jinit_JObject_0()
   ::initFields_SimultaneousCompoundI_348e3a75da()
        Self:f_basicAnimationInterfaceFactory_7c69e4ab85 := l_basicAnimationInterfaceFactory_22c2b1fd3f
        Self:f_animationBehaviorFactory := l_animationBehaviorFactory
   RETURN Self

    
METHOD getInstance_1(l_instanceId) CLASS SimultaneousCompoundIndexAnimati_085fc8302e
   LOCAL l_size, l_animationInterfaceArray, l_index, jvforN67752
        l_size := Len( Self:f_basicAnimationInterfaceFactory_7c69e4ab85 )
        l_animationInterfaceArray := JR_NewArray( l_size, NIL )
        l_index := 0
        jvforN67752 := .T.
        DO WHILE IIF( jvforN67752, ( jvforN67752 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_animationInterfaceArray[ l_index + 1 ] := Self:f_basicAnimationInterfaceFactory_7c69e4ab85[ l_index + 1 ]:getInstance_1( l_instanceId )
        ENDDO
        RETURN ::getOrCreate_1( l_animationInterfaceArray )

    
METHOD getOrCreate_1(l_animationInterfaceArray) CLASS SimultaneousCompoundIndexAnimati_085fc8302e
        RETURN SimultaneousCompoundIndexAnimation():jinit_SimultaneousCompoundIndexAnimation_2( l_animationInterfaceArray, Self:f_animationBehaviorFactory:getOrCreateInstance_0() )

    
METHOD jm3() CLASS SimultaneousCompoundIndexAnimati_085fc8302e
        RETURN Self:f_basicAnimationInterfaceFactory_7c69e4ab85

    
METHOD setInitialScale_1(l_scaleProperties) CLASS SimultaneousCompoundIndexAnimati_085fc8302e
    RETURN NIL



