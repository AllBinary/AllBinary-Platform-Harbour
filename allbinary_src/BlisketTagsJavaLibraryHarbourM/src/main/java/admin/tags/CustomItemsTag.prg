// Generated Code Do Not Modify
// package admin.tags
#include "hbclass.ch"

CREATE CLASS CustomItemsTag INHERIT TableTag
   METHOD initFields_CustomItemsTag()
   METHOD jinit_CustomItemsTag_0()
ENDCLASS

CREATE CLASS CustomItemsTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CustomItemsTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CustomItemsTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CustomItemsTag_jstatics
   RETURN Self

METHOD initFields_CustomItemsTag() CLASS CustomItemsTag
   CustomItemsTag_jcls()
   RETURN Self

    
METHOD jinit_CustomItemsTag_0() CLASS CustomItemsTag
   ::TableTag:jinit_TableTag_0()
   ::initFields_CustomItemsTag()
        ::setTagHelperFactory_1( CustomItemsHelperFactory():jinit_CustomItemsHelperFactory_0() )
        ::setTagRequestHelperFactory_1( CustomItemsRequestHelperFactory():jinit_CustomItemsRequestHelperFactory_0() )
   RETURN Self



