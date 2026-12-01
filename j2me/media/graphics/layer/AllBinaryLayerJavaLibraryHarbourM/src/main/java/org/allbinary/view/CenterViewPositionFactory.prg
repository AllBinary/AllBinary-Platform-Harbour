// Generated Code Do Not Modify
// package org.allbinary.view
#include "hbclass.ch"

CREATE CLASS CenterViewPositionFactory INHERIT CenterStaticViewPositionFactory
   METHOD initFields_CenterViewPositionFactory()
   METHOD jinit_CenterViewPositionFactory_0()
ENDCLASS

CREATE CLASS CenterViewPositionFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CenterViewPositionFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CenterViewPositionFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CenterViewPositionFactory_jstatics
   RETURN Self

METHOD initFields_CenterViewPositionFactory() CLASS CenterViewPositionFactory
   CenterViewPositionFactory_jcls()
   RETURN Self

METHOD jinit_CenterViewPositionFactory_0() CLASS CenterViewPositionFactory
   ::CenterStaticViewPositionFactory:jinit_CenterStaticViewPositionFactory_0()
   ::initFields_CenterViewPositionFactory()
   RETURN Self



