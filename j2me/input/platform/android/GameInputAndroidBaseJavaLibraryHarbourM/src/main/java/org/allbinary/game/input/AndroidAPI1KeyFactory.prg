// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS AndroidAPI1KeyFactory INHERIT AndroidKeyFactory
   METHOD initFields_AndroidAPI1KeyFactory()
   METHOD jinit_AndroidAPI1KeyFactory_0()
ENDCLASS

CREATE CLASS AndroidAPI1KeyFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AndroidAPI1KeyFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AndroidAPI1KeyFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AndroidAPI1KeyFactory_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD initFields_AndroidAPI1KeyFactory() CLASS AndroidAPI1KeyFactory
   AndroidAPI1KeyFactory_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS AndroidAPI1KeyFactory_jstatics
        IF ( JR_Eq( AndroidAPI1KeyFactory_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            AndroidAPI1KeyFactory_jcls():f_instance := AndroidAPI1KeyFactory():jinit_AndroidAPI1KeyFactory_0()
        ENDIF
        RETURN AndroidAPI1KeyFactory_jcls():f_instance

    
METHOD jinit_AndroidAPI1KeyFactory_0() CLASS AndroidAPI1KeyFactory
   ::AndroidKeyFactory:jinit_AndroidKeyFactory_0()
   ::initFields_AndroidAPI1KeyFactory()
   RETURN Self



