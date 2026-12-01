// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.generic.configuration
#include "hbclass.ch"

CREATE CLASS GenericModuleConfigurationJPanel INHERIT JPanel
   VAR f_logUtil
   VAR f_stringUtil
   VAR f_commonStrings
   VAR f_genericProfiles
   VAR f_selectedGenericProfile
   VAR f_blankGenericProfileActionsJPanel
   VAR f_buttonGroup2
   VAR f_captureComparisonJCheckBox
   VAR f_captureMotionAnalysisJCheckBox
   VAR f_deleteProfileJButton
   VAR f_genericJTabbedPane
   VAR f_genericProfilesJList
   VAR f_genericProfilesJPanel
   VAR f_genericProfilesJScrollPane
   VAR f_jLabel1
   VAR f_jLabel2
   VAR f_jLabel3
   VAR f_jPanel1
   VAR f_newProfileJButton
   VAR f_newProfileJDialog
   VAR f_newProfileNameJLabel
   VAR f_newProfileNameJTextField
   VAR f_okNewProfileJButton
   VAR f_savedCaptureJRadioButton
   VAR f_screenCaptureJRadioButton
   MESSAGE initFields_GenericModuleConfigurationJPanel METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_GenericModuleConfigurationJPanel_0 METHOD jm2()
   METHOD initComponents_0()
   MESSAGE savedCaptureJRadioButtonActionPerformed_1 METHOD jm3(l_evt)
   MESSAGE screenCaptureJRadioButtonActionPerformed_1 METHOD jm4(l_evt)
   MESSAGE captureMotionAnalysisJCheckBoxAc_e89a7aa5e2 METHOD jm5(l_evt)
   MESSAGE captureComparisonJCheckBoxActionPerformed_1 METHOD jm6(l_evt)
   METHOD updateProfileUI_1(l_profileNameString)
   METHOD selectFirstElement_0()
   METHOD updateProfileOptions_0()
   MESSAGE getBlankGenericProfileActionsJPanel_0 METHOD jm7()
   MESSAGE setBlankGenericProfileActionsJPanel_1 METHOD jm8(l_blankGenericProfileActionsJPanel)
   METHOD getGenericProfiles_0()
   METHOD setGenericProfiles_1(l_genericProfiles)
   METHOD getSelectedGenericProfile_0()
   METHOD setSelectedGenericProfile_1(l_selectedGenericProfile)
   MESSAGE genericProfilesJListValueChanged_1 METHOD jm9(l_evt)
   MESSAGE deleteProfileJButtonActionPerformed_1 METHOD jm10(l_evt)
   MESSAGE okNewProfileJButtonActionPerformed_1 METHOD jm11(l_evt)
   MESSAGE newProfileJButtonActionPerformed_1 METHOD jm12(l_evt)
ENDCLASS

CREATE CLASS GenericModuleConfigurationJPanel_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GenericModuleConfigurationJPanel_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericModuleConfigurationJPanel_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericModuleConfigurationJPanel_jstatics
   RETURN Self

METHOD jm1() CLASS GenericModuleConfigurationJPanel
   GenericModuleConfigurationJPanel_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_stringUtil := StringUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS GenericModuleConfigurationJPanel
   RETURN " GenericModuleConfigurationInterface " + ::JPanel:jifaces()

    
METHOD jm2() CLASS GenericModuleConfigurationJPanel
   ::JPanel:jinit_JPanel_0()
   ::initFields_GenericModuleConfigurationJPanel()
        ::initComponents_0()
        ::setGenericProfiles_1( GenericProfiles():jinit_GenericProfiles_1( GenericProfiles_jcls():f_DEFAULT_FILE ) )
        ::selectFirstElement_0()
   RETURN Self

    
