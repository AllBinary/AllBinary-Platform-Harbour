// Generated Code Do Not Modify
// package org.allbinary.input.automation.actions.script.condition
#include "hbclass.ch"

CREATE CLASS AlwaysActionScriptConditionJPanel INHERIT JPanel
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_alwaysActionScriptConditionInterface
   VAR f_alwaysActionJButton
   VAR f_alwaysActionJDialog
   VAR f_alwaysJComboBox
   VAR f_jLabel1
   VAR f_jLabel2
   VAR f_okJButton
   VAR f_titleJLabel
   MESSAGE initFields_AlwaysActionScriptConditionJPanel METHOD jm1()
   MESSAGE jinit_AlwaysActionScriptConditionJPanel_1 METHOD jm2(l_alwaysActionScriptConditionInterface)
   METHOD set_0()
   METHOD update_0()
   METHOD getAlwaysActionJDialog_0()
   METHOD setAlwaysActionJDialog_1(l_alwaysActionJDialog)
   METHOD initComponents_0()
   METHOD okJButtonActionPerformed_1(l_evt)
   MESSAGE alwaysActionJButtonActionPerformed_1 METHOD jm3(l_evt)
ENDCLASS

CREATE CLASS AlwaysActionScriptConditionJPanel_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AlwaysActionScriptConditionJPanel_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AlwaysActionScriptConditionJPanel_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AlwaysActionScriptConditionJPanel_jstatics
   RETURN Self

METHOD jm1() CLASS AlwaysActionScriptConditionJPanel
   AlwaysActionScriptConditionJPanel_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2(l_alwaysActionScriptConditionInterface) CLASS AlwaysActionScriptConditionJPanel
   ::JPanel:jinit_JPanel_0()
   ::initFields_AlwaysActionScriptConditionJPanel()
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ::initComponents_0()
        Self:f_alwaysActionScriptConditionInterface := l_alwaysActionScriptConditionInterface
        ::set_0()
   RETURN Self

    
METHOD set_0() CLASS AlwaysActionScriptConditionJPanel
        IF Self:f_alwaysActionScriptConditionInterface:isIsOn_0()
            Self:f_alwaysJComboBox:setSelectedIndex_1( 0 )
        ELSE
            Self:f_alwaysJComboBox:setSelectedIndex_1( 1 )
        ENDIF
        Self:f_alwaysActionScriptConditionInterface:log_0()
    RETURN NIL

    
METHOD update_0() CLASS AlwaysActionScriptConditionJPanel
        IF ( JR_Eq( Self:f_alwaysJComboBox:getSelectedIndex_0(), 0 ) )
            Self:f_alwaysActionScriptConditionInterface:setIsOn_1( .T. )
        ELSE
            Self:f_alwaysActionScriptConditionInterface:setIsOn_1( .F. )
        ENDIF
        Self:f_alwaysActionScriptConditionInterface:log_0()
    RETURN NIL

    
METHOD getAlwaysActionJDialog_0() CLASS AlwaysActionScriptConditionJPanel
        RETURN Self:f_alwaysActionJDialog

    
METHOD setAlwaysActionJDialog_1(l_alwaysActionJDialog) CLASS AlwaysActionScriptConditionJPanel
        Self:f_alwaysActionJDialog := l_alwaysActionJDialog
    RETURN NIL

    
