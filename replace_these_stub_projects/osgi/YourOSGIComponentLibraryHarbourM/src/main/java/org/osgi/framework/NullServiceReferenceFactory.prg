// Generated Code Do Not Modify
// package org.osgi.framework
#include "hbclass.ch"

CREATE CLASS NullServiceReferenceFactory INHERIT JObject
   VAR f_NULL_SERVICE_REFERENCE
   MESSAGE initFields_NullServiceReferenceFactory METHOD jm1()
   METHOD jinit_NullServiceReferenceFactory_0()
ENDCLASS

CREATE CLASS NullServiceReferenceFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION NullServiceReferenceFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullServiceReferenceFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullServiceReferenceFactory_jstatics
    ::f_instance := NullServiceReferenceFactory():jinit_NullServiceReferenceFactory_0()
   RETURN Self

METHOD jm1() CLASS NullServiceReferenceFactory
   NullServiceReferenceFactory_jcls()
    ::f_NULL_SERVICE_REFERENCE := NullServiceReference():jinit_NullServiceReference_0()
   RETURN Self

METHOD jinit_NullServiceReferenceFactory_0() CLASS NullServiceReferenceFactory
   ::JObject:jinit_JObject_0()
   ::initFields_NullServiceReferenceFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS NullServiceReferenceFactory_jstatics
        RETURN NullServiceReferenceFactory_jcls():f_instance



