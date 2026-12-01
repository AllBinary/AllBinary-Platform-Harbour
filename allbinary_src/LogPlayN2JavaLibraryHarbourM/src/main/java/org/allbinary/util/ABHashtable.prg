// Generated Code Do Not Modify
// package org.allbinary.util
#include "hbclass.ch"

CREATE CLASS ABHashtable INHERIT Hashtable
   METHOD initFields_ABHashtable()
   METHOD jinit_ABHashtable_0()
   METHOD size_0()
   METHOD isEmpty_0()
   METHOD elements_0()
   METHOD contains_1(l_value)
   METHOD containsValue_1(l_value)
   METHOD containsKey_1(l_key)
   METHOD get_1(l_key)
   METHOD clear_0()
   METHOD clone_0()
   METHOD toString_0()
   METHOD equals_1(l_obj)
   METHOD hashCode_0()
ENDCLASS

CREATE CLASS ABHashtable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ABHashtable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ABHashtable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ABHashtable_jstatics
   RETURN Self

METHOD initFields_ABHashtable() CLASS ABHashtable
   ABHashtable_jcls()
   RETURN Self

    
METHOD jinit_ABHashtable_0() CLASS ABHashtable
        ::Hashtable:jinit_Hashtable_0(  )
        ::initFields_ABHashtable()
   RETURN Self

    
METHOD size_0() CLASS ABHashtable
        RETURN ::Hashtable:size_0()

    
METHOD isEmpty_0() CLASS ABHashtable
        RETURN ::Hashtable:isEmpty_0()

    
METHOD elements_0() CLASS ABHashtable
        RETURN ::Hashtable:elements_0()

    
METHOD contains_1(l_value) CLASS ABHashtable
        RETURN ::Hashtable:contains_1( l_value )

    
METHOD containsValue_1(l_value) CLASS ABHashtable
        RETURN ::Hashtable:containsValue_1( l_value )

    
METHOD containsKey_1(l_key) CLASS ABHashtable
        RETURN ::Hashtable:containsKey_1( l_key )

    
METHOD get_1(l_key) CLASS ABHashtable
        RETURN ::Hashtable:get_1( l_key )

    
METHOD clear_0() CLASS ABHashtable
        ::Hashtable:clear_0()
    RETURN NIL

    
METHOD clone_0() CLASS ABHashtable
        RETURN ::Hashtable:clone_0()

    
METHOD toString_0() CLASS ABHashtable
        RETURN ::Hashtable:toString_0()

    
METHOD equals_1(l_obj) CLASS ABHashtable
        RETURN ::Hashtable:equals_1( l_obj )

    
METHOD hashCode_0() CLASS ABHashtable
        RETURN ::Hashtable:hashCode_0()



