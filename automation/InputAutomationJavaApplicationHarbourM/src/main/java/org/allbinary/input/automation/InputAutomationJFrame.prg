// Generated Code Do Not Modify
// package org.allbinary.input.automation
#include "hbclass.ch"

CREATE CLASS InputAutomationJFrame INHERIT JFrame
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_inputAutomationModuleConfigurations
   VAR f_inputAutomationModuleFactory
   VAR f_inputAutomationModuleInterface
   VAR f_runnableInterface
   VAR f_thread
   VAR f_helpSet
   VAR f_uri
   VAR f_aboutJMenuItem
   VAR f_automationModuleConfigurationJPanel
   VAR f_gameRobotJTabbedPane
   VAR f_helpJMenuItem
   VAR f_inputAutomationModuleJList
   VAR f_inputAutomationModuleJPanel
   VAR f_jScrollPane1
   VAR f_mainJMenuBar
   VAR f_modulesJMenuItem
   VAR f_noModuleSelectedJDialog
   VAR f_noModuleSelectedJLabel
   VAR f_optionsJMenu
   VAR f_processingJMenu
   VAR f_startJMenuItem
   VAR f_stopJMenuItem
   VAR f_stopOnFocusJCheckBoxMenuItem
   VAR f_subscriptionJMenuItem
   VAR f_toolsJMenu
   VAR f_updatesJMenuItem
   METHOD initFields_InputAutomationJFrame()
   METHOD jifaces()
   METHOD jinit_InputAutomationJFrame_0()
   METHOD helpSetAdded_1(l_helpSetEvent)
   METHOD helpSetRemoved_1(l_helpSetEvent)
   METHOD init_0()
   METHOD initComponents_0()
   METHOD subscriptionJMenuItemActionPerformed_1(l_evt)
   METHOD updatesJMenuItemActionPerformed_1(l_evt)
   METHOD aboutJMenuItemActionPerformed_1(l_evt)
   METHOD modulesJMenuItemActionPerformed_1(l_evt)
   METHOD helpJMenuItemActionPerformed_1(l_evt)
   MESSAGE stopOnFocusJCheckBoxMenuItemActi_aa1132392f METHOD jm1(l_evt)
   METHOD optionsJMenuActionPerformed_1(l_evt)
   METHOD formWindowLostFocus_1(l_evt)
   METHOD formWindowGainedFocus_1(l_evt)
   METHOD formFocusLost_1(l_evt)
   METHOD formFocusGained_1(l_evt)
   METHOD inputAutomationModuleJListValueChanged_1(l_evt)
   METHOD stopJMenuItemActionPerformed_1(l_evt)
   METHOD startJMenuItemActionPerformed_1(l_evt)
   METHOD getAutomationModuleConfigurationJPanel_0()
   METHOD setAutomationModuleConfigurationJPanel_1(l_automationModuleConfigurationJPanel)
   METHOD onAdd_1_InputAutomationRobotChangeEvent(l_inputAutomationRobotChangeEvent)
   MESSAGE onRemove_1_InputAutomationRobotChangeEvent METHOD jm2(l_inputAutomationRobotChangeEvent)
   MESSAGE onAdd_1_InputAutomationConfigura_19e9490ed9 METHOD jm3(l_inputAutomationConfigurationChangeEvent)
   MESSAGE onRemove_1_InputAutomationConfig_a4c77ead84 METHOD jm4(l_inputAutomationConfigurationChangeEvent)
   METHOD onAdd_1(a1)
   METHOD onRemove_1(a1)
ENDCLASS

CREATE CLASS InputAutomationJFrame_jstatics
   VAR f_INPUTAUTOMATION_JFRAME
   METHOD jclinit()
   METHOD getInstance_0()
   METHOD destroy_0()
   METHOD create_1(l_inputAutomationBundleActivator_9b02485bfb)
   METHOD main_1(l_args)
ENDCLASS

FUNCTION InputAutomationJFrame_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationJFrame_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationJFrame_jstatics
   RETURN Self

METHOD initFields_InputAutomationJFrame() CLASS InputAutomationJFrame
   InputAutomationJFrame_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_inputAutomationModuleConfigurations := InputAutomationModuleConfigurations():jinit_InputAutomationModuleConfigurations_0()
    ::f_uri := URI():jinit_URI_1( e"http://geocities.com/allbinary/" )
   RETURN Self

METHOD jifaces() CLASS InputAutomationJFrame
   RETURN " InputAutomationConfigurationModuleChangeListener InputAutomationRobotChangeListener HelpSetListener " + ::JFrame:jifaces()

    
METHOD jinit_InputAutomationJFrame_0() CLASS InputAutomationJFrame
   LOCAL l_url, l_imageIcon
   ::JFrame:jinit_JFrame_0()
   ::initFields_InputAutomationJFrame()
        ::initComponents_0()
        l_url := JR_GetClass( Self ):getResource_1( e"/help/Help.hs" )
        Self:f_logUtil:putF_3( ( e"URL: " + JR_Str( l_url ) ), Self, Self:f_commonStrings:f_CONSTRUCTOR )
        Self:f_helpSet := JavaHelpUtil_jcls():getInstance_0():getHelpSet_1( l_url )
        l_url := JR_GetClass( Self ):getResource_1( e"/resources/allbinaryicon8bit.jpg" )
        l_imageIcon := ImageIcon():jinit_ImageIcon_1( l_url )
        ::setIconImage_1( l_imageIcon:getImage_0() )
        ::init_0()
   RETURN Self

    
METHOD helpSetAdded_1(l_helpSetEvent) CLASS InputAutomationJFrame
        Self:f_helpSet:add_1( l_helpSetEvent:getHelpSet_0() )
    RETURN NIL

    
METHOD helpSetRemoved_1(l_helpSetEvent) CLASS InputAutomationJFrame
        Self:f_helpSet:remove_1( l_helpSetEvent:getHelpSet_0() )
    RETURN NIL

    