METHOD initComponents_0() CLASS GenericModuleConfigurationJPanel
   LOCAL l_newProfileJDialogLayout, l_jPanel1Layout, l_genericProfilesJPanelLayout, l_blankGenericProfileActionsJPanelLayout
        Self:f_newProfileJDialog := JDialog():jinit_JDialog_0()
        Self:f_okNewProfileJButton := JButton():jinit_JButton_0()
        Self:f_newProfileNameJLabel := JLabel():jinit_JLabel_0()
        Self:f_newProfileNameJTextField := JTextField():jinit_JTextField_0()
        Self:f_buttonGroup2 := ButtonGroup():jinit_ButtonGroup_0()
        Self:f_genericJTabbedPane := JTabbedPane():jinit_JTabbedPane_0()
        Self:f_genericProfilesJPanel := JPanel():jinit_JPanel_0()
        Self:f_genericProfilesJScrollPane := JScrollPane():jinit_JScrollPane_0()
        Self:f_genericProfilesJList := JList():jinit_JList_0()
        Self:f_newProfileJButton := JButton():jinit_JButton_0()
        Self:f_deleteProfileJButton := JButton():jinit_JButton_0()
        Self:f_jPanel1 := JPanel():jinit_JPanel_0()
        Self:f_screenCaptureJRadioButton := JRadioButton():jinit_JRadioButton_0()
        Self:f_jLabel1 := JLabel():jinit_JLabel_0()
        Self:f_jLabel2 := JLabel():jinit_JLabel_0()
        Self:f_savedCaptureJRadioButton := JRadioButton():jinit_JRadioButton_0()
        Self:f_captureMotionAnalysisJCheckBox := JCheckBox():jinit_JCheckBox_0()
        Self:f_captureComparisonJCheckBox := JCheckBox():jinit_JCheckBox_0()
        Self:f_jLabel3 := JLabel():jinit_JLabel_0()
        Self:f_blankGenericProfileActionsJPanel := JPanel():jinit_JPanel_0()
        Self:f_newProfileJDialog:setMinimumSize_1( Dimension():jinit_Dimension_2( 250, 150 ) )
        Self:f_newProfileJDialog:setResizable_1( .F. )
        Self:f_okNewProfileJButton:setText_1( e"Ok" )
        Self:f_okNewProfileJButton:addActionListener_1( GenericModuleConfigurationJPanel_93ed30a3a6():jinit_GenericModuleConfiguration_a363530213( Self ) )
        Self:f_newProfileNameJLabel:setText_1( e"New Profile Name" )
        l_newProfileJDialogLayout := GroupLayout():jinit_GroupLayout_1( Self:f_newProfileJDialog:getContentPane_0() )
        Self:f_newProfileJDialog:getContentPane_0():setLayout_1( l_newProfileJDialogLayout )
        l_newProfileJDialogLayout:setHorizontalGroup_1( l_newProfileJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_newProfileJDialogLayout:createSequentialGroup_0():addGroup_1( l_newProfileJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_newProfileJDialogLayout:createSequentialGroup_0():addGap_3( 80, 80, 80 ):addComponent_1( ::f_newProfileNameJLabel ) ):addGroup_1( l_newProfileJDialogLayout:createSequentialGroup_0():addGap_3( 30, 30, 30 ):addComponent_4( ::f_newProfileNameJTextField, GroupLayout_jcls():f_PREFERRED_SIZE, 180, GroupLayout_jcls():f_PREFERRED_SIZE ) ):addGroup_1( l_newProfileJDialogLayout:createSequentialGroup_0():addGap_3( 100, 100, 100 ):addComponent_1( ::f_okNewProfileJButton ) ) ):addContainerGap_2( 35, Short_jcls():f_MAX_VALUE ) ) )
        l_newProfileJDialogLayout:setVerticalGroup_1( l_newProfileJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_newProfileJDialogLayout:createSequentialGroup_0():addGap_3( 10, 10, 10 ):addComponent_1( ::f_newProfileNameJLabel ):addGap_3( 16, 16, 16 ):addComponent_4( ::f_newProfileNameJTextField, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ):addGap_3( 20, 20, 20 ):addComponent_1( ::f_okNewProfileJButton ) ) )
        ::setLayout_1( GridLayout():jinit_GridLayout_2( 1, 0 ) )
        ::setMinimumSize_1( Dimension():jinit_Dimension_2( 400, 300 ) )
        ::setPreferredSize_1( Dimension():jinit_Dimension_2( 700, 700 ) )
        Self:f_genericJTabbedPane:setToolTipText_1( Self:f_stringUtil:f_EMPTY_STRING )
        Self:f_genericJTabbedPane:setMinimumSize_1( Dimension():jinit_Dimension_2( 800, 600 ) )
        Self:f_genericProfilesJPanel:setMinimumSize_1( Dimension():jinit_Dimension_2( 400, 300 ) )
        Self:f_genericProfilesJPanel:setPreferredSize_1( Dimension():jinit_Dimension_2( 0, 0 ) )
        Self:f_genericProfilesJList:addListSelectionListener_1( GenericModuleConfigurationJPanel_93ed30a3a7():jinit_GenericModuleConfiguration_a3635305d4( Self ) )
        Self:f_genericProfilesJScrollPane:setViewportView_1( Self:f_genericProfilesJList )
        Self:f_newProfileJButton:setText_1( e"New" )
        Self:f_newProfileJButton:setToolTipText_1( e"Creates a new profile" )
        Self:f_newProfileJButton:addActionListener_1( GenericModuleConfigurationJPanel_93ed30a3a8():jinit_GenericModuleConfiguration_a363530995( Self ) )
        Self:f_deleteProfileJButton:setText_1( e"Delete" )
        Self:f_deleteProfileJButton:setToolTipText_1( e"Deletes the selected profile" )
        Self:f_deleteProfileJButton:addActionListener_1( GenericModuleConfigurationJPanel_93ed30a3a9():jinit_GenericModuleConfiguration_a363530d56( Self ) )
        Self:f_jPanel1:setPreferredSize_1( Dimension():jinit_Dimension_2( 1000, 100 ) )
        Self:f_screenCaptureJRadioButton:setText_1( e"Screen Captures" )
        Self:f_screenCaptureJRadioButton:setToolTipText_1( e"Records the screen into memory for logical processing" )
        Self:f_screenCaptureJRadioButton:setBorder_1( BorderFactory_jcls():createEmptyBorder_4( 0, 0, 0, 0 ) )
        Self:f_screenCaptureJRadioButton:setMargin_1( Insets():jinit_Insets_4( 0, 0, 0, 0 ) )
        Self:f_screenCaptureJRadioButton:addActionListener_1( GenericModuleConfigurationJPanel_93ed30a3aa():jinit_GenericModuleConfiguration_a363531117( Self ) )
        Self:f_jLabel1:setText_1( e"Profile Options" )
        Self:f_jLabel2:setText_1( e"Process From:" )
        Self:f_savedCaptureJRadioButton:setText_1( e"Saved Images" )
        Self:f_savedCaptureJRadioButton:setToolTipText_1( e"Loads images from files for logical processing.  Usually for debugging your profile actions" )
        Self:f_savedCaptureJRadioButton:setBorder_1( BorderFactory_jcls():createEmptyBorder_4( 0, 0, 0, 0 ) )
        Self:f_savedCaptureJRadioButton:setMargin_1( Insets():jinit_Insets_4( 0, 0, 0, 0 ) )
        Self:f_savedCaptureJRadioButton:addActionListener_1( GenericModuleConfigurationJPanel_93ed30a3ab():jinit_GenericModuleConfiguration_a3635314d8( Self ) )
        Self:f_captureMotionAnalysisJCheckBox:setText_1( e"Motion Analysis" )
        Self:f_captureMotionAnalysisJCheckBox:setToolTipText_1( e"Uses image comparison and contraints to locate moving objects" )
        Self:f_captureMotionAnalysisJCheckBox:setBorder_1( BorderFactory_jcls():createEmptyBorder_4( 0, 0, 0, 0 ) )
        Self:f_captureMotionAnalysisJCheckBox:setMargin_1( Insets():jinit_Insets_4( 0, 0, 0, 0 ) )
        Self:f_captureMotionAnalysisJCheckBox:addActionListener_1( GenericModuleConfigurationJPanel_93ed30a3ac():jinit_GenericModuleConfiguration_a363531899( Self ) )
        Self:f_captureComparisonJCheckBox:setText_1( e"Comparison" )
        Self:f_captureComparisonJCheckBox:setToolTipText_1( e"Compares the last two input images for multi image logic" )
        Self:f_captureComparisonJCheckBox:setBorder_1( BorderFactory_jcls():createEmptyBorder_4( 0, 0, 0, 0 ) )
        Self:f_captureComparisonJCheckBox:setMargin_1( Insets():jinit_Insets_4( 0, 0, 0, 0 ) )
        Self:f_captureComparisonJCheckBox:addActionListener_1( GenericModuleConfigurationJPanel_93ed30a3ad():jinit_GenericModuleConfiguration_a363531c5a( Self ) )
        Self:f_jLabel3:setText_1( e"Image Processing:" )
        Self:f_jLabel3:setToolTipText_1( e"Turns on/off various extended image processing" )
        l_jPanel1Layout := GroupLayout():jinit_GroupLayout_1( Self:f_jPanel1 )
        Self:f_jPanel1:setLayout_1( l_jPanel1Layout )
        l_jPanel1Layout:setHorizontalGroup_1( l_jPanel1Layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_jPanel1Layout:createSequentialGroup_0():addGroup_1( l_jPanel1Layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addComponent_1( ::f_screenCaptureJRadioButton ):addComponent_1( ::f_jLabel1 ):addComponent_1( ::f_jLabel2 ):addComponent_1( ::f_savedCaptureJRadioButton ):addComponent_1( ::f_captureMotionAnalysisJCheckBox ):addComponent_1( ::f_captureComparisonJCheckBox ):addComponent_1( ::f_jLabel3 ) ):addContainerGap_2( 22, Short_jcls():f_MAX_VALUE ) ) )
        l_jPanel1Layout:setVerticalGroup_1( l_jPanel1Layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_jPanel1Layout:createSequentialGroup_0():addComponent_1( ::f_jLabel1 ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_1( ::f_jLabel2 ):addGap_3( 7, 7, 7 ):addComponent_1( ::f_screenCaptureJRadioButton ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_1( ::f_savedCaptureJRadioButton ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_1( ::f_jLabel3 ):addGap_3( 7, 7, 7 ):addComponent_1( ::f_captureComparisonJCheckBox ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_1( ::f_captureMotionAnalysisJCheckBox ):addContainerGap_2( 106, Short_jcls():f_MAX_VALUE ) ) )
        l_genericProfilesJPanelLayout := GroupLayout():jinit_GroupLayout_1( Self:f_genericProfilesJPanel )
        Self:f_genericProfilesJPanel:setLayout_1( l_genericProfilesJPanelLayout )
        l_genericProfilesJPanelLayout:setHorizontalGroup_1( l_genericProfilesJPanelLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_genericProfilesJPanelLayout:createSequentialGroup_0():addGroup_1( l_genericProfilesJPanelLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_genericProfilesJPanelLayout:createSequentialGroup_0():addComponent_1( ::f_newProfileJButton ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_1( ::f_deleteProfileJButton ) ):addGroup_1( l_genericProfilesJPanelLayout:createSequentialGroup_0():addComponent_4( ::f_genericProfilesJScrollPane, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_4( ::f_jPanel1, GroupLayout_jcls():f_DEFAULT_SIZE, 119, Short_jcls():f_MAX_VALUE ) ) ):addContainerGap_0() ) )
        l_genericProfilesJPanelLayout:setVerticalGroup_1( l_genericProfilesJPanelLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_genericProfilesJPanelLayout:createSequentialGroup_0():addGroup_1( l_genericProfilesJPanelLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_1( ::f_newProfileJButton ):addComponent_1( ::f_deleteProfileJButton ) ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addGroup_1( l_genericProfilesJPanelLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addComponent_4( ::f_jPanel1, GroupLayout_jcls():f_DEFAULT_SIZE, 246, Short_jcls():f_MAX_VALUE ):addComponent_4( ::f_genericProfilesJScrollPane, GroupLayout_jcls():f_DEFAULT_SIZE, 246, Short_jcls():f_MAX_VALUE ) ) ) )
        Self:f_genericJTabbedPane:addTab_2( e"Profiles", ::f_genericProfilesJPanel )
        l_blankGenericProfileActionsJPanelLayout := GroupLayout():jinit_GroupLayout_1( Self:f_blankGenericProfileActionsJPanel )
        Self:f_blankGenericProfileActionsJPanel:setLayout_1( l_blankGenericProfileActionsJPanelLayout )
        l_blankGenericProfileActionsJPanelLayout:setHorizontalGroup_1( l_blankGenericProfileActionsJPanelLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGap_3( 0, 395, Short_jcls():f_MAX_VALUE ) )
        l_blankGenericProfileActionsJPanelLayout:setVerticalGroup_1( l_blankGenericProfileActionsJPanelLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGap_3( 0, 275, Short_jcls():f_MAX_VALUE ) )
        Self:f_genericJTabbedPane:addTab_2( e"Actions", ::f_blankGenericProfileActionsJPanel )
        ::add_1( Self:f_genericJTabbedPane )
    RETURN NIL

    
METHOD jm3(l_evt) CLASS GenericModuleConfigurationJPanel
   LOCAL jvcN77204, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF Self:f_savedCaptureJRadioButton:isSelected_0()
                Self:f_logUtil:putF_3( e"Selected", Self, e"savedCaptureJRadioButtonActionPerformed" )
                ::getSelectedGenericProfile_0():add_1( GenericProfileDataWorkerType_jcls():f_SAVED_CAPTURE )
                ::getSelectedGenericProfile_0():remove_1( GenericProfileDataWorkerType_jcls():f_SCREEN_CAPTURE )
                Self:f_screenCaptureJRadioButton:setSelected_1( .F. )
                ::getGenericProfiles_0():save_0()
            ENDIF
        RECOVER USING jvcN77204
            IF ValType( jvcN77204 ) != "C"
                jvcN77204 := JR_Caught( jvcN77204 )
                IF JR_InstanceOf( jvcN77204, "Exception" )
                l_e := jvcN77204
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"savedCaptureJRadioButtonActionPerformed", l_e )
                ELSE
                    Break( jvcN77204 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD jm4(l_evt) CLASS GenericModuleConfigurationJPanel
   LOCAL jvcN77578, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF Self:f_screenCaptureJRadioButton:isSelected_0()
                Self:f_logUtil:putF_3( e"Selected", Self, e"screenCaptureJRadioButtonActionPerformed" )
                ::getSelectedGenericProfile_0():add_1( GenericProfileDataWorkerType_jcls():f_SCREEN_CAPTURE )
                ::getSelectedGenericProfile_0():remove_1( GenericProfileDataWorkerType_jcls():f_SAVED_CAPTURE )
                Self:f_savedCaptureJRadioButton:setSelected_1( .F. )
                ::getGenericProfiles_0():save_0()
            ENDIF
        RECOVER USING jvcN77578
            IF ValType( jvcN77578 ) != "C"
                jvcN77578 := JR_Caught( jvcN77578 )
                IF JR_InstanceOf( jvcN77578, "Exception" )
                l_e := jvcN77578
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"screenCaptureJRadioButtonActionPerformed", l_e )
                ELSE
                    Break( jvcN77578 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD jm5(l_evt) CLASS GenericModuleConfigurationJPanel
   LOCAL jvcN77952, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF Self:f_captureMotionAnalysisJCheckBox:isSelected_0()
                ::getSelectedGenericProfile_0():add_1( GenericProfileDataWorkerType_jcls():f_MOTION )
            ELSE
                ::getSelectedGenericProfile_0():remove_1( GenericProfileDataWorkerType_jcls():f_MOTION )
            ENDIF
            ::getGenericProfiles_0():save_0()
        RECOVER USING jvcN77952
            IF ValType( jvcN77952 ) != "C"
                jvcN77952 := JR_Caught( jvcN77952 )
                IF JR_InstanceOf( jvcN77952, "Exception" )
                l_e := jvcN77952
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"captureComparisonJCheckBoxActionPerformed", l_e )
                ELSE
                    Break( jvcN77952 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD jm6(l_evt) CLASS GenericModuleConfigurationJPanel
   LOCAL jvcN78266, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF Self:f_captureComparisonJCheckBox:isSelected_0()
                ::getSelectedGenericProfile_0():add_1( GenericProfileDataWorkerType_jcls():f_COMPARISON )
            ELSE
                ::getSelectedGenericProfile_0():remove_1( GenericProfileDataWorkerType_jcls():f_COMPARISON )
            ENDIF
            ::getGenericProfiles_0():save_0()
        RECOVER USING jvcN78266
            IF ValType( jvcN78266 ) != "C"
                jvcN78266 := JR_Caught( jvcN78266 )
                IF JR_InstanceOf( jvcN78266, "Exception" )
                l_e := jvcN78266
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"captureComparisonJCheckBoxActionPerformed", l_e )
                ELSE
                    Break( jvcN78266 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD updateProfileUI_1(l_profileNameString) CLASS GenericModuleConfigurationJPanel
   LOCAL l_genericProfileActionsJPanel, l_layout
        ::getBlankGenericProfileActionsJPanel_0():removeAll_0()
        IF ( l_profileNameString != NIL )
            l_genericProfileActionsJPanel := GenericProfileActionsJPanel():jinit_GenericProfileActionsJPanel_0()
            ::setSelectedGenericProfile_1( ::getGenericProfiles_0():get_1( l_profileNameString ) )
            ::getSelectedGenericProfile_0():setGenericProfileActions_1( GenericProfileActions():jinit_GenericProfileActions_2( l_genericProfileActionsJPanel, l_profileNameString ) )
            l_genericProfileActionsJPanel:setGenericProfileActions_1( ::getSelectedGenericProfile_0():getGenericProfileActions_0() )
            l_genericProfileActionsJPanel:selectFirstElement_0()
            l_layout := ::getBlankGenericProfileActionsJPanel_0():getLayout_0()
            l_layout:setHorizontalGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGap_3( 0, 395, Short_jcls():f_MAX_VALUE ):addComponent_4( l_genericProfileActionsJPanel, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ) )
            l_layout:setVerticalGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGap_3( 0, 256, Short_jcls():f_MAX_VALUE ):addComponent_4( l_genericProfileActionsJPanel, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ) )
            ::updateProfileOptions_0()
            Self:f_logUtil:putF_3( e"Setting Configuration Profile JPanel", Self, e"updateProfileUI" )
        ELSE
            Self:f_logUtil:putF_3( e"Null Configuration Profile", Self, e"updateProfileUI" )
        ENDIF
    RETURN NIL

    
METHOD selectFirstElement_0() CLASS GenericModuleConfigurationJPanel
        Self:f_genericProfilesJList:setModel_1( ::getGenericProfiles_0():getDefaultListModelHelper_0():getListModel_0() )
        IF ( Self:f_genericProfilesJList:getModel_0():getSize_0() > 0 )
            Self:f_genericProfilesJList:setSelectedValue_2( Self:f_genericProfilesJList:getModel_0():getElementAt_1( 0 ), .T. )
            ::updateProfileUI_1( Self:f_genericProfilesJList:getModel_0():getElementAt_1( 0 ) )
        ENDIF
    RETURN NIL

    
METHOD updateProfileOptions_0() CLASS GenericModuleConfigurationJPanel
   LOCAL l_genericProfile, l_vector, l_size, l_index, jvforN79963, l_genericProfileDataWorkerType
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"updateProfileOptions" )
        l_genericProfile := ::getSelectedGenericProfile_0()
        l_vector := l_genericProfile:getGenericProfileDataWorkerTypeVector_0()
        Self:f_screenCaptureJRadioButton:setSelected_1( .F. )
        Self:f_savedCaptureJRadioButton:setSelected_1( .F. )
        Self:f_captureComparisonJCheckBox:setSelected_1( .F. )
        Self:f_captureMotionAnalysisJCheckBox:setSelected_1( .F. )
        l_size := l_vector:size_0()
        l_index := 0
        jvforN79963 := .T.
        DO WHILE IIF( jvforN79963, ( jvforN79963 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_genericProfileDataWorkerType := l_vector:get_1( l_index )
            Self:f_logUtil:putF_3( ( ( l_genericProfile:getName_0() + e" has GenericProfileDataWorkerType: " ) + l_genericProfileDataWorkerType:toString_0() ), Self, e"updateProfileOptions" )
            IF ( JR_Eq( l_genericProfileDataWorkerType, GenericProfileDataWorkerType_jcls():f_SCREEN_CAPTURE ) )
                Self:f_logUtil:putF_3( e"Screen Capture Selected", Self, e"updateProfileOptions" )
                Self:f_screenCaptureJRadioButton:setSelected_1( .T. )
            ELSEIF ( JR_Eq( l_genericProfileDataWorkerType, GenericProfileDataWorkerType_jcls():f_SAVED_CAPTURE ) )
                Self:f_logUtil:putF_3( e"Saved Capture Selected", Self, e"updateProfileOptions" )
                Self:f_savedCaptureJRadioButton:setSelected_1( .T. )
            ELSEIF ( JR_Eq( l_genericProfileDataWorkerType, GenericProfileDataWorkerType_jcls():f_COMPARISON ) )
                Self:f_logUtil:putF_3( e"Checking Comparison Box", Self, e"updateProfileOptions" )
                Self:f_captureComparisonJCheckBox:setSelected_1( .T. )
            ELSEIF ( JR_Eq( l_genericProfileDataWorkerType, GenericProfileDataWorkerType_jcls():f_MOTION ) )
                Self:f_logUtil:putF_3( e"Checking Motion Box", Self, e"updateProfileOptions" )
                Self:f_captureMotionAnalysisJCheckBox:setSelected_1( .T. )
            ENDIF
        ENDDO
        IF ( ( ! Self:f_screenCaptureJRadioButton:isSelected_0() ) .AND. ( ! Self:f_savedCaptureJRadioButton:isSelected_0() ) )
            Self:f_screenCaptureJRadioButton:setSelected_1( .T. )
            ::getSelectedGenericProfile_0():add_1( GenericProfileDataWorkerType_jcls():f_SCREEN_CAPTURE )
        ENDIF
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_END, Self, e"updateProfileOptions" )
    RETURN NIL

    
METHOD jm7() CLASS GenericModuleConfigurationJPanel
        RETURN Self:f_blankGenericProfileActionsJPanel

    
METHOD jm8(l_blankGenericProfileActionsJPanel) CLASS GenericModuleConfigurationJPanel
        Self:f_blankGenericProfileActionsJPanel := l_blankGenericProfileActionsJPanel
    RETURN NIL

    
METHOD getGenericProfiles_0() CLASS GenericModuleConfigurationJPanel
        RETURN Self:f_genericProfiles

    
METHOD setGenericProfiles_1(l_genericProfiles) CLASS GenericModuleConfigurationJPanel
        Self:f_genericProfiles := l_genericProfiles
    RETURN NIL

    
METHOD getSelectedGenericProfile_0() CLASS GenericModuleConfigurationJPanel
        RETURN Self:f_selectedGenericProfile

    
METHOD setSelectedGenericProfile_1(l_selectedGenericProfile) CLASS GenericModuleConfigurationJPanel
        Self:f_selectedGenericProfile := l_selectedGenericProfile
    RETURN NIL

    
METHOD jm9(l_evt) CLASS GenericModuleConfigurationJPanel
   LOCAL l_profileNameString, jvcN81195, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_profileNameString := Self:f_genericProfilesJList:getSelectedValue_0()
            ::updateProfileUI_1( l_profileNameString )
        RECOVER USING jvcN81195
            IF ValType( jvcN81195 ) != "C"
                jvcN81195 := JR_Caught( jvcN81195 )
                IF JR_InstanceOf( jvcN81195, "Exception" )
                l_e := jvcN81195
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"genericProfilesJListValueChanged", l_e )
                ELSE
                    Break( jvcN81195 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD jm10(l_evt) CLASS GenericModuleConfigurationJPanel
   LOCAL l_anyType, l_index, jvforN81504, l_nextSelectedValueString, jvcN81445, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_anyType := Self:f_genericProfilesJList:getSelectedValues_0()
            l_index := 0
            jvforN81504 := .T.
            DO WHILE IIF( jvforN81504, ( jvforN81504 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_anyType ) ) )
                l_nextSelectedValueString := l_anyType[ l_index + 1 ]
                ::getGenericProfiles_0():remove_1( l_nextSelectedValueString )
            ENDDO
            ::selectFirstElement_0()
        RECOVER USING jvcN81445
            IF ValType( jvcN81445 ) != "C"
                jvcN81445 := JR_Caught( jvcN81445 )
                IF JR_InstanceOf( jvcN81445, "Exception" )
                l_e := jvcN81445
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"deleteProfileJButtonActionPerformed", l_e )
                ELSE
                    Break( jvcN81445 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD jm11(l_evt) CLASS GenericModuleConfigurationJPanel
   LOCAL l_newProfileName, jvcN81856, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_newProfileName := Self:f_newProfileNameJTextField:getText_0()
            ::getGenericProfiles_0():add_1( l_newProfileName )
            Self:f_genericProfilesJList:setModel_1( ::getGenericProfiles_0():getDefaultListModelHelper_0():getListModel_0() )
            Self:f_genericProfilesJList:setSelectedValue_2( l_newProfileName, .T. )
            Self:f_newProfileJDialog:setVisible_1( .F. )
            ::updateProfileUI_1( l_newProfileName )
        RECOVER USING jvcN81856
            IF ValType( jvcN81856 ) != "C"
                jvcN81856 := JR_Caught( jvcN81856 )
                IF JR_InstanceOf( jvcN81856, "Exception" )
                l_e := jvcN81856
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"okNewProfileJButtonActionPerformed", l_e )
                ELSE
                    Break( jvcN81856 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD jm12(l_evt) CLASS GenericModuleConfigurationJPanel
        Self:f_newProfileJDialog:setVisible_1( .T. )
    RETURN NIL


CREATE CLASS GenericModuleConfigurationJPanel_93ed30a3a6 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_GenericModuleConfigur_3ee5b6b97a METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_GenericModuleConfiguration_a363530213 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS GenericModuleConfigurationJPanel_93ed30a3a6_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GenericModuleConfigurationJPanel_93ed30a3a6_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericModuleConfigurationJPanel_93ed30a3a6_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericModuleConfigurationJPanel_93ed30a3a6_jstatics
   RETURN Self

METHOD jm1() CLASS GenericModuleConfigurationJPanel_93ed30a3a6
   GenericModuleConfigurationJPanel_93ed30a3a6_jcls()
   RETURN Self

METHOD jifaces() CLASS GenericModuleConfigurationJPanel_93ed30a3a6
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS GenericModuleConfigurationJPanel_93ed30a3a6
   ::JObject:jinit_JObject_0()
   ::initFields_GenericModuleConfigur_3ee5b6b97a()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS GenericModuleConfigurationJPanel_93ed30a3a6
            ::f_jouter:okNewProfileJButtonActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS GenericModuleConfigurationJPanel_93ed30a3a7 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_GenericModuleConfigur_3ee5b6b97b METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_GenericModuleConfiguration_a3635305d4 METHOD jm2(l_jouter)
   METHOD valueChanged_1(l_evt)
ENDCLASS

CREATE CLASS GenericModuleConfigurationJPanel_93ed30a3a7_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GenericModuleConfigurationJPanel_93ed30a3a7_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericModuleConfigurationJPanel_93ed30a3a7_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericModuleConfigurationJPanel_93ed30a3a7_jstatics
   RETURN Self

METHOD jm1() CLASS GenericModuleConfigurationJPanel_93ed30a3a7
   GenericModuleConfigurationJPanel_93ed30a3a7_jcls()
   RETURN Self

METHOD jifaces() CLASS GenericModuleConfigurationJPanel_93ed30a3a7
   RETURN " ListSelectionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS GenericModuleConfigurationJPanel_93ed30a3a7
   ::JObject:jinit_JObject_0()
   ::initFields_GenericModuleConfigur_3ee5b6b97b()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD valueChanged_1(l_evt) CLASS GenericModuleConfigurationJPanel_93ed30a3a7
            ::f_jouter:genericProfilesJListValueChanged_1( l_evt )
        RETURN NIL


CREATE CLASS GenericModuleConfigurationJPanel_93ed30a3a8 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_GenericModuleConfigur_3ee5b6b97c METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_GenericModuleConfiguration_a363530995 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS GenericModuleConfigurationJPanel_93ed30a3a8_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GenericModuleConfigurationJPanel_93ed30a3a8_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericModuleConfigurationJPanel_93ed30a3a8_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericModuleConfigurationJPanel_93ed30a3a8_jstatics
   RETURN Self

METHOD jm1() CLASS GenericModuleConfigurationJPanel_93ed30a3a8
   GenericModuleConfigurationJPanel_93ed30a3a8_jcls()
   RETURN Self

METHOD jifaces() CLASS GenericModuleConfigurationJPanel_93ed30a3a8
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS GenericModuleConfigurationJPanel_93ed30a3a8
   ::JObject:jinit_JObject_0()
   ::initFields_GenericModuleConfigur_3ee5b6b97c()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS GenericModuleConfigurationJPanel_93ed30a3a8
            ::f_jouter:newProfileJButtonActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS GenericModuleConfigurationJPanel_93ed30a3a9 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_GenericModuleConfigur_3ee5b6b97d METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_GenericModuleConfiguration_a363530d56 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS GenericModuleConfigurationJPanel_93ed30a3a9_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GenericModuleConfigurationJPanel_93ed30a3a9_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericModuleConfigurationJPanel_93ed30a3a9_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericModuleConfigurationJPanel_93ed30a3a9_jstatics
   RETURN Self

METHOD jm1() CLASS GenericModuleConfigurationJPanel_93ed30a3a9
   GenericModuleConfigurationJPanel_93ed30a3a9_jcls()
   RETURN Self

METHOD jifaces() CLASS GenericModuleConfigurationJPanel_93ed30a3a9
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS GenericModuleConfigurationJPanel_93ed30a3a9
   ::JObject:jinit_JObject_0()
   ::initFields_GenericModuleConfigur_3ee5b6b97d()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS GenericModuleConfigurationJPanel_93ed30a3a9
            ::f_jouter:deleteProfileJButtonActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS GenericModuleConfigurationJPanel_93ed30a3aa INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_GenericModuleConfigur_3ee5b6b97e METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_GenericModuleConfiguration_a363531117 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS GenericModuleConfigurationJPanel_93ed30a3aa_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GenericModuleConfigurationJPanel_93ed30a3aa_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericModuleConfigurationJPanel_93ed30a3aa_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericModuleConfigurationJPanel_93ed30a3aa_jstatics
   RETURN Self

METHOD jm1() CLASS GenericModuleConfigurationJPanel_93ed30a3aa
   GenericModuleConfigurationJPanel_93ed30a3aa_jcls()
   RETURN Self

METHOD jifaces() CLASS GenericModuleConfigurationJPanel_93ed30a3aa
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS GenericModuleConfigurationJPanel_93ed30a3aa
   ::JObject:jinit_JObject_0()
   ::initFields_GenericModuleConfigur_3ee5b6b97e()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS GenericModuleConfigurationJPanel_93ed30a3aa
            ::f_jouter:screenCaptureJRadioButtonActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS GenericModuleConfigurationJPanel_93ed30a3ab INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_GenericModuleConfigur_3ee5b6b97f METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_GenericModuleConfiguration_a3635314d8 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS GenericModuleConfigurationJPanel_93ed30a3ab_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GenericModuleConfigurationJPanel_93ed30a3ab_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericModuleConfigurationJPanel_93ed30a3ab_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericModuleConfigurationJPanel_93ed30a3ab_jstatics
   RETURN Self

METHOD jm1() CLASS GenericModuleConfigurationJPanel_93ed30a3ab
   GenericModuleConfigurationJPanel_93ed30a3ab_jcls()
   RETURN Self

METHOD jifaces() CLASS GenericModuleConfigurationJPanel_93ed30a3ab
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS GenericModuleConfigurationJPanel_93ed30a3ab
   ::JObject:jinit_JObject_0()
   ::initFields_GenericModuleConfigur_3ee5b6b97f()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS GenericModuleConfigurationJPanel_93ed30a3ab
            ::f_jouter:savedCaptureJRadioButtonActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS GenericModuleConfigurationJPanel_93ed30a3ac INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_GenericModuleConfigur_3ee5b6b980 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_GenericModuleConfiguration_a363531899 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS GenericModuleConfigurationJPanel_93ed30a3ac_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GenericModuleConfigurationJPanel_93ed30a3ac_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericModuleConfigurationJPanel_93ed30a3ac_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericModuleConfigurationJPanel_93ed30a3ac_jstatics
   RETURN Self

METHOD jm1() CLASS GenericModuleConfigurationJPanel_93ed30a3ac
   GenericModuleConfigurationJPanel_93ed30a3ac_jcls()
   RETURN Self

METHOD jifaces() CLASS GenericModuleConfigurationJPanel_93ed30a3ac
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS GenericModuleConfigurationJPanel_93ed30a3ac
   ::JObject:jinit_JObject_0()
   ::initFields_GenericModuleConfigur_3ee5b6b980()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS GenericModuleConfigurationJPanel_93ed30a3ac
            ::f_jouter:captureMotionAnalysisJCheckBoxAc_e89a7aa5e2( l_evt )
        RETURN NIL


CREATE CLASS GenericModuleConfigurationJPanel_93ed30a3ad INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_GenericModuleConfigur_3ee5b6b981 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_GenericModuleConfiguration_a363531c5a METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS GenericModuleConfigurationJPanel_93ed30a3ad_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GenericModuleConfigurationJPanel_93ed30a3ad_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericModuleConfigurationJPanel_93ed30a3ad_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericModuleConfigurationJPanel_93ed30a3ad_jstatics
   RETURN Self

METHOD jm1() CLASS GenericModuleConfigurationJPanel_93ed30a3ad
   GenericModuleConfigurationJPanel_93ed30a3ad_jcls()
   RETURN Self

METHOD jifaces() CLASS GenericModuleConfigurationJPanel_93ed30a3ad
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS GenericModuleConfigurationJPanel_93ed30a3ad
   ::JObject:jinit_JObject_0()
   ::initFields_GenericModuleConfigur_3ee5b6b981()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS GenericModuleConfigurationJPanel_93ed30a3ad
            ::f_jouter:captureComparisonJCheckBoxActionPerformed_1( l_evt )
        RETURN NIL



