// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item.validation
#include "hbclass.ch"

CREATE CLASS UsernameValidator INHERIT TextFieldItemValidator
   METHOD initFields_UsernameValidator()
   METHOD jinit_UsernameValidator_4(l_textFieldItem, l_min, l_max, l_allowOnEmpty)
ENDCLASS

CREATE CLASS UsernameValidator_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UsernameValidator_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UsernameValidator_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UsernameValidator_jstatics
   RETURN Self

METHOD initFields_UsernameValidator() CLASS UsernameValidator
   UsernameValidator_jcls()
   RETURN Self

    
METHOD jinit_UsernameValidator_4(l_textFieldItem, l_min, l_max, l_allowOnEmpty) CLASS UsernameValidator
        ::TextFieldItemValidator:jinit_TextFieldItemValidator_4( l_textFieldItem, l_min, l_max, l_allowOnEmpty )
        ::initFields_UsernameValidator()
   RETURN Self



