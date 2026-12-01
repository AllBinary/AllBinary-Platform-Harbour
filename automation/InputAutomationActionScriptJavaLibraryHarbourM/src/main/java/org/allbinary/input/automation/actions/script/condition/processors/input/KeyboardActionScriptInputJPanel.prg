// Generated Code Do Not Modify
// package org.allbinary.input.automation.actions.script.condition.processors.input
#include "hbclass.ch"

CREATE CLASS KeyboardActionScriptInputJPanel INHERIT JPanel
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_keyActionScriptInputInterface
   VAR f_addKeyJLabel
   VAR f_delayBetweenJLabel
   VAR f_delayJTextField
   VAR f_holdTimeJLabel
   VAR f_inputAutomationTypeJComboBox
   VAR f_inputTypeJLabel
   VAR f_jLabel1
   VAR f_jPanel1
   VAR f_keyActionJButton
   VAR f_keyActionJDialog
   VAR f_keyIntegerJComboBox
   VAR f_keyNameJComboBox
   VAR f_normalJRadioButton
   VAR f_okJButton
   VAR f_pressJRadioButton
   VAR f_releaseJRadioButton
   VAR f_sequenceJRadioButton
   VAR f_simultaneousJRadioButton
   VAR f_testJLabel
   VAR f_textJTextField
   VAR f_timeJTextField
   VAR f_titleJLabel
   MESSAGE initFields_KeyboardActionScriptInputJPanel METHOD jm1()
   MESSAGE jinit_KeyboardActionScriptInputJPanel_1 METHOD jm2(l_keyActionScriptInputInterface)
   METHOD set_0()
   METHOD updateInputType_0()
   METHOD getSelectedKey_0()
   METHOD updateKeys_0()
   METHOD update_0()
   METHOD getKeyActionJDialog_0()
   METHOD setKeyActionJDialog_1(l_keyActionJDialog)
   METHOD initComponents_0()
   METHOD prependText_1(l_integer)
   MESSAGE keyIntegerJComboBoxActionPerformed_1 METHOD jm3(l_evt)
   MESSAGE sequenceJRadioButtonActionPerformed_1 METHOD jm4(l_evt)
   MESSAGE simultaneousJRadioButtonActionPerformed_1 METHOD jm5(l_evt)
   MESSAGE keyNameJComboBoxActionPerformed_1 METHOD jm6(l_evt)
   METHOD okJButtonActionPerformed_1(l_evt)
   MESSAGE keyActionJButtonActionPerformed_1 METHOD jm7(l_evt)
   MESSAGE normalJRadioButtonActionPerformed_1 METHOD jm8(l_evt)
   MESSAGE releaseJRadioButtonActionPerformed_1 METHOD jm9(l_evt)
   MESSAGE pressJRadioButtonActionPerformed_1 METHOD jm10(l_evt)
ENDCLASS

CREATE CLASS KeyboardActionScriptInputJPanel_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION KeyboardActionScriptInputJPanel_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := KeyboardActionScriptInputJPanel_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS KeyboardActionScriptInputJPanel_jstatics
   RETURN Self

METHOD jm1() CLASS KeyboardActionScriptInputJPanel
   KeyboardActionScriptInputJPanel_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2(l_keyActionScriptInputInterface) CLASS KeyboardActionScriptInputJPanel
   LOCAL l_defaultComboBoxModel
   ::JPanel:jinit_JPanel_0()
   ::initFields_KeyboardActionScriptInputJPanel()
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ::initComponents_0()
        Self:f_keyActionScriptInputInterface := l_keyActionScriptInputInterface
        l_defaultComboBoxModel := DefaultComboBoxModel():jinit_DefaultComboBoxModel_0()
        l_defaultComboBoxModel:addElement_1( TempInputRobotNames_jcls():f_DX_NAME )
        l_defaultComboBoxModel:addElement_1( InputRobot_jcls():f_NAME )
        Self:f_inputAutomationTypeJComboBox:setModel_1( l_defaultComboBoxModel )
        Self:f_keyNameJComboBox:setModel_1( KeyNameDefaultComboBoxModelFactory_jcls():getInstance_0() )
        Self:f_keyIntegerJComboBox:setModel_1( KeyCharDefaultComboBoxModelFactory_jcls():getInstance_0() )
        IF Self:f_keyActionScriptInputInterface:isNormal_0()
            Self:f_normalJRadioButton:setSelected_1( .T. )
            Self:f_pressJRadioButton:setSelected_1( .F. )
            Self:f_releaseJRadioButton:setSelected_1( .F. )
        ELSEIF Self:f_keyActionScriptInputInterface:isPress_0()
            Self:f_normalJRadioButton:setSelected_1( .F. )
            Self:f_pressJRadioButton:setSelected_1( .T. )
            Self:f_releaseJRadioButton:setSelected_1( .F. )
        ELSEIF Self:f_keyActionScriptInputInterface:isRelease_0()
            Self:f_normalJRadioButton:setSelected_1( .F. )
            Self:f_pressJRadioButton:setSelected_1( .F. )
            Self:f_releaseJRadioButton:setSelected_1( .T. )
        ENDIF
        ::set_0()
   RETURN Self

    
