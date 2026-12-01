// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item
#include "hbclass.ch"

CREATE CLASS AllBinaryImageItem INHERIT JObject
   METHOD initFields_AllBinaryImageItem()
   METHOD jinit_AllBinaryImageItem_0()
ENDCLASS

CREATE CLASS AllBinaryImageItem_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AllBinaryImageItem_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryImageItem_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryImageItem_jstatics
   RETURN Self

METHOD initFields_AllBinaryImageItem() CLASS AllBinaryImageItem
   AllBinaryImageItem_jcls()
   RETURN Self

METHOD jinit_AllBinaryImageItem_0() CLASS AllBinaryImageItem
   ::JObject:jinit_JObject_0()
   ::initFields_AllBinaryImageItem()
   RETURN Self



