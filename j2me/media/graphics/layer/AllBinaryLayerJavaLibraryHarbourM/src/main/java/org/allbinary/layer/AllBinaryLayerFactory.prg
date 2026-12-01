// Generated Code Do Not Modify
// package org.allbinary.layer
#include "hbclass.ch"

CREATE CLASS AllBinaryLayerFactory INHERIT JObject
   VAR f_rectangle
   METHOD initFields_AllBinaryLayerFactory()
   METHOD jifaces()
   METHOD jinit_AllBinaryLayerFactory_1(l_rectangle)
   METHOD getInstance_0()
ENDCLASS

CREATE CLASS AllBinaryLayerFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AllBinaryLayerFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryLayerFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryLayerFactory_jstatics
   RETURN Self

METHOD initFields_AllBinaryLayerFactory() CLASS AllBinaryLayerFactory
   AllBinaryLayerFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS AllBinaryLayerFactory
   RETURN " AllBinaryLayerFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_AllBinaryLayerFactory_1(l_rectangle) CLASS AllBinaryLayerFactory
   ::JObject:jinit_JObject_0()
   ::initFields_AllBinaryLayerFactory()
        Self:f_rectangle := l_rectangle
   RETURN Self

    
METHOD getInstance_0() CLASS AllBinaryLayerFactory
        RETURN AllBinaryLayer():jinit_AllBinaryLayer_3( StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Self:f_rectangle, ViewPosition_jcls():getInstanceD_0() )