METHOD init_0() CLASS InputAutomationJFrame
   LOCAL l_inputAutomationConfigurationFactory, l_inputAutomationModuleConfigurationList
        l_inputAutomationConfigurationFactory := InputAutomationConfigurationFactory_jcls():getInstance_0()
        l_inputAutomationConfigurationFactory:init_1( InputAutomationClientInformationFactory_jcls():getInstance_0() )
        l_inputAutomationModuleConfigurationList := l_inputAutomationConfigurationFactory:f_inputAutomationConfiguration:getInputAutomationModuleConfigurationList_0()
        IF ( l_inputAutomationModuleConfigurationList == NIL )
        ELSE
            Self:f_inputAutomationModuleConfigurations := InputAutomationModuleConfigurations():jinit_InputAutomationModuleConfigurations_1( l_inputAutomationModuleConfigurationList )
        ENDIF
        Self:f_inputAutomationModuleFactory := InputAutomationModuleFactoryFactory():jinit_InputAutomationModuleFactoryFactory_2( ::f_inputAutomationModuleConfigurations, Self )
        (JListSwingWorker():jinit_JListSwingWorker_2( Self:f_inputAutomationModuleJList, Self:f_inputAutomationModuleFactory:getListModel_0() )):execute_0()
        Self:f_gameRobotJTabbedPane:setEnabledAt_2( 1, .F. )
        Self:f_gameRobotJTabbedPane:setSelectedIndex_1( 0 )
    RETURN NIL

    
