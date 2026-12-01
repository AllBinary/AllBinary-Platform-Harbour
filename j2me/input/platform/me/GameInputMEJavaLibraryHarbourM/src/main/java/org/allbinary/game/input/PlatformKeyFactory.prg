// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS PlatformKeyFactory INHERIT JObject
   METHOD initFields_PlatformKeyFactory()
   METHOD jinit_PlatformKeyFactory_0()
   METHOD getString_1(l_keyCode)
   METHOD isSubmission_1(l_input)
   METHOD isDelete_1(l_input)
   METHOD isBackSpace_1(l_input)
   METHOD isLeft_1(l_input)
   METHOD isRight_1(l_input)
   METHOD isUp_1(l_input)
   METHOD isDown_1(l_input)
   METHOD isEnter_1(l_input)
ENDCLASS

CREATE CLASS PlatformKeyFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION PlatformKeyFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PlatformKeyFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PlatformKeyFactory_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD initFields_PlatformKeyFactory() CLASS PlatformKeyFactory
   PlatformKeyFactory_jcls()
   RETURN Self

METHOD jinit_PlatformKeyFactory_0() CLASS PlatformKeyFactory
   ::JObject:jinit_JObject_0()
   ::initFields_PlatformKeyFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS PlatformKeyFactory_jstatics
        IF ( JR_Eq( PlatformKeyFactory_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            PlatformKeyFactory_jcls():f_instance := PlatformKeyFactory():jinit_PlatformKeyFactory_0()
        ENDIF
        RETURN PlatformKeyFactory_jcls():f_instance

    
METHOD getString_1(l_keyCode) CLASS PlatformKeyFactory
        RETURN J2MEGameKey_jcls():getString_1( l_keyCode )

    
METHOD isSubmission_1(l_input) CLASS PlatformKeyFactory
        RETURN J2MEKeyFactory_jcls():getInstance_0():isSubmission_1( l_input )

    
METHOD isDelete_1(l_input) CLASS PlatformKeyFactory
        RETURN J2MEKeyFactory_jcls():getInstance_0():isDelete_1( l_input )

    
METHOD isBackSpace_1(l_input) CLASS PlatformKeyFactory
        RETURN J2MEKeyFactory_jcls():getInstance_0():isBackSpace_1( l_input )

    
METHOD isLeft_1(l_input) CLASS PlatformKeyFactory
        RETURN J2MEKeyFactory_jcls():getInstance_0():isLeft_1( l_input )

    
METHOD isRight_1(l_input) CLASS PlatformKeyFactory
        RETURN J2MEKeyFactory_jcls():getInstance_0():isRight_1( l_input )

    
METHOD isUp_1(l_input) CLASS PlatformKeyFactory
        RETURN J2MEKeyFactory_jcls():getInstance_0():isUp_1( l_input )

    
METHOD isDown_1(l_input) CLASS PlatformKeyFactory
        RETURN J2MEKeyFactory_jcls():getInstance_0():isDown_1( l_input )

    
METHOD isEnter_1(l_input) CLASS PlatformKeyFactory
        RETURN J2MEKeyFactory_jcls():getInstance_0():isEnter_1( l_input )



