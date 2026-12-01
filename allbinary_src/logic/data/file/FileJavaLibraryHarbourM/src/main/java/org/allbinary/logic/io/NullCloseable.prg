// Generated Code Do Not Modify
// package org.allbinary.logic.io
#include "hbclass.ch"

CREATE CLASS NullCloseable INHERIT JObject
   METHOD initFields_NullCloseable()
   METHOD jifaces()
   METHOD jinit_NullCloseable_0()
   METHOD close_0()
ENDCLASS

CREATE CLASS NullCloseable_jstatics
   VAR f_NULL_CLOSEABLE
   METHOD jclinit()
ENDCLASS

FUNCTION NullCloseable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullCloseable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullCloseable_jstatics
    ::f_NULL_CLOSEABLE := NullCloseable():jinit_NullCloseable_0()
   RETURN Self

METHOD initFields_NullCloseable() CLASS NullCloseable
   NullCloseable_jcls()
   RETURN Self

METHOD jifaces() CLASS NullCloseable
   RETURN " Closeable " + ::JObject:jifaces()

METHOD jinit_NullCloseable_0() CLASS NullCloseable
   ::JObject:jinit_JObject_0()
   ::initFields_NullCloseable()
   RETURN Self

    
METHOD close_0() CLASS NullCloseable
    RETURN NIL



