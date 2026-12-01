// Generated Code Do Not Modify
// package org.allbinary.logic.control.crypt.jcehelper
#include "hbclass.ch"

CREATE CLASS KeySpecFactory INHERIT JObject
   METHOD initFields_KeySpecFactory()
   METHOD jinit_KeySpecFactory_0()
ENDCLASS

CREATE CLASS KeySpecFactory_jstatics
   VAR f_DES INIT e"DES"
   VAR f_DESEDE INIT e"DESede"
   METHOD jclinit()
   METHOD getInstance_2(l_algorithm, l_keyData)
ENDCLASS

FUNCTION KeySpecFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := KeySpecFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS KeySpecFactory_jstatics
   RETURN Self

METHOD initFields_KeySpecFactory() CLASS KeySpecFactory
   KeySpecFactory_jcls()
   RETURN Self

    
METHOD jinit_KeySpecFactory_0() CLASS KeySpecFactory
   ::JObject:jinit_JObject_0()
   ::initFields_KeySpecFactory()
   RETURN Self

    
METHOD getInstance_2(l_algorithm, l_keyData) CLASS KeySpecFactory_jstatics
        RETURN NIL



