// Generated Code Do Not Modify
// package tags.transform.info
#include "hbclass.ch"

CREATE CLASS TransformInfoTableTag INHERIT TableTag
   METHOD initFields_TransformInfoTableTag()
   METHOD jinit_TransformInfoTableTag_0()
ENDCLASS

CREATE CLASS TransformInfoTableTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TransformInfoTableTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInfoTableTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInfoTableTag_jstatics
   RETURN Self

METHOD initFields_TransformInfoTableTag() CLASS TransformInfoTableTag
   TransformInfoTableTag_jcls()
   RETURN Self

    
METHOD jinit_TransformInfoTableTag_0() CLASS TransformInfoTableTag
   ::TableTag:jinit_TableTag_0()
   ::initFields_TransformInfoTableTag()
        ::setTagHelperFactory_1( TransformInfoHelperFactory():jinit_TransformInfoHelperFactory_0() )
   RETURN Self



