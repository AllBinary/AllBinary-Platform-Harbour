// Generated Code Do Not Modify
// package org.allbinary.input.automation.module
#include "hbclass.ch"

CREATE CLASS DefaultListModelHelper INHERIT JObject
   VAR f_defaultListModel
   VAR f_vector
   METHOD initFields_DefaultListModelHelper()
   METHOD jinit_DefaultListModelHelper_0()
   METHOD initDefaultModelList_0()
   METHOD getListModel_0()
   METHOD add_1(l_string)
   METHOD remove_1(l_string)
ENDCLASS

CREATE CLASS DefaultListModelHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DefaultListModelHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DefaultListModelHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DefaultListModelHelper_jstatics
   RETURN Self

METHOD initFields_DefaultListModelHelper() CLASS DefaultListModelHelper
   DefaultListModelHelper_jcls()
   RETURN Self

    
METHOD jinit_DefaultListModelHelper_0() CLASS DefaultListModelHelper
   ::JObject:jinit_JObject_0()
   ::initFields_DefaultListModelHelper()
        Self:f_vector := BasicArrayListD():jinit_BasicArrayListD_0()
        Self:f_defaultListModel := DefaultListModel():jinit_DefaultListModel_0()
   RETURN Self

    
METHOD initDefaultModelList_0() CLASS DefaultListModelHelper
   LOCAL l_size, l_index, jvforN67598, l_moduleName
        Self:f_defaultListModel := DefaultListModel():jinit_DefaultListModel_0()
        l_size := Self:f_vector:size_0()
        l_index := 0
        jvforN67598 := .T.
        DO WHILE IIF( jvforN67598, ( jvforN67598 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_moduleName := Self:f_vector:get_1( l_index )
            Self:f_defaultListModel:addElement_1( l_moduleName )
        ENDDO
    RETURN NIL

    
METHOD getListModel_0() CLASS DefaultListModelHelper
        RETURN Self:f_defaultListModel

    
METHOD add_1(l_string) CLASS DefaultListModelHelper
        Self:f_vector:add_1( l_string )
    RETURN NIL

    
METHOD remove_1(l_string) CLASS DefaultListModelHelper
        Self:f_vector:remove_1( l_string )
    RETURN NIL



