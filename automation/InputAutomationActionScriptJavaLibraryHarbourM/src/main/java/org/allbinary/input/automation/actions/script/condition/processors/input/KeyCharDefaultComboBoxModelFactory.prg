// Generated Code Do Not Modify
// package org.allbinary.input.automation.actions.script.condition.processors.input
#include "hbclass.ch"

CREATE CLASS KeyCharDefaultComboBoxModelFactory INHERIT JObject
   MESSAGE initFields_KeyCharDefaultComboBo_c87ba78c5b METHOD jm1()
   MESSAGE jinit_KeyCharDefaultComboBoxModelFactory_0 METHOD jm2()
ENDCLASS

CREATE CLASS KeyCharDefaultComboBoxModelFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION KeyCharDefaultComboBoxModelFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := KeyCharDefaultComboBoxModelFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS KeyCharDefaultComboBoxModelFactory_jstatics
   RETURN Self

METHOD jm1() CLASS KeyCharDefaultComboBoxModelFactory
   KeyCharDefaultComboBoxModelFactory_jcls()
   RETURN Self

    
METHOD jm2() CLASS KeyCharDefaultComboBoxModelFactory
   ::JObject:jinit_JObject_0()
   ::initFields_KeyCharDefaultComboBo_c87ba78c5b()
   RETURN Self

    
METHOD getInstance_0() CLASS KeyCharDefaultComboBoxModelFactory_jstatics
   LOCAL l_defaultComboBoxModel, l_keyArray, l_index, jvforN66926, l_nextKey, l_keyStroke, l_keyChar
        l_defaultComboBoxModel := DefaultComboBoxModel():jinit_DefaultComboBoxModel_0()
        l_keyArray := KeySingletonFactory_jcls():getArray_0()
        l_index := 0
        jvforN66926 := .T.
        DO WHILE IIF( jvforN66926, ( jvforN66926 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_keyArray ) ) )
            l_nextKey := l_keyArray[ l_index + 1 ]
            l_keyStroke := KeyStroke_jcls():getKeyStroke_2( l_nextKey:intValue_0(), 0 )
            l_keyChar := KeyStrokeMap_jcls():getChar_1( l_keyStroke )
            l_defaultComboBoxModel:addElement_1( Character_jcls():toString_1( l_keyChar ) )
        ENDDO
        RETURN l_defaultComboBoxModel



