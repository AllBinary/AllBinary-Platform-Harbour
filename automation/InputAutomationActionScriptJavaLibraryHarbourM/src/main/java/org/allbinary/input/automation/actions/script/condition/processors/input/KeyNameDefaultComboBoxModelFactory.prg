// Generated Code Do Not Modify
// package org.allbinary.input.automation.actions.script.condition.processors.input
#include "hbclass.ch"

CREATE CLASS KeyNameDefaultComboBoxModelFactory INHERIT JObject
   MESSAGE initFields_KeyNameDefaultComboBo_e61210cc06 METHOD jm1()
   MESSAGE jinit_KeyNameDefaultComboBoxModelFactory_0 METHOD jm2()
ENDCLASS

CREATE CLASS KeyNameDefaultComboBoxModelFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION KeyNameDefaultComboBoxModelFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := KeyNameDefaultComboBoxModelFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS KeyNameDefaultComboBoxModelFactory_jstatics
   RETURN Self

METHOD jm1() CLASS KeyNameDefaultComboBoxModelFactory
   KeyNameDefaultComboBoxModelFactory_jcls()
   RETURN Self

    
METHOD jm2() CLASS KeyNameDefaultComboBoxModelFactory
   ::JObject:jinit_JObject_0()
   ::initFields_KeyNameDefaultComboBo_e61210cc06()
   RETURN Self

    
METHOD getInstance_0() CLASS KeyNameDefaultComboBoxModelFactory_jstatics
   LOCAL l_defaultComboBoxModel, l_keyArray, l_index, jvforN70493, l_keyAsString
        l_defaultComboBoxModel := DefaultComboBoxModel():jinit_DefaultComboBoxModel_0()
        l_keyArray := KeySingletonFactory_jcls():getArray_0()
        l_index := 0
        jvforN70493 := .T.
        DO WHILE IIF( jvforN70493, ( jvforN70493 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_keyArray ) ) )
            l_keyAsString := KeyEvent_jcls():getKeyText_1( l_keyArray[ l_index + 1 ] )
            l_defaultComboBoxModel:addElement_1( l_keyAsString )
        ENDDO
        RETURN l_defaultComboBoxModel



