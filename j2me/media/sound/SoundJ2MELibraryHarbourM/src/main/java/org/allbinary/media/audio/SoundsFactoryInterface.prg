// Generated Code Do Not Modify
// package org.allbinary.media.audio
#include "hbclass.ch"

CREATE CLASS SoundsFactoryInterface INHERIT JObject
   METHOD jinit_SoundsFactoryInterface_0()
   METHOD init_0()
   METHOD getSoundInterfaceArray_0()
   METHOD setInitialized_1(l_initialized)
   METHOD isInitialized_0()
ENDCLASS

CREATE CLASS SoundsFactoryInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SoundsFactoryInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SoundsFactoryInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SoundsFactoryInterface_jstatics
   RETURN Self

METHOD jinit_SoundsFactoryInterface_0() CLASS SoundsFactoryInterface
   RETURN Self

    
METHOD init_0() CLASS SoundsFactoryInterface
   Break( JR_AbstractMethod( "init" ) )
   RETURN NIL

    
METHOD getSoundInterfaceArray_0() CLASS SoundsFactoryInterface
   Break( JR_AbstractMethod( "getSoundInterfaceArray" ) )
   RETURN NIL

    
METHOD setInitialized_1(l_initialized) CLASS SoundsFactoryInterface
   Break( JR_AbstractMethod( "setInitialized" ) )
   RETURN NIL

    
METHOD isInitialized_0() CLASS SoundsFactoryInterface
   Break( JR_AbstractMethod( "isInitialized" ) )
   RETURN NIL



