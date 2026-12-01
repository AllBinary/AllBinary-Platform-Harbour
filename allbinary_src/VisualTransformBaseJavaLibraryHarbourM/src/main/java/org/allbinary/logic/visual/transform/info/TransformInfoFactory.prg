// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.info
#include "hbclass.ch"

CREATE CLASS TransformInfoFactory INHERIT JObject
   METHOD initFields_TransformInfoFactory()
   METHOD jinit_TransformInfoFactory_0()
   METHOD getInstance_0()
ENDCLASS

CREATE CLASS TransformInfoFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TransformInfoFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInfoFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInfoFactory_jstatics
   RETURN Self

METHOD initFields_TransformInfoFactory() CLASS TransformInfoFactory
   TransformInfoFactory_jcls()
   RETURN Self

    
METHOD jinit_TransformInfoFactory_0() CLASS TransformInfoFactory
   ::JObject:jinit_JObject_0()
   ::initFields_TransformInfoFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS TransformInfoFactory
        RETURN NIL



