// Generated Code Do Not Modify
// package org.allbinary.android
#include "hbclass.ch"

CREATE CLASS AndroidInfoFactory INHERIT JObject
   VAR f_version INIT 0
   METHOD initFields_AndroidInfoFactory()
   METHOD jinit_AndroidInfoFactory_0()
   METHOD getVersion_0()
ENDCLASS

CREATE CLASS AndroidInfoFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AndroidInfoFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AndroidInfoFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AndroidInfoFactory_jstatics
    ::f_instance := AndroidInfoFactory():jinit_AndroidInfoFactory_0()
   RETURN Self

METHOD initFields_AndroidInfoFactory() CLASS AndroidInfoFactory
   AndroidInfoFactory_jcls()
    ::f_version := Integer_jcls():parseInt_1( Build_jcls():f_VERSION:f_SDK )
   RETURN Self

METHOD jinit_AndroidInfoFactory_0() CLASS AndroidInfoFactory
   ::JObject:jinit_JObject_0()
   ::initFields_AndroidInfoFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS AndroidInfoFactory_jstatics
        RETURN AndroidInfoFactory_jcls():f_instance

    
METHOD getVersion_0() CLASS AndroidInfoFactory
        RETURN Self:f_version



