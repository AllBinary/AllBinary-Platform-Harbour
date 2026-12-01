// Generated Code Do Not Modify
// package admin.tags
#include "hbclass.ch"

CREATE CLASS BasicGroupItemsTag INHERIT TableTag
   VAR f_propertiesHashMap
   METHOD initFields_BasicGroupItemsTag()
   METHOD jinit_BasicGroupItemsTag_0()
ENDCLASS

CREATE CLASS BasicGroupItemsTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicGroupItemsTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicGroupItemsTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicGroupItemsTag_jstatics
   RETURN Self

METHOD initFields_BasicGroupItemsTag() CLASS BasicGroupItemsTag
   BasicGroupItemsTag_jcls()
   RETURN Self

    
METHOD jinit_BasicGroupItemsTag_0() CLASS BasicGroupItemsTag
   ::TableTag:jinit_TableTag_0()
   ::initFields_BasicGroupItemsTag()
        ::setTagHelperFactory_1( BasicGroupItemsHelperFactory():jinit_BasicGroupItemsHelperFactory_0() )
        ::setTagRequestHelperFactory_1( BasicGroupItemsRequestHelperFactory():jinit_BasicGroupItemsRequestHelperFactory_0() )
   RETURN Self



