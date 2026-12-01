// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.licensing
#include "hbclass.ch"

CREATE CLASS LockableFeatureFactory INHERIT JObject
   VAR f_list
   METHOD initFields_LockableFeatureFactory()
   METHOD jinit_LockableFeatureFactory_0()
   METHOD getList_0()
ENDCLASS

CREATE CLASS LockableFeatureFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION LockableFeatureFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LockableFeatureFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LockableFeatureFactory_jstatics
    ::f_instance := LockableFeatureFactory():jinit_LockableFeatureFactory_0()
   RETURN Self

METHOD initFields_LockableFeatureFactory() CLASS LockableFeatureFactory
   LockableFeatureFactory_jcls()
    ::f_list := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

METHOD jinit_LockableFeatureFactory_0() CLASS LockableFeatureFactory
   ::JObject:jinit_JObject_0()
   ::initFields_LockableFeatureFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS LockableFeatureFactory_jstatics
        RETURN LockableFeatureFactory_jcls():f_instance

    
METHOD getList_0() CLASS LockableFeatureFactory
        RETURN Self:f_list



