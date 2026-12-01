// Generated Code Do Not Modify
// package org.allbinary.input.automation.actions.script.condition.processors.input
#include "hbclass.ch"

CREATE CLASS MouseActionScriptInputJPanel INHERIT JPanel
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_mouseActionScriptInputInterface
   VAR f_button1JCheckBox
   VAR f_button2JCheckBox
   VAR f_inputAutomationTypeJComboBox
   VAR f_inputTypeJLabel
   VAR f_jLabel1
   VAR f_jLabel2
   VAR f_jLabel3
   VAR f_jLabel4
   VAR f_jLabel5
   VAR f_jLabel6
   VAR f_mouseActionJButton
   VAR f_mouseActionJDialog
   VAR f_mouseDelayJTextField
   VAR f_mouseXJTextField
   VAR f_mouseYJTextField
   VAR f_okJButton
   VAR f_titleJLabel
   MESSAGE initFields_MouseActionScriptInputJPanel METHOD jm1()
   MESSAGE jinit_MouseActionScriptInputJPanel_1 METHOD jm2(l_mouseActionScriptInputInterface)
   METHOD set_0()
   METHOD updateInputType_0()
   METHOD update_0()
   METHOD getMouseActionJDialog_0()
   METHOD setMouseActionJDialog_1(l_mouseActionJDialog)
   METHOD initComponents_0()
   METHOD button2JCheckBoxActionPerformed_1(l_evt)
   METHOD okJButtonActionPerformed_1(l_evt)
   MESSAGE mouseActionJButtonActionPerformed_1 METHOD jm3(l_evt)
ENDCLASS

CREATE CLASS MouseActionScriptInputJPanel_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MouseActionScriptInputJPanel_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MouseActionScriptInputJPanel_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MouseActionScriptInputJPanel_jstatics
   RETURN Self

