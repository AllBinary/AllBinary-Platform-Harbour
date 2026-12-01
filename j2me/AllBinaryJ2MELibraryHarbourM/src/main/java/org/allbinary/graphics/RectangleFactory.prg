// Generated Code Do Not Modify
// package org.allbinary.graphics
#include "hbclass.ch"

CREATE CLASS RectangleFactory INHERIT JObject
   METHOD initFields_RectangleFactory()
   METHOD jinit_RectangleFactory_0()
ENDCLASS

CREATE CLASS RectangleFactory_jstatics
   VAR f_SINGLETON
   VAR f_ARRAY_OF_ARRAYS
   METHOD jclinit()
ENDCLASS

FUNCTION RectangleFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RectangleFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RectangleFactory_jstatics
    ::f_SINGLETON := Rectangle():jinit_Rectangle_3( PointFactory_jcls():getInstance_0():f_ZERO_ZERO, 0, 0 )
    ::f_ARRAY_OF_ARRAYS := JR_NewArray2( 0, 0, NIL )
   RETURN Self

METHOD initFields_RectangleFactory() CLASS RectangleFactory
   RectangleFactory_jcls()
   RETURN Self

METHOD jinit_RectangleFactory_0() CLASS RectangleFactory
   ::JObject:jinit_JObject_0()
   ::initFields_RectangleFactory()
   RETURN Self