METHOD initComponents_0() CLASS AlwaysActionScriptConditionJPanel
   LOCAL l_alwaysActionJDialogLayout, l_layout
        Self:f_alwaysActionJDialog := JDialog():jinit_JDialog_0()
        Self:f_titleJLabel := JLabel():jinit_JLabel_0()
        Self:f_okJButton := JButton():jinit_JButton_0()
        Self:f_jLabel2 := JLabel():jinit_JLabel_0()
        Self:f_alwaysJComboBox := JComboBox():jinit_JComboBox_0()
        Self:f_alwaysActionJButton := JButton():jinit_JButton_0()
        Self:f_jLabel1 := JLabel():jinit_JLabel_0()
        Self:f_alwaysActionJDialog:setMinimumSize_1( Dimension():jinit_Dimension_2( 250, 150 ) )
        Self:f_titleJLabel:setText_1( e"Always Condition Options" )
        Self:f_okJButton:setText_1( e"OK" )
        Self:f_okJButton:addActionListener_1( AlwaysActionScriptConditionJPane_8dfe4a5c72():jinit_AlwaysActionScriptConditio_dc9849951f( Self ) )
        Self:f_jLabel2:setText_1( e"On:" )
        Self:f_alwaysJComboBox:setModel_1( DefaultComboBoxModel():jinit_DefaultComboBoxModel_1( { e"true", e"false" } ) )
        l_alwaysActionJDialogLayout := GroupLayout():jinit_GroupLayout_1( Self:f_alwaysActionJDialog:getContentPane_0() )
        Self:f_alwaysActionJDialog:getContentPane_0():setLayout_1( l_alwaysActionJDialogLayout )
        l_alwaysActionJDialogLayout:setHorizontalGroup_1( l_alwaysActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_alwaysActionJDialogLayout:createSequentialGroup_0():addGroup_1( l_alwaysActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_alwaysActionJDialogLayout:createSequentialGroup_0():addGap_3( 47, 47, 47 ):addGroup_1( l_alwaysActionJDialogLayout:createParallelGroup_2( GroupLayout_jcls():f_Alignment:f_LEADING, .F. ):addGroup_2( GroupLayout_jcls():f_Alignment:f_TRAILING, l_alwaysActionJDialogLayout:createSequentialGroup_0():addComponent_1( ::f_jLabel2 ):addPreferredGap_3( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED, GroupLayout_jcls():f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ):addComponent_4( ::f_alwaysJComboBox, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ) ):addComponent_1( ::f_titleJLabel ) ) ):addGroup_1( l_alwaysActionJDialogLayout:createSequentialGroup_0():addGap_3( 79, 79, 79 ):addComponent_1( ::f_okJButton ) ) ):addContainerGap_2( 45, Short_jcls():f_MAX_VALUE ) ) )
        l_alwaysActionJDialogLayout:setVerticalGroup_1( l_alwaysActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_alwaysActionJDialogLayout:createSequentialGroup_0():addContainerGap_0():addComponent_1( ::f_titleJLabel ):addGap_3( 20, 20, 20 ):addGroup_1( l_alwaysActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_4( ::f_alwaysJComboBox, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ):addComponent_1( ::f_jLabel2 ) ):addGap_3( 15, 15, 15 ):addComponent_1( ::f_okJButton ):addContainerGap_0() ) )
        ::setMinimumSize_1( Dimension():jinit_Dimension_2( 100, 0 ) )
        Self:f_alwaysActionJButton:setText_1( e"Edit" )
        Self:f_alwaysActionJButton:addActionListener_1( AlwaysActionScriptConditionJPane_8dfe4a5c73():jinit_AlwaysActionScriptConditio_dc984998e0( Self ) )
        Self:f_jLabel1:setText_1( e"Always:" )
        l_layout := GroupLayout():jinit_GroupLayout_1( Self )
        ::setLayout_1( l_layout )
        l_layout:setHorizontalGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_layout:createSequentialGroup_0():addComponent_1( ::f_jLabel1 ):addPreferredGap_3( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED, 33, Short_jcls():f_MAX_VALUE ):addComponent_1( ::f_alwaysActionJButton ) ) )
        l_layout:setVerticalGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_1( ::f_jLabel1 ):addComponent_1( ::f_alwaysActionJButton ) ) )
    RETURN NIL

    
METHOD okJButtonActionPerformed_1(l_evt) CLASS AlwaysActionScriptConditionJPanel
        ::update_0()
        ::getAlwaysActionJDialog_0():setVisible_1( .F. )
    RETURN NIL

    
METHOD jm3(l_evt) CLASS AlwaysActionScriptConditionJPanel
        ::getAlwaysActionJDialog_0():setVisible_1( .T. )
    RETURN NIL


CREATE CLASS AlwaysActionScriptConditionJPane_8dfe4a5c72 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_AlwaysActionScriptCon_5ceda24d46 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_AlwaysActionScriptConditio_dc9849951f METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS AlwaysActionScriptConditionJPane_8dfe4a5c72_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AlwaysActionScriptConditionJPane_8dfe4a5c72_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AlwaysActionScriptConditionJPane_8dfe4a5c72_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AlwaysActionScriptConditionJPane_8dfe4a5c72_jstatics
   RETURN Self

METHOD jm1() CLASS AlwaysActionScriptConditionJPane_8dfe4a5c72
   AlwaysActionScriptConditionJPane_8dfe4a5c72_jcls()
   RETURN Self

METHOD jifaces() CLASS AlwaysActionScriptConditionJPane_8dfe4a5c72
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS AlwaysActionScriptConditionJPane_8dfe4a5c72
   ::JObject:jinit_JObject_0()
   ::initFields_AlwaysActionScriptCon_5ceda24d46()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS AlwaysActionScriptConditionJPane_8dfe4a5c72
            ::f_jouter:okJButtonActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS AlwaysActionScriptConditionJPane_8dfe4a5c73 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_AlwaysActionScriptCon_5ceda24d47 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_AlwaysActionScriptConditio_dc984998e0 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS AlwaysActionScriptConditionJPane_8dfe4a5c73_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AlwaysActionScriptConditionJPane_8dfe4a5c73_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AlwaysActionScriptConditionJPane_8dfe4a5c73_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AlwaysActionScriptConditionJPane_8dfe4a5c73_jstatics
   RETURN Self

METHOD jm1() CLASS AlwaysActionScriptConditionJPane_8dfe4a5c73
   AlwaysActionScriptConditionJPane_8dfe4a5c73_jcls()
   RETURN Self

METHOD jifaces() CLASS AlwaysActionScriptConditionJPane_8dfe4a5c73
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS AlwaysActionScriptConditionJPane_8dfe4a5c73
   ::JObject:jinit_JObject_0()
   ::initFields_AlwaysActionScriptCon_5ceda24d47()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS AlwaysActionScriptConditionJPane_8dfe4a5c73
            ::f_jouter:alwaysActionJButtonActionPerformed_1( l_evt )
        RETURN NIL



