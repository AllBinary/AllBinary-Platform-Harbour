// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS TouchButtonsListBuilder INHERIT BaseTouchInput
   VAR f_baseTouchInputList
   METHOD initFields_TouchButtonsListBuilder()
   METHOD jinit_TouchButtonsListBuilder_0()
   METHOD addList_1(l_list)
   METHOD add_1(l_baseTouchInput)
ENDCLASS

CREATE CLASS TouchButtonsListBuilder_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TouchButtonsListBuilder_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TouchButtonsListBuilder_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TouchButtonsListBuilder_jstatics
   RETURN Self

METHOD initFields_TouchButtonsListBuilder() CLASS TouchButtonsListBuilder
   TouchButtonsListBuilder_jcls()
    ::f_baseTouchInputList := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

METHOD jinit_TouchButtonsListBuilder_0() CLASS TouchButtonsListBuilder
   ::BaseTouchInput:jinit_BaseTouchInput_0()
   ::initFields_TouchButtonsListBuilder()
   RETURN Self

    
METHOD addList_1(l_list) CLASS TouchButtonsListBuilder
   LOCAL l_size, l_baseTouchInput, l_index, jvforN66815
        l_size := Self:f_baseTouchInputList:size_0()
        l_baseTouchInput := NIL
        l_index := 0
        jvforN66815 := .T.
        DO WHILE IIF( jvforN66815, ( jvforN66815 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_baseTouchInput := Self:f_baseTouchInputList:get_1( l_index )
            l_list:addAllList_1( l_baseTouchInput:getList_0() )
        ENDDO
    RETURN NIL

    
METHOD add_1(l_baseTouchInput) CLASS TouchButtonsListBuilder
        Self:f_baseTouchInputList:add_1( l_baseTouchInput )
    RETURN NIL