METHOD initComponents_0() CLASS InputAutomationJFrame
   LOCAL l_noModuleSelectedJDialogLayout, l_inputAutomationModuleJPanelLayout, l_automationModuleConfigurationJPanelLayout, l_layout
        Self:f_noModuleSelectedJDialog := JDialog():jinit_JDialog_0()
        Self:f_noModuleSelectedJLabel := JLabel():jinit_JLabel_0()
        Self:f_gameRobotJTabbedPane := JTabbedPane():jinit_JTabbedPane_0()
        Self:f_inputAutomationModuleJPanel := JPanel():jinit_JPanel_0()
        Self:f_jScrollPane1 := JScrollPane():jinit_JScrollPane_0()
        Self:f_inputAutomationModuleJList := JList():jinit_JList_0()
        Self:f_automationModuleConfigurationJPanel := JPanel():jinit_JPanel_0()
        Self:f_mainJMenuBar := JMenuBar():jinit_JMenuBar_0()
        Self:f_processingJMenu := JMenu():jinit_JMenu_0()
        Self:f_startJMenuItem := JMenuItem():jinit_JMenuItem_0()
        Self:f_stopJMenuItem := JMenuItem():jinit_JMenuItem_0()
        Self:f_optionsJMenu := JMenu():jinit_JMenu_0()
        Self:f_stopOnFocusJCheckBoxMenuItem := JCheckBoxMenuItem():jinit_JCheckBoxMenuItem_0()
        Self:f_toolsJMenu := JMenu():jinit_JMenu_0()
        Self:f_helpJMenuItem := JMenuItem():jinit_JMenuItem_0()
        Self:f_updatesJMenuItem := JMenuItem():jinit_JMenuItem_0()
        Self:f_subscriptionJMenuItem := JMenuItem():jinit_JMenuItem_0()
        Self:f_modulesJMenuItem := JMenuItem():jinit_JMenuItem_0()
        Self:f_aboutJMenuItem := JMenuItem():jinit_JMenuItem_0()
        Self:f_noModuleSelectedJDialog:setMinimumSize_1( Dimension():jinit_Dimension_2( 200, 100 ) )
        Self:f_noModuleSelectedJLabel:setText_1( e"Please Select A Module" )
        l_noModuleSelectedJDialogLayout := GroupLayout():jinit_GroupLayout_1( Self:f_noModuleSelectedJDialog:getContentPane_0() )
        Self:f_noModuleSelectedJDialog:getContentPane_0():setLayout_1( l_noModuleSelectedJDialogLayout )
        l_noModuleSelectedJDialogLayout:setHorizontalGroup_1( l_noModuleSelectedJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_noModuleSelectedJDialogLayout:createSequentialGroup_0():addContainerGap_0():addComponent_1( ::f_noModuleSelectedJLabel ):addContainerGap_2( GroupLayout_jcls():f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ) ) )
        l_noModuleSelectedJDialogLayout:setVerticalGroup_1( l_noModuleSelectedJDialogLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addComponent_5( ::f_noModuleSelectedJLabel, GroupLayout_jcls():f_Alignment:f_TRAILING, GroupLayout_jcls():f_DEFAULT_SIZE, 48, Short_jcls():f_MAX_VALUE ) )
        ::setDefaultCloseOperation_1( WindowConstants_jcls():f_EXIT_ON_CLOSE )
        ::setMinimumSize_1( Dimension():jinit_Dimension_2( 325, 215 ) )
        ::setResizable_1( .F. )
        ::addWindowFocusListener_1( InputAutomationJFrame_InputAutom_7d3b8f8830():jinit_InputAutomationJFrame_Inpu_697da3ca5d( Self ) )
        ::addFocusListener_1( InputAutomationJFrame_InputAutom_7d3b8f8831():jinit_InputAutomationJFrame_Inpu_697da3ce1e( Self ) )
        Self:f_gameRobotJTabbedPane:setMinimumSize_1( Dimension():jinit_Dimension_2( 320, 200 ) )
        Self:f_inputAutomationModuleJList:setMinimumSize_1( Dimension():jinit_Dimension_2( 200, 0 ) )
        Self:f_inputAutomationModuleJList:addListSelectionListener_1( InputAutomationJFrame_InputAutom_7d3b8f8832():jinit_InputAutomationJFrame_Inpu_697da3d1df( Self ) )
        Self:f_jScrollPane1:setViewportView_1( Self:f_inputAutomationModuleJList )
        l_inputAutomationModuleJPanelLayout := GroupLayout():jinit_GroupLayout_1( Self:f_inputAutomationModuleJPanel )
        Self:f_inputAutomationModuleJPanel:setLayout_1( l_inputAutomationModuleJPanelLayout )
        l_inputAutomationModuleJPanelLayout:setHorizontalGroup_1( l_inputAutomationModuleJPanelLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_inputAutomationModuleJPanelLayout:createSequentialGroup_0():addComponent_4( ::f_jScrollPane1, GroupLayout_jcls():f_PREFERRED_SIZE, 199, GroupLayout_jcls():f_PREFERRED_SIZE ):addContainerGap_2( 367, Short_jcls():f_MAX_VALUE ) ) )
        l_inputAutomationModuleJPanelLayout:setVerticalGroup_1( l_inputAutomationModuleJPanelLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_inputAutomationModuleJPanelLayout:createSequentialGroup_0():addComponent_4( ::f_jScrollPane1, GroupLayout_jcls():f_PREFERRED_SIZE, 330, GroupLayout_jcls():f_PREFERRED_SIZE ):addContainerGap_2( GroupLayout_jcls():f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ) ) )
        Self:f_gameRobotJTabbedPane:addTab_2( e"Modules", ::f_inputAutomationModuleJPanel )
        l_automationModuleConfigurationJPanelLayout := GroupLayout():jinit_GroupLayout_1( Self:f_automationModuleConfigurationJPanel )
        Self:f_automationModuleConfigurationJPanel:setLayout_1( l_automationModuleConfigurationJPanelLayout )
        l_automationModuleConfigurationJPanelLayout:setHorizontalGroup_1( l_automationModuleConfigurationJPanelLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGap_3( 0, 566, Short_jcls():f_MAX_VALUE ) )
        l_automationModuleConfigurationJPanelLayout:setVerticalGroup_1( l_automationModuleConfigurationJPanelLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGap_3( 0, 334, Short_jcls():f_MAX_VALUE ) )
        Self:f_gameRobotJTabbedPane:addTab_2( e"Configuration", ::f_automationModuleConfigurationJPanel )
        Self:f_processingJMenu:setText_1( e"Processing" )
        Self:f_processingJMenu:setToolTipText_1( e"Set module processing state" )
        Self:f_startJMenuItem:setText_1( Self:f_commonStrings:f_START )
        Self:f_startJMenuItem:addActionListener_1( InputAutomationJFrame_InputAutom_7d3b8f8833():jinit_InputAutomationJFrame_Inpu_697da3d5a0( Self ) )
        Self:f_processingJMenu:add_1( Self:f_startJMenuItem )
        Self:f_stopJMenuItem:setText_1( e"Stop" )
        Self:f_stopJMenuItem:addActionListener_1( InputAutomationJFrame_InputAutom_7d3b8f8834():jinit_InputAutomationJFrame_Inpu_697da3d961( Self ) )
        Self:f_processingJMenu:add_1( Self:f_stopJMenuItem )
        Self:f_mainJMenuBar:add_1( Self:f_processingJMenu )
        Self:f_optionsJMenu:setText_1( e"Options" )
        Self:f_optionsJMenu:addActionListener_1( InputAutomationJFrame_InputAutom_7d3b8f8835():jinit_InputAutomationJFrame_Inpu_697da3dd22( Self ) )
        Self:f_stopOnFocusJCheckBoxMenuItem:setSelected_1( .T. )
        Self:f_stopOnFocusJCheckBoxMenuItem:setEnabled_1( .F. )
        Self:f_stopOnFocusJCheckBoxMenuItem:setLabel_1( e"Stop Module On Focus" )
        Self:f_stopOnFocusJCheckBoxMenuItem:addActionListener_1( InputAutomationJFrame_InputAutom_7d3b8f8836():jinit_InputAutomationJFrame_Inpu_697da3e0e3( Self ) )
        Self:f_optionsJMenu:add_1( Self:f_stopOnFocusJCheckBoxMenuItem )
        Self:f_mainJMenuBar:add_1( Self:f_optionsJMenu )
        Self:f_toolsJMenu:setText_1( e"Help" )
        Self:f_helpJMenuItem:setText_1( e"Help" )
        Self:f_helpJMenuItem:addActionListener_1( InputAutomationJFrame_InputAutom_7d3b8f8837():jinit_InputAutomationJFrame_Inpu_697da3e4a4( Self ) )
        Self:f_toolsJMenu:add_1( Self:f_helpJMenuItem )
        Self:f_updatesJMenuItem:setText_1( e"Updates" )
        Self:f_updatesJMenuItem:addActionListener_1( InputAutomationJFrame_InputAutom_7d3b8f8838():jinit_InputAutomationJFrame_Inpu_697da3e865( Self ) )
        Self:f_toolsJMenu:add_1( Self:f_updatesJMenuItem )
        Self:f_subscriptionJMenuItem:setText_1( e"Subscription" )
        Self:f_subscriptionJMenuItem:addActionListener_1( InputAutomationJFrame_InputAutom_2a36617e00():jinit_InputAutomationJFrame_Inpu_c636d4d697( Self ) )
        Self:f_toolsJMenu:add_1( Self:f_subscriptionJMenuItem )
        Self:f_modulesJMenuItem:setText_1( e"Module Manager" )
        Self:f_modulesJMenuItem:addActionListener_1( InputAutomationJFrame_InputAutom_2a36617e01():jinit_InputAutomationJFrame_Inpu_c636d4da58( Self ) )
        Self:f_toolsJMenu:add_1( Self:f_modulesJMenuItem )
        Self:f_aboutJMenuItem:setText_1( e"About" )
        Self:f_aboutJMenuItem:addActionListener_1( InputAutomationJFrame_InputAutom_2a36617e02():jinit_InputAutomationJFrame_Inpu_c636d4de19( Self ) )
        Self:f_toolsJMenu:add_1( Self:f_aboutJMenuItem )
        Self:f_mainJMenuBar:add_1( Self:f_toolsJMenu )
        ::setJMenuBar_1( Self:f_mainJMenuBar )
        l_layout := GroupLayout():jinit_GroupLayout_1( ::getContentPane_0() )
        ::getContentPane_0():setLayout_1( l_layout )
        l_layout:setHorizontalGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addComponent_5( ::f_gameRobotJTabbedPane, GroupLayout_jcls():f_Alignment:f_TRAILING, GroupLayout_jcls():f_DEFAULT_SIZE, 571, Short_jcls():f_MAX_VALUE ) )
        l_layout:setVerticalGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addComponent_5( ::f_gameRobotJTabbedPane, GroupLayout_jcls():f_Alignment:f_TRAILING, GroupLayout_jcls():f_DEFAULT_SIZE, 359, Short_jcls():f_MAX_VALUE ) )
        ::pack_0()
    RETURN NIL

    