METHOD set_0() CLASS KeyboardActionScriptInputJPanel
   LOCAL l_inputTypeComboBoxModel
        l_inputTypeComboBoxModel := Self:f_inputAutomationTypeJComboBox:getModel_0()
        l_inputTypeComboBoxModel:setSelectedItem_1( Self:f_keyActionScriptInputInterface:getInputRobotInterface_0():getName_0() )
        Self:f_textJTextField:setText_1( Self:f_keyActionScriptInputInterface:getText_0() )
        Self:f_delayJTextField:setText_1( Integer_jcls():toString_1( Self:f_keyActionScriptInputInterface:getDelayBetweenKeys_0() ) )
        Self:f_timeJTextField:setText_1( Integer_jcls():toString_1( Self:f_keyActionScriptInputInterface:getTime_0() ) )
        Self:f_keyActionScriptInputInterface:log_0()
    RETURN NIL

    
METHOD updateInputType_0() CLASS KeyboardActionScriptInputJPanel
   LOCAL l_comboBoxModel, l_selectedItem
        l_comboBoxModel := Self:f_inputAutomationTypeJComboBox:getModel_0()
        l_selectedItem := l_comboBoxModel:getSelectedItem_0()
        IF ( ! StringValidationUtil_jcls():getInstance_0():isEmpty_1( l_selectedItem ) )
            Self:f_keyActionScriptInputInterface:setInputRobotInterface_1( InputRobotFactory_jcls():getInstance_0():get_1( l_selectedItem ) )
        ENDIF
    RETURN NIL

    
METHOD getSelectedKey_0() CLASS KeyboardActionScriptInputJPanel
   LOCAL l_comboBoxModel, l_selectedItem
        l_comboBoxModel := Self:f_keyNameJComboBox:getModel_0()
        l_selectedItem := l_comboBoxModel:getSelectedItem_0()
        IF ( ! StringValidationUtil_jcls():getInstance_0():isEmpty_1( l_selectedItem ) )
            RETURN KeySingletonFactory_jcls():getHashtable_0():get_1( l_selectedItem )
        ENDIF
        RETURN NIL

    
METHOD updateKeys_0() CLASS KeyboardActionScriptInputJPanel
   LOCAL l_text
        l_text := Self:f_textJTextField:getText_0()
        Self:f_keyActionScriptInputInterface:setText_1( l_text )
    RETURN NIL

    
METHOD update_0() CLASS KeyboardActionScriptInputJPanel
        ::updateInputType_0()
        ::updateKeys_0()
        Self:f_keyActionScriptInputInterface:setTime_1( Integer_jcls():valueOf_1( Self:f_timeJTextField:getText_0() ):intValue_0() )
        Self:f_keyActionScriptInputInterface:log_0()
    RETURN NIL

    
METHOD getKeyActionJDialog_0() CLASS KeyboardActionScriptInputJPanel
        RETURN Self:f_keyActionJDialog

    
METHOD setKeyActionJDialog_1(l_keyActionJDialog) CLASS KeyboardActionScriptInputJPanel
        Self:f_keyActionJDialog := l_keyActionJDialog
    RETURN NIL

    
