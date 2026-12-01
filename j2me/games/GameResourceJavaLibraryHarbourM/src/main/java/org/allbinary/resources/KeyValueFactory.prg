// Generated Code Do Not Modify
// package org.allbinary.resources
#include "hbclass.ch"

CREATE CLASS KeyValueFactory INHERIT JObject
   VAR f_MAP
   METHOD initFields_KeyValueFactory()
   METHOD jinit_KeyValueFactory_0()
   METHOD get_1(l_key)
ENDCLASS

CREATE CLASS KeyValueFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION KeyValueFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := KeyValueFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS KeyValueFactory_jstatics
    ::f_instance := KeyValueFactory():jinit_KeyValueFactory_0()
   RETURN Self

METHOD initFields_KeyValueFactory() CLASS KeyValueFactory
   KeyValueFactory_jcls()
    ::f_MAP := StdUtil_jcls():getInstance_0():createHashtable_0()
   RETURN Self

METHOD jinit_KeyValueFactory_0() CLASS KeyValueFactory
   ::JObject:jinit_JObject_0()
   ::initFields_KeyValueFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS KeyValueFactory_jstatics
        RETURN KeyValueFactory_jcls():f_instance

    
METHOD get_1(l_key) CLASS KeyValueFactory
        IF ( ! Self:f_MAP:containsKey_1( l_key ) )
            RETURN l_key
        ENDIF
        RETURN Self:f_MAP:get_1( l_key )



