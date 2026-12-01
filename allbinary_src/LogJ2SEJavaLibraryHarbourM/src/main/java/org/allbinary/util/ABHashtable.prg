// Generated Code Do Not Modify
// package org.allbinary.util
#include "hbclass.ch"

CREATE CLASS ABHashtable INHERIT Hashtable
   METHOD initFields_ABHashtable()
   METHOD jinit_ABHashtable_1(l_initialCapacity)
   METHOD jinit_ABHashtable_0()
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

    
METHOD jinit_ABHashtable_1(l_initialCapacity) CLASS ABHashtable
        ::Hashtable:jinit_Hashtable_1( l_initialCapacity )
        ::initFields_ABHashtable()
   RETURN Self

    
METHOD jinit_ABHashtable_0() CLASS ABHashtable
        ::Hashtable:jinit_Hashtable_0(  )
        ::initFields_ABHashtable()
   RETURN Self



