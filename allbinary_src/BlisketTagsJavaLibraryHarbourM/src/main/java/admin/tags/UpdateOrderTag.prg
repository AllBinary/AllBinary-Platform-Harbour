// Generated Code Do Not Modify
// package admin.tags
#include "hbclass.ch"

CREATE CLASS UpdateOrderTag INHERIT TableTag
   METHOD initFields_UpdateOrderTag()
   METHOD jinit_UpdateOrderTag_0()
ENDCLASS

CREATE CLASS UpdateOrderTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UpdateOrderTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UpdateOrderTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UpdateOrderTag_jstatics
   RETURN Self

METHOD initFields_UpdateOrderTag() CLASS UpdateOrderTag
   UpdateOrderTag_jcls()
   RETURN Self

    
METHOD jinit_UpdateOrderTag_0() CLASS UpdateOrderTag
   ::TableTag:jinit_TableTag_0()
   ::initFields_UpdateOrderTag()
        ::setTagHelperFactory_1( UpdateOrderHelperFactory():jinit_UpdateOrderHelperFactory_0() )
        ::setTagRequestHelperFactory_1( UpdateOrderHelperFactory():jinit_UpdateOrderHelperFactory_0() )
   RETURN Self