METHOD subscriptionJMenuItemActionPerformed_1(l_evt) CLASS InputAutomationJFrame
   LOCAL jvcN90434, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Desktop_jcls():getDesktop_0():browse_1( Self:f_uri )
        RECOVER USING jvcN90434
            IF ValType( jvcN90434 ) != "C"
                jvcN90434 := JR_Caught( jvcN90434 )
                IF JR_InstanceOf( jvcN90434, "Exception" )
                l_e := jvcN90434
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"subscriptionJMenuItemActionPerformed", l_e )
                ELSE
                    Break( jvcN90434 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD updatesJMenuItemActionPerformed_1(l_evt) CLASS InputAutomationJFrame
   LOCAL jvcN90646, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Desktop_jcls():getDesktop_0():browse_1( Self:f_uri )
        RECOVER USING jvcN90646
            IF ValType( jvcN90646 ) != "C"
                jvcN90646 := JR_Caught( jvcN90646 )
                IF JR_InstanceOf( jvcN90646, "Exception" )
                l_e := jvcN90646
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"updatesJMenuItemActionPerformed", l_e )
                ELSE
                    Break( jvcN90646 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD aboutJMenuItemActionPerformed_1(l_evt) CLASS InputAutomationJFrame
   LOCAL l_textJDialog
        l_textJDialog := BasicTextJDialog():jinit_BasicTextJDialog_1( e"Copyright (c) 2002-2007 AllBinary" )
        l_textJDialog:setVisible_1( .T. )
        l_textJDialog:setLocationRelativeTo_1( Self )
    RETURN NIL

    
METHOD modulesJMenuItemActionPerformed_1(l_evt) CLASS InputAutomationJFrame
   LOCAL jvcN91025, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            DesktopBundle():jinit_DesktopBundle_0():start_0()
        RECOVER USING jvcN91025
            IF ValType( jvcN91025 ) != "C"
                jvcN91025 := JR_Caught( jvcN91025 )
                IF JR_InstanceOf( jvcN91025, "Exception" )
                l_e := jvcN91025
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"modulesJMenuItemActionPerformed", l_e )
                ELSE
                    Break( jvcN91025 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD helpJMenuItemActionPerformed_1(l_evt) CLASS InputAutomationJFrame
        JavaHelpUtil_jcls():getInstance_0():show_1( Self:f_helpSet )
    RETURN NIL

    
METHOD jm1(l_evt) CLASS InputAutomationJFrame
    RETURN NIL

    
METHOD optionsJMenuActionPerformed_1(l_evt) CLASS InputAutomationJFrame
    RETURN NIL

    
METHOD formWindowLostFocus_1(l_evt) CLASS InputAutomationJFrame
        Self:f_logUtil:putF_3( e"Nothing", Self, e"focusLost" )
    RETURN NIL

    
METHOD formWindowGainedFocus_1(l_evt) CLASS InputAutomationJFrame
        IF Self:f_stopOnFocusJCheckBoxMenuItem:isSelected_0()
            Self:f_logUtil:putF_3( e"Stopping", Self, e"focusGained" )
            IF ( Self:f_runnableInterface != NIL )
                Self:f_runnableInterface:setRunning_1( .F. )
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD formFocusLost_1(l_evt) CLASS InputAutomationJFrame
    RETURN NIL

    
METHOD formFocusGained_1(l_evt) CLASS InputAutomationJFrame
    RETURN NIL

    
METHOD inputAutomationModuleJListValueChanged_1(l_evt) CLASS InputAutomationJFrame
   LOCAL l_gameAutomationRobotModuleNameString, l_layout, jvcN91869, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_gameAutomationRobotModuleNameString := Self:f_inputAutomationModuleJList:getSelectedValue_0()
            IF ( l_gameAutomationRobotModuleNameString != NIL )
                Self:f_inputAutomationModuleInterface := Self:f_inputAutomationModuleFactory:getInstance_1( l_gameAutomationRobotModuleNameString )
                ::getAutomationModuleConfigurationJPanel_0():removeAll_0()
                l_layout := ::getAutomationModuleConfigurationJPanel_0():getLayout_0()
                l_layout:setHorizontalGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGap_3( 0, 395, Short_jcls():f_MAX_VALUE ):addComponent_4( Self:f_inputAutomationModuleInterface:getConfigurationJPanel_0(), GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ) )
                l_layout:setVerticalGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGap_3( 0, 256, Short_jcls():f_MAX_VALUE ):addComponent_4( Self:f_inputAutomationModuleInterface:getConfigurationJPanel_0(), GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ) )
                Self:f_gameRobotJTabbedPane:setEnabledAt_2( 1, .T. )
                Self:f_logUtil:putF_3( ( ( e"Setting Module: " + l_gameAutomationRobotModuleNameString ) + e" and Configuration JPanel" ), Self, e"gameAutomationRobotModuleJListValueChanged" )
            ELSE
                Self:f_logUtil:putF_3( e"Module name was null", Self, e"gameAutomationRobotModuleJListValueChanged" )
                Self:f_gameRobotJTabbedPane:setEnabledAt_2( 1, .F. )
            ENDIF
        RECOVER USING jvcN91869
            IF ValType( jvcN91869 ) != "C"
                jvcN91869 := JR_Caught( jvcN91869 )
                IF JR_InstanceOf( jvcN91869, "Exception" )
                l_e := jvcN91869
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"gameAutomationRobotModuleJListValueChanged", l_e )
                ELSE
                    Break( jvcN91869 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD stopJMenuItemActionPerformed_1(l_evt) CLASS InputAutomationJFrame
        IF ( Self:f_runnableInterface != NIL )
            Self:f_runnableInterface:setRunning_1( .F. )
        ELSE
            Self:f_noModuleSelectedJDialog:setVisible_1( .T. )
            Self:f_noModuleSelectedJDialog:setLocationRelativeTo_1( Self )
        ENDIF
    RETURN NIL

    
METHOD startJMenuItemActionPerformed_1(l_evt) CLASS InputAutomationJFrame
   LOCAL jvcN92978, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( e"Starting", Self, e"startJMenuItemActionPerformed" )
            IF ( Self:f_inputAutomationModuleInterface != NIL )
                Self:f_runnableInterface := Self:f_inputAutomationModuleInterface:getInstance_0()
                IF ( Self:f_runnableInterface != NIL )
                    Self:f_thread := JThread():jinit_JThread_1( Self:f_runnableInterface )
                    Self:f_thread:setPriority_1( JR_I32( JThread_jcls():f_MIN_PRIORITY + 1 ) )
                    Self:f_thread:start_0()
                ELSE
                    Self:f_logUtil:putF_3( e"Runnnable was null", Self, e"startJMenuItemActionPerformed" )
                    Self:f_noModuleSelectedJDialog:setVisible_1( .T. )
                    Self:f_noModuleSelectedJDialog:setLocationRelativeTo_1( Self )
                ENDIF
            ELSE
                Self:f_logUtil:putF_3( e"InputAutomationModuleInterface was null", Self, e"startJMenuItemActionPerformed" )
                Self:f_noModuleSelectedJDialog:setVisible_1( .T. )
                Self:f_noModuleSelectedJDialog:setLocationRelativeTo_1( Self )
            ENDIF
        RECOVER USING jvcN92978
            IF ValType( jvcN92978 ) != "C"
                jvcN92978 := JR_Caught( jvcN92978 )
                IF JR_InstanceOf( jvcN92978, "Exception" )
                l_e := jvcN92978
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"startJMenuItemActionPerformed", l_e )
                ELSE
                    Break( jvcN92978 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD getInstance_0() CLASS InputAutomationJFrame_jstatics
        RETURN InputAutomationJFrame_jcls():f_INPUTAUTOMATION_JFRAME

    
METHOD destroy_0() CLASS InputAutomationJFrame_jstatics
        InputAutomationJFrame_jcls():f_INPUTAUTOMATION_JFRAME:setVisible_1( .F. )
    RETURN NIL

    
METHOD create_1(l_inputAutomationBundleActivator_9b02485bfb) CLASS InputAutomationJFrame_jstatics
   LOCAL l_appUrlGlobals
        LogConfigTypeFactory_jcls():getInstance_0()
        l_appUrlGlobals := AppUrlGlobals():jinit_AppUrlGlobals_0()
        l_appUrlGlobals:setWebappPath_1( e"G:/mnt/bc/mydev/work_automation/automation/run/" )
        URLGLOBALS_jcls():init_1( l_appUrlGlobals )
        WebappClassLoaderInfo_jcls():setLoader_1( JR_GetClass( l_appUrlGlobals ):getClassLoader_0() )
        EventQueue_jcls():invokeLater_1( InputAutomationJFrame_InputAutom_8fbeb05b66():jinit_InputAutomationJFrame_Inpu_1d78785313( l_inputAutomationBundleActivator_9b02485bfb ) )
    RETURN NIL

    
METHOD main_1(l_args) CLASS InputAutomationJFrame_jstatics
        InputAutomationJFrame_jcls():create_1( NIL )
    RETURN NIL

    
METHOD getAutomationModuleConfigurationJPanel_0() CLASS InputAutomationJFrame
        RETURN Self:f_automationModuleConfigurationJPanel

    
METHOD setAutomationModuleConfigurationJPanel_1(l_automationModuleConfigurationJPanel) CLASS InputAutomationJFrame
        Self:f_automationModuleConfigurationJPanel := l_automationModuleConfigurationJPanel
    RETURN NIL

    
METHOD onAdd_1_InputAutomationRobotChangeEvent(l_inputAutomationRobotChangeEvent) CLASS InputAutomationJFrame
   LOCAL jvcN94263, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"onAdd" )
            InputRobotFactory_jcls():getInstance_0():add_1( l_inputAutomationRobotChangeEvent:getInputAutomationRobotInterfaceWrapper_0():getInputRobotInterface_0() )
        RECOVER USING jvcN94263
            IF ValType( jvcN94263 ) != "C"
                jvcN94263 := JR_Caught( jvcN94263 )
                IF JR_InstanceOf( jvcN94263, "Exception" )
                l_e := jvcN94263
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"onAdd", l_e )
                ELSE
                    Break( jvcN94263 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD jm2(l_inputAutomationRobotChangeEvent) CLASS InputAutomationJFrame
   LOCAL jvcN94525, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"onRemove" )
            InputRobotFactory_jcls():getInstance_0():add_1( l_inputAutomationRobotChangeEvent:getInputAutomationRobotInterfaceWrapper_0():getInputRobotInterface_0() )
        RECOVER USING jvcN94525
            IF ValType( jvcN94525 ) != "C"
                jvcN94525 := JR_Caught( jvcN94525 )
                IF JR_InstanceOf( jvcN94525, "Exception" )
                l_e := jvcN94525
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"onRemove", l_e )
                ELSE
                    Break( jvcN94525 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD jm3(l_inputAutomationConfigurationChangeEvent) CLASS InputAutomationJFrame
   LOCAL jvcN94787, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"onAdd" )
            Self:f_inputAutomationModuleConfigurations:add_1( l_inputAutomationConfigurationChangeEvent:getInputAutomationModuleConfiguration_0() )
            ::init_0()
        RECOVER USING jvcN94787
            IF ValType( jvcN94787 ) != "C"
                jvcN94787 := JR_Caught( jvcN94787 )
                IF JR_InstanceOf( jvcN94787, "Exception" )
                l_e := jvcN94787
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"onAdd", l_e )
                ELSE
                    Break( jvcN94787 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD jm4(l_inputAutomationConfigurationChangeEvent) CLASS InputAutomationJFrame
   LOCAL l_inputAutomationConfiguration, l_inputAutomationModuleConfigurationList, l_logUtil, l_commonStrings, l_inputAutomationModuleConfigurations, jvcN95055, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"onRemove" )
            l_inputAutomationConfiguration := InputAutomationConfigurationFactory_jcls():getInstance_0():f_inputAutomationConfiguration
            l_inputAutomationModuleConfigurationList := l_inputAutomationConfiguration:getInputAutomationModuleConfigurationList_0()
            IF ( l_inputAutomationModuleConfigurationList == NIL )
                l_logUtil := LogUtil_jcls():getInstance_0()
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                l_logUtil:putF_3( ( e"inputAutomationModuleConfigurationList: " + JR_Str( l_inputAutomationModuleConfigurationList ) ), Self, l_commonStrings:f_INIT )
                Break( JR_Throwable( Exception():jinit_Exception_0() ) )
            ENDIF
            l_inputAutomationModuleConfigurations := InputAutomationModuleConfigurations():jinit_InputAutomationModuleConfigurations_1( l_inputAutomationConfiguration:getInputAutomationModuleConfigurationList_0() )
            l_inputAutomationModuleConfigurations:remove_1( l_inputAutomationConfigurationChangeEvent:getInputAutomationModuleConfiguration_0() )
            ::init_0()
        RECOVER USING jvcN95055
            IF ValType( jvcN95055 ) != "C"
                jvcN95055 := JR_Caught( jvcN95055 )
                IF JR_InstanceOf( jvcN95055, "Exception" )
                l_e := jvcN95055
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"onRemove", l_e )
                ELSE
                    Break( jvcN95055 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL


METHOD onAdd_1(a1) CLASS InputAutomationJFrame
    IF JR_IsA(a1, "InputAutomationRobotChangeEvent")
        RETURN ::onAdd_1_InputAutomationRobotChangeEvent(a1)
    ENDIF
    IF JR_IsA(a1, "InputAutomationConfigurationModu_350ac5a164")
        RETURN ::onAdd_1_InputAutomationConfigura_19e9490ed9(a1)
    ENDIF
    RETURN ::onAdd_1_InputAutomationRobotChangeEvent(a1)

METHOD onRemove_1(a1) CLASS InputAutomationJFrame
    IF JR_IsA(a1, "InputAutomationRobotChangeEvent")
        RETURN ::onRemove_1_InputAutomationRobotChangeEvent(a1)
    ENDIF
    IF JR_IsA(a1, "InputAutomationConfigurationModu_350ac5a164")
        RETURN ::onRemove_1_InputAutomationConfig_a4c77ead84(a1)
    ENDIF
    RETURN ::onRemove_1_InputAutomationRobotChangeEvent(a1)

CREATE CLASS InputAutomationJFrame_InputAutom_7d3b8f8830 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_InputAutomationJFrame_6bf9abb504 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_InputAutomationJFrame_Inpu_697da3ca5d METHOD jm2(l_jouter)
   METHOD windowGainedFocus_1(l_evt)
   METHOD windowLostFocus_1(l_evt)
ENDCLASS

CREATE CLASS InputAutomationJFrame_InputAutom_7d3b8f8830_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InputAutomationJFrame_InputAutom_7d3b8f8830_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationJFrame_InputAutom_7d3b8f8830_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationJFrame_InputAutom_7d3b8f8830_jstatics
   RETURN Self

METHOD jm1() CLASS InputAutomationJFrame_InputAutom_7d3b8f8830
   InputAutomationJFrame_InputAutom_7d3b8f8830_jcls()
   RETURN Self

METHOD jifaces() CLASS InputAutomationJFrame_InputAutom_7d3b8f8830
   RETURN " WindowFocusListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS InputAutomationJFrame_InputAutom_7d3b8f8830
   ::JObject:jinit_JObject_0()
   ::initFields_InputAutomationJFrame_6bf9abb504()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD windowGainedFocus_1(l_evt) CLASS InputAutomationJFrame_InputAutom_7d3b8f8830
            ::f_jouter:formWindowGainedFocus_1( l_evt )
        RETURN NIL

        
METHOD windowLostFocus_1(l_evt) CLASS InputAutomationJFrame_InputAutom_7d3b8f8830
            ::f_jouter:formWindowLostFocus_1( l_evt )
        RETURN NIL


CREATE CLASS InputAutomationJFrame_InputAutom_7d3b8f8831 INHERIT FocusAdapter
   VAR f_jouter
   MESSAGE initFields_InputAutomationJFrame_6bf9abb505 METHOD jm1()
   MESSAGE jinit_InputAutomationJFrame_Inpu_697da3ce1e METHOD jm2(l_jouter)
   METHOD focusGained_1(l_evt)
   METHOD focusLost_1(l_evt)
ENDCLASS

CREATE CLASS InputAutomationJFrame_InputAutom_7d3b8f8831_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InputAutomationJFrame_InputAutom_7d3b8f8831_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationJFrame_InputAutom_7d3b8f8831_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationJFrame_InputAutom_7d3b8f8831_jstatics
   RETURN Self

METHOD jm1() CLASS InputAutomationJFrame_InputAutom_7d3b8f8831
   InputAutomationJFrame_InputAutom_7d3b8f8831_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS InputAutomationJFrame_InputAutom_7d3b8f8831
            ::FocusAdapter:jinit_FocusAdapter_0(  )
            ::initFields_InputAutomationJFrame_6bf9abb505()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD focusGained_1(l_evt) CLASS InputAutomationJFrame_InputAutom_7d3b8f8831
            ::f_jouter:formFocusGained_1( l_evt )
        RETURN NIL

        
METHOD focusLost_1(l_evt) CLASS InputAutomationJFrame_InputAutom_7d3b8f8831
            ::f_jouter:formFocusLost_1( l_evt )
        RETURN NIL


CREATE CLASS InputAutomationJFrame_InputAutom_7d3b8f8832 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_InputAutomationJFrame_6bf9abb506 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_InputAutomationJFrame_Inpu_697da3d1df METHOD jm2(l_jouter)
   METHOD valueChanged_1(l_evt)
ENDCLASS

CREATE CLASS InputAutomationJFrame_InputAutom_7d3b8f8832_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InputAutomationJFrame_InputAutom_7d3b8f8832_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationJFrame_InputAutom_7d3b8f8832_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationJFrame_InputAutom_7d3b8f8832_jstatics
   RETURN Self

METHOD jm1() CLASS InputAutomationJFrame_InputAutom_7d3b8f8832
   InputAutomationJFrame_InputAutom_7d3b8f8832_jcls()
   RETURN Self

METHOD jifaces() CLASS InputAutomationJFrame_InputAutom_7d3b8f8832
   RETURN " ListSelectionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS InputAutomationJFrame_InputAutom_7d3b8f8832
   ::JObject:jinit_JObject_0()
   ::initFields_InputAutomationJFrame_6bf9abb506()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD valueChanged_1(l_evt) CLASS InputAutomationJFrame_InputAutom_7d3b8f8832
            ::f_jouter:inputAutomationModuleJListValueChanged_1( l_evt )
        RETURN NIL


CREATE CLASS InputAutomationJFrame_InputAutom_7d3b8f8833 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_InputAutomationJFrame_6bf9abb507 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_InputAutomationJFrame_Inpu_697da3d5a0 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS InputAutomationJFrame_InputAutom_7d3b8f8833_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InputAutomationJFrame_InputAutom_7d3b8f8833_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationJFrame_InputAutom_7d3b8f8833_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationJFrame_InputAutom_7d3b8f8833_jstatics
   RETURN Self

METHOD jm1() CLASS InputAutomationJFrame_InputAutom_7d3b8f8833
   InputAutomationJFrame_InputAutom_7d3b8f8833_jcls()
   RETURN Self

METHOD jifaces() CLASS InputAutomationJFrame_InputAutom_7d3b8f8833
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS InputAutomationJFrame_InputAutom_7d3b8f8833
   ::JObject:jinit_JObject_0()
   ::initFields_InputAutomationJFrame_6bf9abb507()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS InputAutomationJFrame_InputAutom_7d3b8f8833
            ::f_jouter:startJMenuItemActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS InputAutomationJFrame_InputAutom_7d3b8f8834 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_InputAutomationJFrame_6bf9abb508 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_InputAutomationJFrame_Inpu_697da3d961 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS InputAutomationJFrame_InputAutom_7d3b8f8834_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InputAutomationJFrame_InputAutom_7d3b8f8834_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationJFrame_InputAutom_7d3b8f8834_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationJFrame_InputAutom_7d3b8f8834_jstatics
   RETURN Self

METHOD jm1() CLASS InputAutomationJFrame_InputAutom_7d3b8f8834
   InputAutomationJFrame_InputAutom_7d3b8f8834_jcls()
   RETURN Self

METHOD jifaces() CLASS InputAutomationJFrame_InputAutom_7d3b8f8834
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS InputAutomationJFrame_InputAutom_7d3b8f8834
   ::JObject:jinit_JObject_0()
   ::initFields_InputAutomationJFrame_6bf9abb508()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS InputAutomationJFrame_InputAutom_7d3b8f8834
            ::f_jouter:stopJMenuItemActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS InputAutomationJFrame_InputAutom_7d3b8f8835 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_InputAutomationJFrame_6bf9abb509 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_InputAutomationJFrame_Inpu_697da3dd22 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS InputAutomationJFrame_InputAutom_7d3b8f8835_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InputAutomationJFrame_InputAutom_7d3b8f8835_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationJFrame_InputAutom_7d3b8f8835_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationJFrame_InputAutom_7d3b8f8835_jstatics
   RETURN Self

METHOD jm1() CLASS InputAutomationJFrame_InputAutom_7d3b8f8835
   InputAutomationJFrame_InputAutom_7d3b8f8835_jcls()
   RETURN Self

METHOD jifaces() CLASS InputAutomationJFrame_InputAutom_7d3b8f8835
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS InputAutomationJFrame_InputAutom_7d3b8f8835
   ::JObject:jinit_JObject_0()
   ::initFields_InputAutomationJFrame_6bf9abb509()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS InputAutomationJFrame_InputAutom_7d3b8f8835
            ::f_jouter:optionsJMenuActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS InputAutomationJFrame_InputAutom_7d3b8f8836 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_InputAutomationJFrame_6bf9abb50a METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_InputAutomationJFrame_Inpu_697da3e0e3 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS InputAutomationJFrame_InputAutom_7d3b8f8836_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InputAutomationJFrame_InputAutom_7d3b8f8836_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationJFrame_InputAutom_7d3b8f8836_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationJFrame_InputAutom_7d3b8f8836_jstatics
   RETURN Self

METHOD jm1() CLASS InputAutomationJFrame_InputAutom_7d3b8f8836
   InputAutomationJFrame_InputAutom_7d3b8f8836_jcls()
   RETURN Self

METHOD jifaces() CLASS InputAutomationJFrame_InputAutom_7d3b8f8836
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS InputAutomationJFrame_InputAutom_7d3b8f8836
   ::JObject:jinit_JObject_0()
   ::initFields_InputAutomationJFrame_6bf9abb50a()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS InputAutomationJFrame_InputAutom_7d3b8f8836
            ::f_jouter:stopOnFocusJCheckBoxMenuItemActi_aa1132392f( l_evt )
        RETURN NIL


CREATE CLASS InputAutomationJFrame_InputAutom_7d3b8f8837 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_InputAutomationJFrame_6bf9abb50b METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_InputAutomationJFrame_Inpu_697da3e4a4 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS InputAutomationJFrame_InputAutom_7d3b8f8837_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InputAutomationJFrame_InputAutom_7d3b8f8837_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationJFrame_InputAutom_7d3b8f8837_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationJFrame_InputAutom_7d3b8f8837_jstatics
   RETURN Self

METHOD jm1() CLASS InputAutomationJFrame_InputAutom_7d3b8f8837
   InputAutomationJFrame_InputAutom_7d3b8f8837_jcls()
   RETURN Self

METHOD jifaces() CLASS InputAutomationJFrame_InputAutom_7d3b8f8837
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS InputAutomationJFrame_InputAutom_7d3b8f8837
   ::JObject:jinit_JObject_0()
   ::initFields_InputAutomationJFrame_6bf9abb50b()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS InputAutomationJFrame_InputAutom_7d3b8f8837
            ::f_jouter:helpJMenuItemActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS InputAutomationJFrame_InputAutom_7d3b8f8838 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_InputAutomationJFrame_6bf9abb50c METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_InputAutomationJFrame_Inpu_697da3e865 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS InputAutomationJFrame_InputAutom_7d3b8f8838_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InputAutomationJFrame_InputAutom_7d3b8f8838_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationJFrame_InputAutom_7d3b8f8838_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationJFrame_InputAutom_7d3b8f8838_jstatics
   RETURN Self

METHOD jm1() CLASS InputAutomationJFrame_InputAutom_7d3b8f8838
   InputAutomationJFrame_InputAutom_7d3b8f8838_jcls()
   RETURN Self

METHOD jifaces() CLASS InputAutomationJFrame_InputAutom_7d3b8f8838
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS InputAutomationJFrame_InputAutom_7d3b8f8838
   ::JObject:jinit_JObject_0()
   ::initFields_InputAutomationJFrame_6bf9abb50c()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS InputAutomationJFrame_InputAutom_7d3b8f8838
            ::f_jouter:updatesJMenuItemActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS InputAutomationJFrame_InputAutom_2a36617e00 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_InputAutomationJFrame_133bcaebac METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_InputAutomationJFrame_Inpu_c636d4d697 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS InputAutomationJFrame_InputAutom_2a36617e00_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InputAutomationJFrame_InputAutom_2a36617e00_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationJFrame_InputAutom_2a36617e00_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationJFrame_InputAutom_2a36617e00_jstatics
   RETURN Self

METHOD jm1() CLASS InputAutomationJFrame_InputAutom_2a36617e00
   InputAutomationJFrame_InputAutom_2a36617e00_jcls()
   RETURN Self

METHOD jifaces() CLASS InputAutomationJFrame_InputAutom_2a36617e00
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS InputAutomationJFrame_InputAutom_2a36617e00
   ::JObject:jinit_JObject_0()
   ::initFields_InputAutomationJFrame_133bcaebac()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS InputAutomationJFrame_InputAutom_2a36617e00
            ::f_jouter:subscriptionJMenuItemActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS InputAutomationJFrame_InputAutom_2a36617e01 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_InputAutomationJFrame_133bcaebad METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_InputAutomationJFrame_Inpu_c636d4da58 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS InputAutomationJFrame_InputAutom_2a36617e01_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InputAutomationJFrame_InputAutom_2a36617e01_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationJFrame_InputAutom_2a36617e01_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationJFrame_InputAutom_2a36617e01_jstatics
   RETURN Self

METHOD jm1() CLASS InputAutomationJFrame_InputAutom_2a36617e01
   InputAutomationJFrame_InputAutom_2a36617e01_jcls()
   RETURN Self

METHOD jifaces() CLASS InputAutomationJFrame_InputAutom_2a36617e01
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS InputAutomationJFrame_InputAutom_2a36617e01
   ::JObject:jinit_JObject_0()
   ::initFields_InputAutomationJFrame_133bcaebad()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS InputAutomationJFrame_InputAutom_2a36617e01
            ::f_jouter:modulesJMenuItemActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS InputAutomationJFrame_InputAutom_2a36617e02 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_InputAutomationJFrame_133bcaebae METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_InputAutomationJFrame_Inpu_c636d4de19 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS InputAutomationJFrame_InputAutom_2a36617e02_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InputAutomationJFrame_InputAutom_2a36617e02_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationJFrame_InputAutom_2a36617e02_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationJFrame_InputAutom_2a36617e02_jstatics
   RETURN Self

METHOD jm1() CLASS InputAutomationJFrame_InputAutom_2a36617e02
   InputAutomationJFrame_InputAutom_2a36617e02_jcls()
   RETURN Self

METHOD jifaces() CLASS InputAutomationJFrame_InputAutom_2a36617e02
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS InputAutomationJFrame_InputAutom_2a36617e02
   ::JObject:jinit_JObject_0()
   ::initFields_InputAutomationJFrame_133bcaebae()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS InputAutomationJFrame_InputAutom_2a36617e02
            ::f_jouter:aboutJMenuItemActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS InputAutomationJFrame_InputAutom_8fbeb05b66 INHERIT ARunnable
   VAR f_inputAutomationBundleActivator_a3050ebff5
   MESSAGE initFields_InputAutomationJFrame_8748609c3a METHOD jm1()
   MESSAGE jinit_InputAutomationJFrame_Inpu_1d78785313 METHOD jm2(l_inputAutomationBundleActivator_9b02485bfb)
   METHOD run_0()
ENDCLASS

CREATE CLASS InputAutomationJFrame_InputAutom_8fbeb05b66_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InputAutomationJFrame_InputAutom_8fbeb05b66_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationJFrame_InputAutom_8fbeb05b66_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationJFrame_InputAutom_8fbeb05b66_jstatics
   RETURN Self

METHOD jm1() CLASS InputAutomationJFrame_InputAutom_8fbeb05b66
   InputAutomationJFrame_InputAutom_8fbeb05b66_jcls()
   RETURN Self

        
METHOD jm2(l_inputAutomationBundleActivator_9b02485bfb) CLASS InputAutomationJFrame_InputAutom_8fbeb05b66
            ::ARunnable:jinit_ARunnable_0(  )
            ::initFields_InputAutomationJFrame_8748609c3a()
            Self:f_inputAutomationBundleActivator_a3050ebff5 := l_inputAutomationBundleActivator_9b02485bfb
   RETURN Self

        
METHOD run_0() CLASS InputAutomationJFrame_InputAutom_8fbeb05b66
   LOCAL l_logUtil, l_commonStrings, jvcN98828, l_e
            l_logUtil := LogUtil_jcls():getInstance_0()
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_logUtil:putF_3( e"Running", Self, l_commonStrings:f_RUN )
                InputAutomationJFrame_jcls():f_INPUTAUTOMATION_JFRAME := InputAutomationJFrame():jinit_InputAutomationJFrame_0()
                InputRobotFactory_jcls():getInstance_0():addListener_1( InputAutomationJFrame_jcls():getInstance_0() )
                IF ( ::f_inputAutomationBundleActivator_a3050ebff5 != NIL )
                    ::f_inputAutomationBundleActivator_a3050ebff5:registerAsService_0()
                    ::f_inputAutomationBundleActivator_a3050ebff5:useServices_0()
                ENDIF
                InputAutomationJFrame_jcls():f_INPUTAUTOMATION_JFRAME:setVisible_1( .T. )
            RECOVER USING jvcN98828
                IF ValType( jvcN98828 ) != "C"
                    jvcN98828 := JR_Caught( jvcN98828 )
                    IF JR_InstanceOf( jvcN98828, "Exception" )
                    l_e := jvcN98828
                l_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_RUN, l_e )
                    ELSE
                        Break( jvcN98828 )
                    ENDIF
                ENDIF
            END SEQUENCE
        RETURN NIL



