// Generated Code Do Not Modify
// package org.allbinary.emulator
#include "hbclass.ch"

CREATE CLASS InitEmulatorFactory INHERIT JObject
   VAR f_initEmulator INIT .F.
   METHOD initFields_InitEmulatorFactory()
   METHOD jinit_InitEmulatorFactory_0()
   METHOD setInitEmulator_1(l_initEmulator)
   METHOD isInitEmulator_0()
ENDCLASS

CREATE CLASS InitEmulatorFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION InitEmulatorFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InitEmulatorFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InitEmulatorFactory_jstatics
    ::f_instance := InitEmulatorFactory():jinit_InitEmulatorFactory_0()
   RETURN Self

METHOD initFields_InitEmulatorFactory() CLASS InitEmulatorFactory
   InitEmulatorFactory_jcls()
    ::f_initEmulator := .F.
   RETURN Self

METHOD jinit_InitEmulatorFactory_0() CLASS InitEmulatorFactory
   ::JObject:jinit_JObject_0()
   ::initFields_InitEmulatorFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS InitEmulatorFactory_jstatics
        RETURN InitEmulatorFactory_jcls():f_instance

    
METHOD setInitEmulator_1(l_initEmulator) CLASS InitEmulatorFactory
        Self:f_initEmulator := l_initEmulator
    RETURN NIL

    
METHOD isInitEmulator_0() CLASS InitEmulatorFactory
        RETURN Self:f_initEmulator



