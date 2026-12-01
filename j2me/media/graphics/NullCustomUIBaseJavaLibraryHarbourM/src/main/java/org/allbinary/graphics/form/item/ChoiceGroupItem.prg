// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item
#include "hbclass.ch"

CREATE CLASS ChoiceGroupItem INHERIT JObject
   METHOD initFields_ChoiceGroupItem()
   METHOD jinit_ChoiceGroupItem_0()
ENDCLASS

CREATE CLASS ChoiceGroupItem_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ChoiceGroupItem_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ChoiceGroupItem_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ChoiceGroupItem_jstatics
   RETURN Self

METHOD initFields_ChoiceGroupItem() CLASS ChoiceGroupItem
   ChoiceGroupItem_jcls()
   RETURN Self

METHOD jinit_ChoiceGroupItem_0() CLASS ChoiceGroupItem
   ::JObject:jinit_JObject_0()
   ::initFields_ChoiceGroupItem()
   RETURN Self



