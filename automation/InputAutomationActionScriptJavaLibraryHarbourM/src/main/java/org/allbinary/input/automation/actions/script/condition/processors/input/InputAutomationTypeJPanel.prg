// Generated Code Do Not Modify
// package org.allbinary.input.automation.actions.script.condition.processors.input
#include "hbclass.ch"

CREATE CLASS InputAutomationTypeJPanel INHERIT JPanel
   VAR f_inputAutomationTypeJComboBox
   VAR f_jLabel1
   METHOD initFields_InputAutomationTypeJPanel()
   METHOD jinit_InputAutomationTypeJPanel_0()
   METHOD getInputAutomationTypeJComboBox_0()
   METHOD setInputAutomationTypeJComboBox_1(l_inputAutomationTypeJComboBox)
   METHOD initComponents_0()
ENDCLASS

CREATE CLASS InputAutomationTypeJPanel_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InputAutomationTypeJPanel_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationTypeJPanel_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationTypeJPanel_jstatics
   RETURN Self

METHOD initFields_InputAutomationTypeJPanel() CLASS InputAutomationTypeJPanel
   InputAutomationTypeJPanel_jcls()
   RETURN Self

    
METHOD jinit_InputAutomationTypeJPanel_0() CLASS InputAutomationTypeJPanel
   ::JPanel:jinit_JPanel_0()
   ::initFields_InputAutomationTypeJPanel()
        ::initComponents_0()
   RETURN Self

    
METHOD getInputAutomationTypeJComboBox_0() CLASS InputAutomationTypeJPanel
        RETURN Self:f_inputAutomationTypeJComboBox

    
METHOD setInputAutomationTypeJComboBox_1(l_inputAutomationTypeJComboBox) CLASS InputAutomationTypeJPanel
        Self:f_inputAutomationTypeJComboBox := l_inputAutomationTypeJComboBox
    RETURN NIL

    
METHOD initComponents_0() CLASS InputAutomationTypeJPanel
   LOCAL l_layout
        Self:f_inputAutomationTypeJComboBox := JComboBox():jinit_JComboBox_0()
        Self:f_jLabel1 := JLabel():jinit_JLabel_0()
        Self:f_inputAutomationTypeJComboBox:setModel_1( DefaultComboBoxModel():jinit_DefaultComboBoxModel_1( { e"DirectX", e"DirectX 8", e"Low Level", e"Java Robot" } ) )
        Self:f_jLabel1:setText_1( e"Input Type:" )
        l_layout := GroupLayout():jinit_GroupLayout_1( Self )
        ::setLayout_1( l_layout )
        l_layout:setHorizontalGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_layout:createSequentialGroup_0():addComponent_1( ::f_jLabel1 ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_4( ::f_inputAutomationTypeJComboBox, 0, 98, Short_jcls():f_MAX_VALUE ) ) )
        l_layout:setVerticalGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_1( ::f_jLabel1 ):addComponent_4( ::f_inputAutomationTypeJComboBox, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ) ) )
    RETURN NIL



