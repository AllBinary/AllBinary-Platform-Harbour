// Generated Code Do Not Modify
// package admin.tags
#include "hbclass.ch"

CREATE CLASS BasicOptionItemsTag INHERIT TableTag
   VAR f_propertiesHashMap
   METHOD initFields_BasicOptionItemsTag()
   METHOD jinit_BasicOptionItemsTag_0()
ENDCLASS

CREATE CLASS BasicOptionItemsTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicOptionItemsTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicOptionItemsTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicOptionItemsTag_jstatics
   RETURN Self

METHOD initFields_BasicOptionItemsTag() CLASS BasicOptionItemsTag
   BasicOptionItemsTag_jcls()
   RETURN Self

    
METHOD jinit_BasicOptionItemsTag_0() CLASS BasicOptionItemsTag
   ::TableTag:jinit_TableTag_0()
   ::initFields_BasicOptionItemsTag()
        ::setTagHelperFactory_1( BasicOptionItemsHelperFactory():jinit_BasicOptionItemsHelperFactory_0() )
        ::setTagRequestHelperFactory_1( BasicOptionItemsRequestHelperFactory():jinit_BasicOptionItemsRequestHelperFactory_0() )
   RETURN Self



