// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item
#include "hbclass.ch"

CREATE CLASS ABImageStringItem INHERIT JObject
   METHOD initFields_ABImageStringItem()
   METHOD jinit_ABImageStringItem_0()
ENDCLASS

CREATE CLASS ABImageStringItem_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ABImageStringItem_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ABImageStringItem_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ABImageStringItem_jstatics
   RETURN Self

METHOD initFields_ABImageStringItem() CLASS ABImageStringItem
   ABImageStringItem_jcls()
   RETURN Self

METHOD jinit_ABImageStringItem_0() CLASS ABImageStringItem
   ::JObject:jinit_JObject_0()
   ::initFields_ABImageStringItem()
   RETURN Self



