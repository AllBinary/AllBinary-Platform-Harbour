// Generated Code Do Not Modify
// package org.osgi.framework
#include "hbclass.ch"

CREATE CLASS BundleActivator INHERIT JObject
   METHOD jinit_BundleActivator_0()
ENDCLASS

CREATE CLASS BundleActivator_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BundleActivator_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BundleActivator_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BundleActivator_jstatics
   RETURN Self

METHOD jinit_BundleActivator_0() CLASS BundleActivator
   RETURN Self



