// Generated Code Do Not Modify
// package org.allbinary.input.automation.actions.script
#include "hbclass.ch"

CREATE CLASS JTreeInterfaceFactory INHERIT JObject
   VAR f_jTreeInterface
   METHOD initFields_JTreeInterfaceFactory()
   METHOD jinit_JTreeInterfaceFactory_0()
   METHOD set_1(l_jTreeInterface)
   METHOD getJTreeInterface_0()
ENDCLASS

CREATE CLASS JTreeInterfaceFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION JTreeInterfaceFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := JTreeInterfaceFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS JTreeInterfaceFactory_jstatics
    ::f_instance := JTreeInterfaceFactory():jinit_JTreeInterfaceFactory_0()
   RETURN Self

METHOD initFields_JTreeInterfaceFactory() CLASS JTreeInterfaceFactory
   JTreeInterfaceFactory_jcls()
   RETURN Self

METHOD jinit_JTreeInterfaceFactory_0() CLASS JTreeInterfaceFactory
   ::JObject:jinit_JObject_0()
   ::initFields_JTreeInterfaceFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS JTreeInterfaceFactory_jstatics
        RETURN JTreeInterfaceFactory_jcls():f_instance

    
METHOD set_1(l_jTreeInterface) CLASS JTreeInterfaceFactory
        Self:f_jTreeInterface := l_jTreeInterface
    RETURN NIL

    
METHOD getJTreeInterface_0() CLASS JTreeInterfaceFactory
        RETURN Self:f_jTreeInterface