METHOD jm1() CLASS MouseActionScriptInputJPanel
   MouseActionScriptInputJPanel_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2(l_mouseActionScriptInputInterface) CLASS MouseActionScriptInputJPanel
   LOCAL l_defaultComboBoxModel
   ::JPanel:jinit_JPanel_0()
   ::initFields_MouseActionScriptInputJPanel()
        Self:f_logUtil:putF_3( ( CommonLabels_jcls():getInstance_0():f_START + JR_Str( l_mouseActionScriptInputInterface ) ), Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ::initComponents_0()
        Self:f_mouseActionScriptInputInterface := l_mouseActionScriptInputInterface
        l_defaultComboBoxModel := DefaultComboBoxModel():jinit_DefaultComboBoxModel_0()
        l_defaultComboBoxModel:addElement_1( TempInputRobotNames_jcls():f_LOW_NAME )
        l_defaultComboBoxModel:addElement_1( TempInputRobotNames_jcls():f_SYS_NAME )
        l_defaultComboBoxModel:addElement_1( InputRobot_jcls():f_NAME )
        Self:f_inputAutomationTypeJComboBox:setModel_1( l_defaultComboBoxModel )
        ::set_0()
   RETURN Self

    
METHOD set_0() CLASS MouseActionScriptInputJPanel
   LOCAL l_inputTypeComboBoxModel
        l_inputTypeComboBoxModel := Self:f_inputAutomationTypeJComboBox:getModel_0()
        l_inputTypeComboBoxModel:setSelectedItem_1( Self:f_mouseActionScriptInputInterface:getInputRobotInterface_0():getName_0() )
        IF ( ! JR_Eq( (hb_bitAnd( Self:f_mouseActionScriptInputInterface:getButtonClicks_0(), InputEvent_jcls():f_BUTTON1_MASK )), 0 ) )
            Self:f_button1JCheckBox:setSelected_1( .T. )
        ELSE
            Self:f_button1JCheckBox:setSelected_1( .F. )
        ENDIF
        IF ( ! JR_Eq( (hb_bitAnd( Self:f_mouseActionScriptInputInterface:getButtonClicks_0(), InputEvent_jcls():f_BUTTON2_MASK )), 0 ) )
            Self:f_button2JCheckBox:setSelected_1( .T. )
        ELSE
            Self:f_button2JCheckBox:setSelected_1( .F. )
        ENDIF
        Self:f_mouseDelayJTextField:setText_1( Integer_jcls():toString_1( Self:f_mouseActionScriptInputInterface:getTime_0() ) )
        Self:f_mouseXJTextField:setText_1( Integer_jcls():toString_1( Self:f_mouseActionScriptInputInterface:getPoint_0():f_x ) )
        Self:f_mouseYJTextField:setText_1( Integer_jcls():toString_1( Self:f_mouseActionScriptInputInterface:getPoint_0():f_y ) )
        Self:f_mouseActionScriptInputInterface:log_0()
    RETURN NIL

    
METHOD updateInputType_0() CLASS MouseActionScriptInputJPanel
   LOCAL l_comboBoxModel, l_selectedItem
        l_comboBoxModel := Self:f_inputAutomationTypeJComboBox:getModel_0()
        l_selectedItem := l_comboBoxModel:getSelectedItem_0()
        IF ( ! StringValidationUtil_jcls():getInstance_0():isEmpty_1( l_selectedItem ) )
            Self:f_mouseActionScriptInputInterface:setInputRobotInterface_1( InputRobotFactory_jcls():getInstance_0():get_1( l_selectedItem ) )
        ENDIF
    RETURN NIL

    
METHOD update_0() CLASS MouseActionScriptInputJPanel
   LOCAL l_mouseXString, l_mouseYString
        ::updateInputType_0()
        Self:f_mouseActionScriptInputInterface:setTime_1( Integer_jcls():valueOf_1( Self:f_mouseDelayJTextField:getText_0() ) )
        Self:f_logUtil:putF_3( ( e"Button State: " + JR_Str( Self:f_mouseActionScriptInputInterface:getButtonClicks_0() ) ), Self, e"update" )
        IF Self:f_button1JCheckBox:isSelected_0()
            IF ( JR_Eq( (hb_bitAnd( Self:f_mouseActionScriptInputInterface:getButtonClicks_0(), InputEvent_jcls():f_BUTTON1_MASK )), 0 ) )
                Self:f_mouseActionScriptInputInterface:setButtonClicks_1( JR_I32( hb_bitOr( Self:f_mouseActionScriptInputInterface:getButtonClicks_0(), InputEvent_jcls():f_BUTTON1_MASK ) ) )
                Self:f_logUtil:putF_3( ( e"Button 1 Selected: " + JR_Str( Self:f_mouseActionScriptInputInterface:getButtonClicks_0() ) ), Self, e"update" )
            ENDIF
        ELSE
            IF ( ! JR_Eq( (hb_bitAnd( Self:f_mouseActionScriptInputInterface:getButtonClicks_0(), InputEvent_jcls():f_BUTTON1_MASK )), 0 ) )
                Self:f_mouseActionScriptInputInterface:setButtonClicks_1( JR_I32( hb_bitXor( Self:f_mouseActionScriptInputInterface:getButtonClicks_0(), InputEvent_jcls():f_BUTTON1_MASK ) ) )
                Self:f_logUtil:putF_3( ( e"Button 1 Deselected: " + JR_Str( Self:f_mouseActionScriptInputInterface:getButtonClicks_0() ) ), Self, e"update" )
            ENDIF
        ENDIF
        IF Self:f_button2JCheckBox:isSelected_0()
            IF ( JR_Eq( (hb_bitAnd( Self:f_mouseActionScriptInputInterface:getButtonClicks_0(), InputEvent_jcls():f_BUTTON2_MASK )), 0 ) )
                Self:f_mouseActionScriptInputInterface:setButtonClicks_1( JR_I32( hb_bitOr( Self:f_mouseActionScriptInputInterface:getButtonClicks_0(), InputEvent_jcls():f_BUTTON2_MASK ) ) )
                Self:f_logUtil:putF_3( ( e"Button 2 Selected: " + JR_Str( Self:f_mouseActionScriptInputInterface:getButtonClicks_0() ) ), Self, e"update" )
            ENDIF
        ELSE
            IF ( ! JR_Eq( (hb_bitAnd( Self:f_mouseActionScriptInputInterface:getButtonClicks_0(), InputEvent_jcls():f_BUTTON2_MASK )), 0 ) )
                Self:f_mouseActionScriptInputInterface:setButtonClicks_1( JR_I32( hb_bitXor( Self:f_mouseActionScriptInputInterface:getButtonClicks_0(), InputEvent_jcls():f_BUTTON2_MASK ) ) )
                Self:f_logUtil:putF_3( ( e"Button 2 Deselected: " + JR_Str( Self:f_mouseActionScriptInputInterface:getButtonClicks_0() ) ), Self, e"update" )
            ENDIF
        ENDIF
        l_mouseXString := Self:f_mouseXJTextField:getText_0()
        IF ( ( ! StringValidationUtil_jcls():getInstance_0():isEmpty_1( l_mouseXString ) ) .AND. StringValidationUtil_jcls():getInstance_0():isNumber_1( l_mouseXString ) )
            Self:f_mouseActionScriptInputInterface:getPoint_0():f_x := Integer_jcls():parseInt_1( l_mouseXString )
        ENDIF
        l_mouseYString := Self:f_mouseYJTextField:getText_0()
        IF ( ( ! StringValidationUtil_jcls():getInstance_0():isEmpty_1( l_mouseYString ) ) .AND. StringValidationUtil_jcls():getInstance_0():isNumber_1( l_mouseYString ) )
            Self:f_mouseActionScriptInputInterface:getPoint_0():f_y := Integer_jcls():parseInt_1( l_mouseYString )
        ENDIF
        Self:f_mouseActionScriptInputInterface:log_0()
    RETURN NIL

    
METHOD getMouseActionJDialog_0() CLASS MouseActionScriptInputJPanel
        RETURN Self:f_mouseActionJDialog

    
METHOD setMouseActionJDialog_1(l_mouseActionJDialog) CLASS MouseActionScriptInputJPanel
        Self:f_mouseActionJDialog := l_mouseActionJDialog
    RETURN NIL

    
METHOD initComponents_0() CLASS MouseActionScriptInputJPanel
   LOCAL l_mouseActionJDialogLayout, l_layout
        Self:f_mouseActionJDialog := JDialog():jinit_JDialog_0()
        Self:f_titleJLabel := JLabel():jinit_JLabel_0()
        Self:f_okJButton := JButton():jinit_JButton_0()
        Self:f_jLabel2 := JLabel():jinit_JLabel_0()
        Self:f_jLabel3 := JLabel():jinit_JLabel_0()
        Self:f_button1JCheckBox := JCheckBox():jinit_JCheckBox_0()
        Self:f_button2JCheckBox := JCheckBox():jinit_JCheckBox_0()
        Self:f_jLabel4 := JLabel():jinit_JLabel_0()
        Self:f_mouseXJTextField := JTextField():jinit_JTextField_0()
        Self:f_jLabel5 := JLabel():jinit_JLabel_0()
        Self:f_mouseYJTextField := JTextField():jinit_JTextField_0()
        Self:f_inputTypeJLabel := JLabel():jinit_JLabel_0()
        Self:f_inputAutomationTypeJComboBox := JComboBox():jinit_JComboBox_0()
        Self:f_jLabel6 := JLabel():jinit_JLabel_0()
        Self:f_mouseDelayJTextField := JTextField():jinit_JTextField_0()
        Self:f_mouseActionJButton := JButton():jinit_JButton_0()
        Self:f_jLabel1 := JLabel():jinit_JLabel_0()
        Self:f_mouseActionJDialog:setMinimumSize_1( Dimension():jinit_Dimension_2( 275, 185 ) )
        Self:f_titleJLabel:setText_1( e"Mouse Input Options" )
        Self:f_okJButton:setText_1( e"OK" )
        Self:f_okJButton:addActionListener_1( MouseActionScriptInputJPanel_Mou_15a2df9946():jinit_MouseActionScriptInputJPan_2610d47ab3( Self ) )
        Self:f_jLabel2:setText_1( e"Buttons:" )
        Self:f_jLabel3:setText_1( e"Move To:" )
        Self:f_button1JCheckBox:setText_1( CommonPhoneStrings_jcls():getInstance_0():f_ONE )
        Self:f_button1JCheckBox:setBorder_1( BorderFactory_jcls():createEmptyBorder_4( 0, 0, 0, 0 ) )
        Self:f_button1JCheckBox:setMargin_1( Insets():jinit_Insets_4( 0, 0, 0, 0 ) )
        Self:f_button2JCheckBox:setText_1( CommonPhoneStrings_jcls():getInstance_0():f_TWO )
        Self:f_button2JCheckBox:setBorder_1( BorderFactory_jcls():createEmptyBorder_4( 0, 0, 0, 0 ) )
        Self:f_button2JCheckBox:setMargin_1( Insets():jinit_Insets_4( 0, 0, 0, 0 ) )
        Self:f_button2JCheckBox:addActionListener_1( MouseActionScriptInputJPanel_Mou_15a2df9947():jinit_MouseActionScriptInputJPan_2610d47e74( Self ) )
        Self:f_jLabel4:setText_1( e"x:" )
        Self:f_mouseXJTextField:setText_1( CommonPhoneStrings_jcls():getInstance_0():f_ZERO )
        Self:f_jLabel5:setText_1( e"y:" )
        Self:f_mouseYJTextField:setText_1( CommonPhoneStrings_jcls():getInstance_0():f_ZERO )
        Self:f_inputTypeJLabel:setText_1( e"Input Type:" )
        Self:f_jLabel6:setText_1( e"Delay:" )
        Self:f_mouseDelayJTextField:setText_1( e"100" )
        l_mouseActionJDialogLayout := GroupLayout():jinit_GroupLayout_1( Self:f_mouseActionJDialog:getContentPane_0() )
        Self:f_mouseActionJDialog:getContentPane_0():setLayout_1( l_mouseActionJDialogLayout )
        l_mouseActionJDialogLayout:setHorizontalGroup_1( l_mouseActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_mouseActionJDialogLayout:createSequentialGroup_0():addContainerGap_0():addGroup_1( l_mouseActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addComponent_1( ::f_inputTypeJLabel ):addGroup_2( GroupLayout_jcls():f_Alignment:f_TRAILING, l_mouseActionJDialogLayout:createSequentialGroup_0():addGroup_1( l_mouseActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_2( GroupLayout_jcls():f_Alignment:f_TRAILING, l_mouseActionJDialogLayout:createSequentialGroup_0():addComponent_1( ::f_jLabel2 ):addGap_3( 25, 25, 25 ) ):addGroup_1( l_mouseActionJDialogLayout:createSequentialGroup_0():addGroup_1( l_mouseActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addComponent_1( ::f_jLabel3 ):addComponent_1( ::f_jLabel6 ) ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ) ) ):addGroup_1( l_mouseActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addComponent_5( ::f_mouseDelayJTextField, GroupLayout_jcls():f_Alignment:f_TRAILING, GroupLayout_jcls():f_DEFAULT_SIZE, 154, Short_jcls():f_MAX_VALUE ):addGroup_1( l_mouseActionJDialogLayout:createSequentialGroup_0():addComponent_1( ::f_titleJLabel ):addGap_3( 45, 45, 45 ) ):addGroup_2( GroupLayout_jcls():f_Alignment:f_TRAILING, l_mouseActionJDialogLayout:createSequentialGroup_0():addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_4( ::f_inputAutomationTypeJComboBox, 0, 154, Short_jcls():f_MAX_VALUE ) ):addGroup_1( l_mouseActionJDialogLayout:createSequentialGroup_0():addComponent_1( ::f_button1JCheckBox ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_1( ::f_button2JCheckBox ) ):addGroup_1( l_mouseActionJDialogLayout:createSequentialGroup_0():addGroup_1( l_mouseActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_TRAILING ):addGroup_1( l_mouseActionJDialogLayout:createSequentialGroup_0():addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_1( ::f_okJButton ) ):addGroup_1( l_mouseActionJDialogLayout:createSequentialGroup_0():addComponent_1( ::f_jLabel4 ):addPreferredGap_3( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED, 5, Short_jcls():f_MAX_VALUE ):addComponent_4( ::f_mouseXJTextField, GroupLayout_jcls():f_PREFERRED_SIZE, 59, GroupLayout_jcls():f_PREFERRED_SIZE ) ) ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_1( ::f_jLabel5 ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_4( ::f_mouseYJTextField, GroupLayout_jcls():f_DEFAULT_SIZE, 62, Short_jcls():f_MAX_VALUE ) ) ) ) ):addContainerGap_0() ) )
        l_mouseActionJDialogLayout:setVerticalGroup_1( l_mouseActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_mouseActionJDialogLayout:createSequentialGroup_0():addComponent_1( ::f_titleJLabel ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addGroup_1( l_mouseActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_1( ::f_inputTypeJLabel ):addComponent_4( ::f_inputAutomationTypeJComboBox, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ) ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addGroup_1( l_mouseActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addComponent_4( ::f_jLabel2, GroupLayout_jcls():f_PREFERRED_SIZE, 15, GroupLayout_jcls():f_PREFERRED_SIZE ):addGroup_1( l_mouseActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_1( ::f_button1JCheckBox ):addComponent_1( ::f_button2JCheckBox ) ) ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addGroup_1( l_mouseActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_1( ::f_jLabel6 ):addComponent_4( ::f_mouseDelayJTextField, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ) ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addGroup_1( l_mouseActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_1( ::f_jLabel3 ):addComponent_1( ::f_jLabel4 ):addComponent_1( ::f_jLabel5 ):addComponent_4( ::f_mouseYJTextField, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ):addComponent_4( ::f_mouseXJTextField, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ) ):addPreferredGap_3( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED, GroupLayout_jcls():f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ):addComponent_1( ::f_okJButton ):addContainerGap_0() ) )
        ::setMinimumSize_1( Dimension():jinit_Dimension_2( 100, 0 ) )
        Self:f_mouseActionJButton:setText_1( e"Edit" )
        Self:f_mouseActionJButton:addActionListener_1( MouseActionScriptInputJPanel_Mou_15a2df9948():jinit_MouseActionScriptInputJPan_2610d48235( Self ) )
        Self:f_jLabel1:setText_1( e"Mouse:" )
        l_layout := GroupLayout():jinit_GroupLayout_1( Self )
        ::setLayout_1( l_layout )
        l_layout:setHorizontalGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_layout:createSequentialGroup_0():addComponent_1( ::f_jLabel1 ):addPreferredGap_3( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED, 36, Short_jcls():f_MAX_VALUE ):addComponent_1( ::f_mouseActionJButton ) ) )
        l_layout:setVerticalGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_1( ::f_jLabel1 ):addComponent_1( ::f_mouseActionJButton ) ) )
    RETURN NIL

    
METHOD button2JCheckBoxActionPerformed_1(l_evt) CLASS MouseActionScriptInputJPanel
    RETURN NIL

    
METHOD okJButtonActionPerformed_1(l_evt) CLASS MouseActionScriptInputJPanel
   LOCAL jvcN77503, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::update_0()
            ::getMouseActionJDialog_0():setVisible_1( .F. )
        RECOVER USING jvcN77503
            IF ValType( jvcN77503 ) != "C"
                jvcN77503 := JR_Caught( jvcN77503 )
                IF JR_InstanceOf( jvcN77503, "Exception" )
                l_e := jvcN77503
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"okButtonActionPerformed", l_e )
                ELSE
                    Break( jvcN77503 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD jm3(l_evt) CLASS MouseActionScriptInputJPanel
        ::getMouseActionJDialog_0():setVisible_1( .T. )
    RETURN NIL


CREATE CLASS MouseActionScriptInputJPanel_Mou_15a2df9946 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_MouseActionScriptInpu_c79ff2c31a METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_MouseActionScriptInputJPan_2610d47ab3 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS MouseActionScriptInputJPanel_Mou_15a2df9946_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MouseActionScriptInputJPanel_Mou_15a2df9946_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MouseActionScriptInputJPanel_Mou_15a2df9946_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MouseActionScriptInputJPanel_Mou_15a2df9946_jstatics
   RETURN Self

METHOD jm1() CLASS MouseActionScriptInputJPanel_Mou_15a2df9946
   MouseActionScriptInputJPanel_Mou_15a2df9946_jcls()
   RETURN Self

METHOD jifaces() CLASS MouseActionScriptInputJPanel_Mou_15a2df9946
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS MouseActionScriptInputJPanel_Mou_15a2df9946
   ::JObject:jinit_JObject_0()
   ::initFields_MouseActionScriptInpu_c79ff2c31a()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS MouseActionScriptInputJPanel_Mou_15a2df9946
            ::f_jouter:okJButtonActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS MouseActionScriptInputJPanel_Mou_15a2df9947 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_MouseActionScriptInpu_c79ff2c31b METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_MouseActionScriptInputJPan_2610d47e74 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS MouseActionScriptInputJPanel_Mou_15a2df9947_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MouseActionScriptInputJPanel_Mou_15a2df9947_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MouseActionScriptInputJPanel_Mou_15a2df9947_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MouseActionScriptInputJPanel_Mou_15a2df9947_jstatics
   RETURN Self

METHOD jm1() CLASS MouseActionScriptInputJPanel_Mou_15a2df9947
   MouseActionScriptInputJPanel_Mou_15a2df9947_jcls()
   RETURN Self

METHOD jifaces() CLASS MouseActionScriptInputJPanel_Mou_15a2df9947
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS MouseActionScriptInputJPanel_Mou_15a2df9947
   ::JObject:jinit_JObject_0()
   ::initFields_MouseActionScriptInpu_c79ff2c31b()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS MouseActionScriptInputJPanel_Mou_15a2df9947
            ::f_jouter:button2JCheckBoxActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS MouseActionScriptInputJPanel_Mou_15a2df9948 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_MouseActionScriptInpu_c79ff2c31c METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_MouseActionScriptInputJPan_2610d48235 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS MouseActionScriptInputJPanel_Mou_15a2df9948_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MouseActionScriptInputJPanel_Mou_15a2df9948_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MouseActionScriptInputJPanel_Mou_15a2df9948_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MouseActionScriptInputJPanel_Mou_15a2df9948_jstatics
   RETURN Self

METHOD jm1() CLASS MouseActionScriptInputJPanel_Mou_15a2df9948
   MouseActionScriptInputJPanel_Mou_15a2df9948_jcls()
   RETURN Self

METHOD jifaces() CLASS MouseActionScriptInputJPanel_Mou_15a2df9948
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS MouseActionScriptInputJPanel_Mou_15a2df9948
   ::JObject:jinit_JObject_0()
   ::initFields_MouseActionScriptInpu_c79ff2c31c()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS MouseActionScriptInputJPanel_Mou_15a2df9948
            ::f_jouter:mouseActionJButtonActionPerformed_1( l_evt )
        RETURN NIL



