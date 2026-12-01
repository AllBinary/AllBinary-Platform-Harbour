// Generated Code Do Not Modify
// package org.allbinary.data.tables.transform.info
#include "hbclass.ch"

CREATE CLASS TransformInfoEntityBuilder INHERIT JObject
   MESSAGE initFields_TransformInfoEntityBuilder METHOD jm1()
   METHOD jinit_TransformInfoEntityBuilder_0()
ENDCLASS

CREATE CLASS TransformInfoEntityBuilder_jstatics
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TransformInfoEntityBuilder_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInfoEntityBuilder_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInfoEntityBuilder_jstatics
   RETURN Self

METHOD jm1() CLASS TransformInfoEntityBuilder
   TransformInfoEntityBuilder_jcls()
   RETURN Self

METHOD jinit_TransformInfoEntityBuilder_0() CLASS TransformInfoEntityBuilder
   ::JObject:jinit_JObject_0()
   ::initFields_TransformInfoEntityBuilder()
   RETURN Self

    
METHOD getInstance_0() CLASS TransformInfoEntityBuilder_jstatics
        RETURN TransformInfoEntityFactory_jcls():getInstance_3( TransformInfoObjectConfigGeneratorFactory_jcls():getInstance_0(), TransformInfoObjectConfigAndMani_0fbf8376fd_jcls():getInstance_0(), TransformInfoHttpStoreFactory_jcls():getInstance_0() )



