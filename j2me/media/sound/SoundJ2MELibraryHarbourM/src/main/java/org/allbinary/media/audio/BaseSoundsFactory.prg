// Generated Code Do Not Modify
// package org.allbinary.media.audio
#include "hbclass.ch"

CREATE CLASS BaseSoundsFactory INHERIT JObject
   VAR f_initialized INIT .F.
   METHOD initFields_BaseSoundsFactory()
   METHOD jifaces()
   METHOD jinit_BaseSoundsFactory_0()
   METHOD init_0()
   METHOD getSoundInterfaceArray_0()
   METHOD setInitialized_1(l_initialized)
   METHOD isInitialized_0()
ENDCLASS

CREATE CLASS BaseSoundsFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BaseSoundsFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BaseSoundsFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BaseSoundsFactory_jstatics
   RETURN Self

METHOD initFields_BaseSoundsFactory() CLASS BaseSoundsFactory
   BaseSoundsFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS BaseSoundsFactory
   RETURN " SoundsFactoryInterface " + ::JObject:jifaces()

METHOD jinit_BaseSoundsFactory_0() CLASS BaseSoundsFactory
   ::JObject:jinit_JObject_0()
   ::initFields_BaseSoundsFactory()
   RETURN Self

    
METHOD init_0() CLASS BaseSoundsFactory
    RETURN NIL

    
METHOD getSoundInterfaceArray_0() CLASS BaseSoundsFactory
        RETURN JR_NewArray( 0, NIL )

    
METHOD setInitialized_1(l_initialized) CLASS BaseSoundsFactory
        Self:f_initialized := l_initialized
    RETURN NIL

    
METHOD isInitialized_0() CLASS BaseSoundsFactory
        RETURN Self:f_initialized



