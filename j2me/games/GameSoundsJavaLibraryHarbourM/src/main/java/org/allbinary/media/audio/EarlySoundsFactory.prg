// Generated Code Do Not Modify
// package org.allbinary.media.audio
#include "hbclass.ch"

CREATE CLASS EarlySoundsFactory INHERIT BaseSoundsFactory
   METHOD initFields_EarlySoundsFactory()
   METHOD jinit_EarlySoundsFactory_0()
   METHOD getSoundInterfaceArray_0()
ENDCLASS

CREATE CLASS EarlySoundsFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION EarlySoundsFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := EarlySoundsFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS EarlySoundsFactory_jstatics
    ::f_instance := EarlySoundsFactory():jinit_EarlySoundsFactory_0()
   RETURN Self

METHOD initFields_EarlySoundsFactory() CLASS EarlySoundsFactory
   EarlySoundsFactory_jcls()
   RETURN Self

METHOD jinit_EarlySoundsFactory_0() CLASS EarlySoundsFactory
   ::BaseSoundsFactory:jinit_BaseSoundsFactory_0()
   ::initFields_EarlySoundsFactory()
   RETURN Self

    
METHOD getSoundInterfaceArray_0() CLASS EarlySoundsFactory
   LOCAL l_soundInterfaceArray, l_index
        l_soundInterfaceArray := JR_NewArray( 2, NIL )
        l_index := 0
        l_soundInterfaceArray[ ( l_index++ ) + 1 ] := SelectSound_jcls():getInstance_0()
        l_soundInterfaceArray[ ( l_index++ ) + 1 ] := ErrorSound_jcls():getInstance_0()
        RETURN l_soundInterfaceArray

    
METHOD getInstance_0() CLASS EarlySoundsFactory_jstatics
        RETURN EarlySoundsFactory_jcls():f_instance