METHOD initComponents_0() CLASS KeyboardActionScriptInputJPanel
   LOCAL l_keyActionJDialogLayout, l_layout
        Self:f_keyActionJDialog := JDialog():jinit_JDialog_0()
        Self:f_titleJLabel := JLabel():jinit_JLabel_0()
        Self:f_addKeyJLabel := JLabel():jinit_JLabel_0()
        Self:f_keyNameJComboBox := JComboBox():jinit_JComboBox_0()
        Self:f_timeJTextField := JTextField():jinit_JTextField_0()
        Self:f_holdTimeJLabel := JLabel():jinit_JLabel_0()
        Self:f_inputAutomationTypeJComboBox := JComboBox():jinit_JComboBox_0()
        Self:f_inputTypeJLabel := JLabel():jinit_JLabel_0()
        Self:f_delayJTextField := JTextField():jinit_JTextField_0()
        Self:f_delayBetweenJLabel := JLabel():jinit_JLabel_0()
        Self:f_testJLabel := JLabel():jinit_JLabel_0()
        Self:f_textJTextField := JTextField():jinit_JTextField_0()
        Self:f_pressJRadioButton := JRadioButton():jinit_JRadioButton_0()
        Self:f_releaseJRadioButton := JRadioButton():jinit_JRadioButton_0()
        Self:f_normalJRadioButton := JRadioButton():jinit_JRadioButton_0()
        Self:f_simultaneousJRadioButton := JRadioButton():jinit_JRadioButton_0()
        Self:f_sequenceJRadioButton := JRadioButton():jinit_JRadioButton_0()
        Self:f_jPanel1 := JPanel():jinit_JPanel_0()
        Self:f_okJButton := JButton():jinit_JButton_0()
        Self:f_keyIntegerJComboBox := JComboBox():jinit_JComboBox_0()
        Self:f_keyActionJButton := JButton():jinit_JButton_0()
        Self:f_jLabel1 := JLabel():jinit_JLabel_0()
        Self:f_keyActionJDialog:setMinimumSize_1( Dimension():jinit_Dimension_2( 255, 280 ) )
        Self:f_titleJLabel:setHorizontalAlignment_1( SwingConstants_jcls():f_CENTER )
        Self:f_titleJLabel:setText_1( e"Keyboard Input Options" )
        Self:f_addKeyJLabel:setText_1( e"Add Key:" )
        Self:f_keyNameJComboBox:addActionListener_1( KeyboardActionScriptInputJPanel__652968ce20():jinit_KeyboardActionScriptInputJ_d9d7ec48cd( Self ) )
        Self:f_timeJTextField:setText_1( CommonPhoneStrings_jcls():getInstance_0():f_ZERO )
        Self:f_holdTimeJLabel:setText_1( e"Hold Time (ms):" )
        Self:f_inputTypeJLabel:setText_1( e"Input Type:" )
        Self:f_delayJTextField:setText_1( CommonPhoneStrings_jcls():getInstance_0():f_ZERO )
        Self:f_delayBetweenJLabel:setText_1( e"Delay Between Keys (ms):" )
        Self:f_testJLabel:setText_1( e"Text:" )
        Self:f_textJTextField:setText_1( CommonPhoneStrings_jcls():getInstance_0():f_ZERO )
        Self:f_pressJRadioButton:setText_1( e"Press" )
        Self:f_pressJRadioButton:setBorder_1( BorderFactory_jcls():createEmptyBorder_4( 0, 0, 0, 0 ) )
        Self:f_pressJRadioButton:setMargin_1( Insets():jinit_Insets_4( 0, 0, 0, 0 ) )
        Self:f_pressJRadioButton:addActionListener_1( KeyboardActionScriptInputJPanel__652968ce21():jinit_KeyboardActionScriptInputJ_d9d7ec4c8e( Self ) )
        Self:f_releaseJRadioButton:setText_1( e"Release" )
        Self:f_releaseJRadioButton:setBorder_1( BorderFactory_jcls():createEmptyBorder_4( 0, 0, 0, 0 ) )
        Self:f_releaseJRadioButton:setMargin_1( Insets():jinit_Insets_4( 0, 0, 0, 0 ) )
        Self:f_releaseJRadioButton:addActionListener_1( KeyboardActionScriptInputJPanel__652968ce22():jinit_KeyboardActionScriptInputJ_d9d7ec504f( Self ) )
        Self:f_normalJRadioButton:setSelected_1( .T. )
        Self:f_normalJRadioButton:setText_1( e"Normal" )
        Self:f_normalJRadioButton:setBorder_1( BorderFactory_jcls():createEmptyBorder_4( 0, 0, 0, 0 ) )
        Self:f_normalJRadioButton:setMargin_1( Insets():jinit_Insets_4( 0, 0, 0, 0 ) )
        Self:f_normalJRadioButton:addActionListener_1( KeyboardActionScriptInputJPanel__652968ce23():jinit_KeyboardActionScriptInputJ_d9d7ec5410( Self ) )
        Self:f_simultaneousJRadioButton:setSelected_1( .T. )
        Self:f_simultaneousJRadioButton:setText_1( e"Simultaneous" )
        Self:f_simultaneousJRadioButton:setBorder_1( BorderFactory_jcls():createEmptyBorder_4( 0, 0, 0, 0 ) )
        Self:f_simultaneousJRadioButton:setMargin_1( Insets():jinit_Insets_4( 0, 0, 0, 0 ) )
        Self:f_simultaneousJRadioButton:addActionListener_1( KeyboardActionScriptInputJPanel__652968ce24():jinit_KeyboardActionScriptInputJ_d9d7ec57d1( Self ) )
        Self:f_sequenceJRadioButton:setText_1( e"Sequence" )
        Self:f_sequenceJRadioButton:setBorder_1( BorderFactory_jcls():createEmptyBorder_4( 0, 0, 0, 0 ) )
        Self:f_sequenceJRadioButton:setMargin_1( Insets():jinit_Insets_4( 0, 0, 0, 0 ) )
        Self:f_sequenceJRadioButton:addActionListener_1( KeyboardActionScriptInputJPanel__652968ce25():jinit_KeyboardActionScriptInputJ_d9d7ec5b92( Self ) )
        Self:f_okJButton:setText_1( e"OK" )
        Self:f_okJButton:setHorizontalTextPosition_1( SwingConstants_jcls():f_CENTER )
        Self:f_okJButton:addActionListener_1( KeyboardActionScriptInputJPanel__652968ce26():jinit_KeyboardActionScriptInputJ_d9d7ec5f53( Self ) )
        Self:f_jPanel1:add_1( Self:f_okJButton )
        Self:f_keyIntegerJComboBox:addActionListener_1( KeyboardActionScriptInputJPanel__652968ce27():jinit_KeyboardActionScriptInputJ_d9d7ec6314( Self ) )
        l_keyActionJDialogLayout := GroupLayout():jinit_GroupLayout_1( Self:f_keyActionJDialog:getContentPane_0() )
        Self:f_keyActionJDialog:getContentPane_0():setLayout_1( l_keyActionJDialogLayout )
        l_keyActionJDialogLayout:setHorizontalGroup_1( l_keyActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_keyActionJDialogLayout:createSequentialGroup_0():addContainerGap_0():addGroup_1( l_keyActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_keyActionJDialogLayout:createSequentialGroup_0():addGroup_1( l_keyActionJDialogLayout:createParallelGroup_2( GroupLayout_jcls():f_Alignment:f_LEADING, .F. ):addComponent_4( ::f_addKeyJLabel, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ):addComponent_4( ::f_inputTypeJLabel, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ) ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addGroup_1( l_keyActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_TRAILING ):addComponent_4( ::f_inputAutomationTypeJComboBox, 0, 148, Short_jcls():f_MAX_VALUE ):addComponent_5( ::f_textJTextField, GroupLayout_jcls():f_Alignment:f_LEADING, GroupLayout_jcls():f_DEFAULT_SIZE, 148, Short_jcls():f_MAX_VALUE ):addGroup_1( l_keyActionJDialogLayout:createSequentialGroup_0():addComponent_4( ::f_keyNameJComboBox, 0, 101, Short_jcls():f_MAX_VALUE ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_4( ::f_keyIntegerJComboBox, GroupLayout_jcls():f_PREFERRED_SIZE, 41, GroupLayout_jcls():f_PREFERRED_SIZE ) ) ) ):addComponent_4( ::f_testJLabel, GroupLayout_jcls():f_PREFERRED_SIZE, 60, GroupLayout_jcls():f_PREFERRED_SIZE ):addGroup_1( l_keyActionJDialogLayout:createSequentialGroup_0():addComponent_1( ::f_normalJRadioButton ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_1( ::f_pressJRadioButton ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_1( ::f_releaseJRadioButton ):addPreferredGap_3( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED, 48, GroupLayout_jcls():f_PREFERRED_SIZE ) ):addGroup_2( GroupLayout_jcls():f_Alignment:f_TRAILING, l_keyActionJDialogLayout:createSequentialGroup_0():addComponent_1( ::f_holdTimeJLabel ):addGap_3( 22, 22, 22 ):addComponent_4( ::f_timeJTextField, GroupLayout_jcls():f_DEFAULT_SIZE, 113, Short_jcls():f_MAX_VALUE ) ):addGroup_1( l_keyActionJDialogLayout:createSequentialGroup_0():addComponent_1( ::f_delayBetweenJLabel ):addPreferredGap_3( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED, 15, Short_jcls():f_MAX_VALUE ):addComponent_4( ::f_delayJTextField, GroupLayout_jcls():f_PREFERRED_SIZE, 68, GroupLayout_jcls():f_PREFERRED_SIZE ) ):addGroup_1( l_keyActionJDialogLayout:createSequentialGroup_0():addComponent_1( ::f_simultaneousJRadioButton ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_1( ::f_sequenceJRadioButton ) ) ):addContainerGap_0() ):addComponent_5( ::f_titleJLabel, GroupLayout_jcls():f_Alignment:f_TRAILING, GroupLayout_jcls():f_DEFAULT_SIZE, 229, Short_jcls():f_MAX_VALUE ):addComponent_4( ::f_jPanel1, GroupLayout_jcls():f_DEFAULT_SIZE, 229, Short_jcls():f_MAX_VALUE ) )
        l_keyActionJDialogLayout:setVerticalGroup_1( l_keyActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_keyActionJDialogLayout:createSequentialGroup_0():addComponent_1( ::f_titleJLabel ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addGroup_1( l_keyActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_1( ::f_inputTypeJLabel ):addComponent_4( ::f_inputAutomationTypeJComboBox, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ) ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addGroup_1( l_keyActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_1( ::f_addKeyJLabel ):addComponent_4( ::f_keyIntegerJComboBox, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ):addComponent_4( ::f_keyNameJComboBox, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ) ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addGroup_1( l_keyActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_1( ::f_testJLabel ):addComponent_4( ::f_textJTextField, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ) ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addGroup_1( l_keyActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_1( ::f_pressJRadioButton ):addComponent_1( ::f_normalJRadioButton ):addComponent_1( ::f_releaseJRadioButton ) ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addGroup_1( l_keyActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_1( ::f_holdTimeJLabel ):addComponent_4( ::f_timeJTextField, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ) ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addGroup_1( l_keyActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_1( ::f_delayBetweenJLabel ):addComponent_4( ::f_delayJTextField, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ) ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addGroup_1( l_keyActionJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_1( ::f_simultaneousJRadioButton ):addComponent_1( ::f_sequenceJRadioButton ) ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_4( ::f_jPanel1, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ):addContainerGap_0() ) )
        ::setMinimumSize_1( Dimension():jinit_Dimension_2( 100, 0 ) )
        Self:f_keyActionJButton:setText_1( e"Edit" )
        Self:f_keyActionJButton:addActionListener_1( KeyboardActionScriptInputJPanel__652968ce28():jinit_KeyboardActionScriptInputJ_d9d7ec66d5( Self ) )
        Self:f_jLabel1:setText_1( e"Key:" )
        l_layout := GroupLayout():jinit_GroupLayout_1( Self )
        ::setLayout_1( l_layout )
        l_layout:setHorizontalGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_layout:createSequentialGroup_0():addComponent_1( ::f_jLabel1 ):addPreferredGap_3( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED, 49, Short_jcls():f_MAX_VALUE ):addComponent_1( ::f_keyActionJButton ) ) )
        l_layout:setVerticalGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_1( ::f_jLabel1 ):addComponent_1( ::f_keyActionJButton ) ) )
    RETURN NIL

    
METHOD prependText_1(l_integer) CLASS KeyboardActionScriptInputJPanel
   LOCAL l_newKey
        IF ( l_integer != NIL )
            l_newKey := ( ( ( e"" + Chr( 38 ) + e"#" ) + l_integer:toString_0() ) + e";" )
            Self:f_textJTextField:setText_1( ( l_newKey + Self:f_textJTextField:getText_0() ) )
        ENDIF
    RETURN NIL

    
METHOD jm3(l_evt) CLASS KeyboardActionScriptInputJPanel
        Self:f_keyIntegerJComboBox:getSelectedIndex_0()
        Self:f_keyNameJComboBox:setSelectedIndex_1( Self:f_keyIntegerJComboBox:getSelectedIndex_0() )
    RETURN NIL

    
METHOD jm4(l_evt) CLASS KeyboardActionScriptInputJPanel
        IF Self:f_sequenceJRadioButton:isSelected_0()
            Self:f_delayJTextField:setText_1( CommonPhoneStrings_jcls():getInstance_0():f_ONE )
            Self:f_simultaneousJRadioButton:setSelected_1( .F. )
        ENDIF
    RETURN NIL

    
METHOD jm5(l_evt) CLASS KeyboardActionScriptInputJPanel
        IF Self:f_simultaneousJRadioButton:isSelected_0()
            Self:f_delayJTextField:setText_1( CommonPhoneStrings_jcls():getInstance_0():f_ZERO )
            Self:f_sequenceJRadioButton:setSelected_1( .F. )
        ENDIF
    RETURN NIL

    
METHOD jm6(l_evt) CLASS KeyboardActionScriptInputJPanel
   LOCAL l_integer
        l_integer := ::getSelectedKey_0()
        ::prependText_1( l_integer )
        Self:f_keyIntegerJComboBox:setSelectedIndex_1( Self:f_keyNameJComboBox:getSelectedIndex_0() )
    RETURN NIL

    
METHOD okJButtonActionPerformed_1(l_evt) CLASS KeyboardActionScriptInputJPanel
   LOCAL jvcN78998, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::update_0()
            ::getKeyActionJDialog_0():setVisible_1( .F. )
        RECOVER USING jvcN78998
            IF ValType( jvcN78998 ) != "C"
                jvcN78998 := JR_Caught( jvcN78998 )
                IF JR_InstanceOf( jvcN78998, "Exception" )
                l_e := jvcN78998
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"okButtonActionPerformed", l_e )
                ELSE
                    Break( jvcN78998 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD jm7(l_evt) CLASS KeyboardActionScriptInputJPanel
        ::getKeyActionJDialog_0():setVisible_1( .T. )
    RETURN NIL

    
METHOD jm8(l_evt) CLASS KeyboardActionScriptInputJPanel
        IF Self:f_normalJRadioButton:isSelected_0()
            Self:f_keyActionScriptInputInterface:setNormal_0()
            Self:f_pressJRadioButton:setSelected_1( .F. )
            Self:f_releaseJRadioButton:setSelected_1( .F. )
        ENDIF
    RETURN NIL

    
METHOD jm9(l_evt) CLASS KeyboardActionScriptInputJPanel
        IF Self:f_releaseJRadioButton:isSelected_0()
            Self:f_keyActionScriptInputInterface:setRelease_1( .T. )
            Self:f_keyActionScriptInputInterface:setPress_1( .F. )
            Self:f_pressJRadioButton:setSelected_1( .F. )
            Self:f_normalJRadioButton:setSelected_1( .F. )
        ENDIF
    RETURN NIL

    
METHOD jm10(l_evt) CLASS KeyboardActionScriptInputJPanel
        IF Self:f_pressJRadioButton:isSelected_0()
            Self:f_keyActionScriptInputInterface:setPress_1( .T. )
            Self:f_keyActionScriptInputInterface:setRelease_1( .F. )
            Self:f_releaseJRadioButton:setSelected_1( .F. )
            Self:f_normalJRadioButton:setSelected_1( .F. )
        ENDIF
    RETURN NIL


CREATE CLASS KeyboardActionScriptInputJPanel__652968ce20 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_KeyboardActionScriptI_a07a6248f4 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_KeyboardActionScriptInputJ_d9d7ec48cd METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS KeyboardActionScriptInputJPanel__652968ce20_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION KeyboardActionScriptInputJPanel__652968ce20_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := KeyboardActionScriptInputJPanel__652968ce20_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS KeyboardActionScriptInputJPanel__652968ce20_jstatics
   RETURN Self

METHOD jm1() CLASS KeyboardActionScriptInputJPanel__652968ce20
   KeyboardActionScriptInputJPanel__652968ce20_jcls()
   RETURN Self

METHOD jifaces() CLASS KeyboardActionScriptInputJPanel__652968ce20
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS KeyboardActionScriptInputJPanel__652968ce20
   ::JObject:jinit_JObject_0()
   ::initFields_KeyboardActionScriptI_a07a6248f4()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS KeyboardActionScriptInputJPanel__652968ce20
            ::f_jouter:keyNameJComboBoxActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS KeyboardActionScriptInputJPanel__652968ce21 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_KeyboardActionScriptI_a07a6248f5 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_KeyboardActionScriptInputJ_d9d7ec4c8e METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS KeyboardActionScriptInputJPanel__652968ce21_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION KeyboardActionScriptInputJPanel__652968ce21_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := KeyboardActionScriptInputJPanel__652968ce21_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS KeyboardActionScriptInputJPanel__652968ce21_jstatics
   RETURN Self

METHOD jm1() CLASS KeyboardActionScriptInputJPanel__652968ce21
   KeyboardActionScriptInputJPanel__652968ce21_jcls()
   RETURN Self

METHOD jifaces() CLASS KeyboardActionScriptInputJPanel__652968ce21
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS KeyboardActionScriptInputJPanel__652968ce21
   ::JObject:jinit_JObject_0()
   ::initFields_KeyboardActionScriptI_a07a6248f5()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS KeyboardActionScriptInputJPanel__652968ce21
            ::f_jouter:pressJRadioButtonActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS KeyboardActionScriptInputJPanel__652968ce22 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_KeyboardActionScriptI_a07a6248f6 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_KeyboardActionScriptInputJ_d9d7ec504f METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS KeyboardActionScriptInputJPanel__652968ce22_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION KeyboardActionScriptInputJPanel__652968ce22_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := KeyboardActionScriptInputJPanel__652968ce22_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS KeyboardActionScriptInputJPanel__652968ce22_jstatics
   RETURN Self

METHOD jm1() CLASS KeyboardActionScriptInputJPanel__652968ce22
   KeyboardActionScriptInputJPanel__652968ce22_jcls()
   RETURN Self

METHOD jifaces() CLASS KeyboardActionScriptInputJPanel__652968ce22
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS KeyboardActionScriptInputJPanel__652968ce22
   ::JObject:jinit_JObject_0()
   ::initFields_KeyboardActionScriptI_a07a6248f6()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS KeyboardActionScriptInputJPanel__652968ce22
            ::f_jouter:releaseJRadioButtonActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS KeyboardActionScriptInputJPanel__652968ce23 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_KeyboardActionScriptI_a07a6248f7 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_KeyboardActionScriptInputJ_d9d7ec5410 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS KeyboardActionScriptInputJPanel__652968ce23_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION KeyboardActionScriptInputJPanel__652968ce23_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := KeyboardActionScriptInputJPanel__652968ce23_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS KeyboardActionScriptInputJPanel__652968ce23_jstatics
   RETURN Self

METHOD jm1() CLASS KeyboardActionScriptInputJPanel__652968ce23
   KeyboardActionScriptInputJPanel__652968ce23_jcls()
   RETURN Self

METHOD jifaces() CLASS KeyboardActionScriptInputJPanel__652968ce23
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS KeyboardActionScriptInputJPanel__652968ce23
   ::JObject:jinit_JObject_0()
   ::initFields_KeyboardActionScriptI_a07a6248f7()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS KeyboardActionScriptInputJPanel__652968ce23
            ::f_jouter:normalJRadioButtonActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS KeyboardActionScriptInputJPanel__652968ce24 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_KeyboardActionScriptI_a07a6248f8 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_KeyboardActionScriptInputJ_d9d7ec57d1 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS KeyboardActionScriptInputJPanel__652968ce24_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION KeyboardActionScriptInputJPanel__652968ce24_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := KeyboardActionScriptInputJPanel__652968ce24_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS KeyboardActionScriptInputJPanel__652968ce24_jstatics
   RETURN Self

METHOD jm1() CLASS KeyboardActionScriptInputJPanel__652968ce24
   KeyboardActionScriptInputJPanel__652968ce24_jcls()
   RETURN Self

METHOD jifaces() CLASS KeyboardActionScriptInputJPanel__652968ce24
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS KeyboardActionScriptInputJPanel__652968ce24
   ::JObject:jinit_JObject_0()
   ::initFields_KeyboardActionScriptI_a07a6248f8()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS KeyboardActionScriptInputJPanel__652968ce24
            ::f_jouter:simultaneousJRadioButtonActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS KeyboardActionScriptInputJPanel__652968ce25 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_KeyboardActionScriptI_a07a6248f9 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_KeyboardActionScriptInputJ_d9d7ec5b92 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS KeyboardActionScriptInputJPanel__652968ce25_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION KeyboardActionScriptInputJPanel__652968ce25_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := KeyboardActionScriptInputJPanel__652968ce25_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS KeyboardActionScriptInputJPanel__652968ce25_jstatics
   RETURN Self

METHOD jm1() CLASS KeyboardActionScriptInputJPanel__652968ce25
   KeyboardActionScriptInputJPanel__652968ce25_jcls()
   RETURN Self

METHOD jifaces() CLASS KeyboardActionScriptInputJPanel__652968ce25
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS KeyboardActionScriptInputJPanel__652968ce25
   ::JObject:jinit_JObject_0()
   ::initFields_KeyboardActionScriptI_a07a6248f9()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS KeyboardActionScriptInputJPanel__652968ce25
            ::f_jouter:sequenceJRadioButtonActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS KeyboardActionScriptInputJPanel__652968ce26 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_KeyboardActionScriptI_a07a6248fa METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_KeyboardActionScriptInputJ_d9d7ec5f53 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS KeyboardActionScriptInputJPanel__652968ce26_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION KeyboardActionScriptInputJPanel__652968ce26_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := KeyboardActionScriptInputJPanel__652968ce26_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS KeyboardActionScriptInputJPanel__652968ce26_jstatics
   RETURN Self

METHOD jm1() CLASS KeyboardActionScriptInputJPanel__652968ce26
   KeyboardActionScriptInputJPanel__652968ce26_jcls()
   RETURN Self

METHOD jifaces() CLASS KeyboardActionScriptInputJPanel__652968ce26
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS KeyboardActionScriptInputJPanel__652968ce26
   ::JObject:jinit_JObject_0()
   ::initFields_KeyboardActionScriptI_a07a6248fa()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS KeyboardActionScriptInputJPanel__652968ce26
            ::f_jouter:okJButtonActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS KeyboardActionScriptInputJPanel__652968ce27 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_KeyboardActionScriptI_a07a6248fb METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_KeyboardActionScriptInputJ_d9d7ec6314 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS KeyboardActionScriptInputJPanel__652968ce27_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION KeyboardActionScriptInputJPanel__652968ce27_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := KeyboardActionScriptInputJPanel__652968ce27_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS KeyboardActionScriptInputJPanel__652968ce27_jstatics
   RETURN Self

METHOD jm1() CLASS KeyboardActionScriptInputJPanel__652968ce27
   KeyboardActionScriptInputJPanel__652968ce27_jcls()
   RETURN Self

METHOD jifaces() CLASS KeyboardActionScriptInputJPanel__652968ce27
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS KeyboardActionScriptInputJPanel__652968ce27
   ::JObject:jinit_JObject_0()
   ::initFields_KeyboardActionScriptI_a07a6248fb()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS KeyboardActionScriptInputJPanel__652968ce27
            ::f_jouter:keyIntegerJComboBoxActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS KeyboardActionScriptInputJPanel__652968ce28 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_KeyboardActionScriptI_a07a6248fc METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_KeyboardActionScriptInputJ_d9d7ec66d5 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS KeyboardActionScriptInputJPanel__652968ce28_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION KeyboardActionScriptInputJPanel__652968ce28_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := KeyboardActionScriptInputJPanel__652968ce28_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS KeyboardActionScriptInputJPanel__652968ce28_jstatics
   RETURN Self

METHOD jm1() CLASS KeyboardActionScriptInputJPanel__652968ce28
   KeyboardActionScriptInputJPanel__652968ce28_jcls()
   RETURN Self

METHOD jifaces() CLASS KeyboardActionScriptInputJPanel__652968ce28
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS KeyboardActionScriptInputJPanel__652968ce28
   ::JObject:jinit_JObject_0()
   ::initFields_KeyboardActionScriptI_a07a6248fc()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS KeyboardActionScriptInputJPanel__652968ce28
            ::f_jouter:keyActionJButtonActionPerformed_1( l_evt )
        RETURN NIL



