// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item
#include "hbclass.ch"

CREATE CLASS AllBinaryTextFieldItemHelper INHERIT JObject
   MESSAGE initFields_AllBinaryTextFieldItemHelper METHOD jm1()
   MESSAGE jinit_AllBinaryTextFieldItemHelper_0 METHOD jm2()
ENDCLASS

CREATE CLASS AllBinaryTextFieldItemHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AllBinaryTextFieldItemHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryTextFieldItemHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryTextFieldItemHelper_jstatics
   RETURN Self

METHOD jm1() CLASS AllBinaryTextFieldItemHelper
   AllBinaryTextFieldItemHelper_jcls()
   RETURN Self

METHOD jm2() CLASS AllBinaryTextFieldItemHelper
   ::JObject:jinit_JObject_0()
   ::initFields_AllBinaryTextFieldItemHelper()
   RETURN Self



