// Generated Code Do Not Modify
// package org.osgi.framework
#include "hbclass.ch"

CREATE CLASS BundleException INHERIT Exception
   METHOD initFields_BundleException()
   METHOD jinit_BundleException_0()
ENDCLASS

CREATE CLASS BundleException_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BundleException_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BundleException_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BundleException_jstatics
   RETURN Self

METHOD initFields_BundleException() CLASS BundleException
   BundleException_jcls()
   RETURN Self

METHOD jinit_BundleException_0() CLASS BundleException
   ::Exception:jinit_Exception_0()
   ::initFields_BundleException()
   RETURN Self



