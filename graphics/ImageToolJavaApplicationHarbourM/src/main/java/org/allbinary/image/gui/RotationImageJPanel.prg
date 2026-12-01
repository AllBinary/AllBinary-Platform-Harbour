// Generated Code Do Not Modify
// package org.allbinary.image.gui
#include "hbclass.ch"

CREATE CLASS RotationImageJPanel INHERIT JPanel
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_imageStrings
   VAR f_imageProcessorInput
   VAR f_result
   VAR f_generateJButton
   VAR f_jLabel1
   VAR f_jLabel2
   VAR f_jLabel3
   VAR f_jPanel1
   VAR f_jPanel2
   VAR f_jPanel3
   VAR f_totalAngleJComboBox
   VAR f_writeOverOriginalJCheckBox
   METHOD initFields_RotationImageJPanel()
   METHOD jifaces()
   METHOD jinit_RotationImageJPanel_1(l_imageProcessorInput)
   METHOD process_0()
   METHOD initComponents_0()
   METHOD generateJButtonActionPerformed_1(l_evt)
   METHOD totalAngleJComboBoxActionPerformed_1(l_evt)
   METHOD getImageProcessorInput_0()
   METHOD setImageProcessorInput_1(l_imageProcessorInput)
   METHOD visit_3(l_generatedBufferedImage, l_name, l_index)
ENDCLASS

CREATE CLASS RotationImageJPanel_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RotationImageJPanel_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RotationImageJPanel_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RotationImageJPanel_jstatics
   RETURN Self

METHOD initFields_RotationImageJPanel() CLASS RotationImageJPanel
   RotationImageJPanel_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_imageStrings := ImageStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS RotationImageJPanel
   RETURN " ImageProcessedVisitor " + ::JPanel:jifaces()

    
METHOD jinit_RotationImageJPanel_1(l_imageProcessorInput) CLASS RotationImageJPanel
        ::JPanel:jinit_JPanel_0(  )
        ::initFields_RotationImageJPanel()
        ::initComponents_0()
        Self:f_imageProcessorInput := l_imageProcessorInput
   RETURN Self

    
METHOD process_0() CLASS RotationImageJPanel
        RotationImageJPanel_RotationImag_989a1c0883():jinit_RotationImageJPanel_Rotati_6be35f3bda( Self ):start_0()
    RETURN NIL

    
METHOD initComponents_0() CLASS RotationImageJPanel
   LOCAL l_jPanel1Layout, l_jPanel2Layout, l_jPanel3Layout, l_layout
        Self:f_jPanel1 := RotationImageJPanel_RotationImag_4094d73a16():jinit_RotationImageJPanel_Rotati_3a40c91043( Self )
        Self:f_jPanel2 := JPanel():jinit_JPanel_0()
        Self:f_jLabel1 := JLabel():jinit_JLabel_0()
        Self:f_generateJButton := JButton():jinit_JButton_0()
        Self:f_totalAngleJComboBox := JComboBox():jinit_JComboBox_0()
        Self:f_jLabel3 := JLabel():jinit_JLabel_0()
        Self:f_writeOverOriginalJCheckBox := JCheckBox():jinit_JCheckBox_0()
        Self:f_jPanel3 := JPanel():jinit_JPanel_0()
        Self:f_jLabel2 := JLabel():jinit_JLabel_0()
        l_jPanel1Layout := GroupLayout():jinit_GroupLayout_1( Self:f_jPanel1 )
        Self:f_jPanel1:setLayout_1( l_jPanel1Layout )
        l_jPanel1Layout:setHorizontalGroup_1( l_jPanel1Layout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_LEADING ):add_3( 0, 436, Short_jcls():f_MAX_VALUE ) )
        l_jPanel1Layout:setVerticalGroup_1( l_jPanel1Layout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_LEADING ):add_3( 0, 227, Short_jcls():f_MAX_VALUE ) )
        Self:f_generateJButton:setText_1( e"Generate" )
        Self:f_generateJButton:addActionListener_1( RotationImageJPanel_RotationImag_4094d73a17():jinit_RotationImageJPanel_Rotati_3a40c91404( Self ) )
        Self:f_totalAngleJComboBox:setModel_1( DefaultComboBoxModel():jinit_DefaultComboBoxModel_1( { Self:f_commonStrings:f_UP, Self:f_commonStrings:f_DOWN, e"-90", e"90" } ) )
        Self:f_totalAngleJComboBox:addActionListener_1( RotationImageJPanel_RotationImag_4094d73a18():jinit_RotationImageJPanel_Rotati_3a40c917c5( Self ) )
        Self:f_jLabel3:setText_1( e"Total Angle:" )
        Self:f_writeOverOriginalJCheckBox:setText_1( e"Write Over Original" )
        l_jPanel2Layout := GroupLayout():jinit_GroupLayout_1( Self:f_jPanel2 )
        Self:f_jPanel2:setLayout_1( l_jPanel2Layout )
        l_jPanel2Layout:setHorizontalGroup_1( l_jPanel2Layout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_LEADING ):add_1( l_jPanel2Layout:createSequentialGroup_0():add_3( 8, 8, 8 ):add_1( ::f_jLabel1 ):addPreferredGap_1( org_jcls():f_jdesktop:f_layout:f_LayoutStyle:f_RELATED ):add_1( ::f_jLabel3 ):addPreferredGap_1( org_jcls():f_jdesktop:f_layout:f_LayoutStyle:f_RELATED ):add_4( ::f_totalAngleJComboBox, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_PREFERRED_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_PREFERRED_SIZE ):addPreferredGap_1( org_jcls():f_jdesktop:f_layout:f_LayoutStyle:f_RELATED ):add_1( ::f_writeOverOriginalJCheckBox ):addPreferredGap_1( org_jcls():f_jdesktop:f_layout:f_LayoutStyle:f_RELATED ):add_1( ::f_generateJButton ):addContainerGap_2( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ) ) )
        l_jPanel2Layout:setVerticalGroup_1( l_jPanel2Layout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_LEADING ):add_1( l_jPanel2Layout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_BASELINE ):add_1( ::f_jLabel1 ):add_1( ::f_generateJButton ):add_4( ::f_totalAngleJComboBox, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_PREFERRED_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_PREFERRED_SIZE ):add_1( ::f_jLabel3 ):add_1( ::f_writeOverOriginalJCheckBox ) ) )
        Self:f_jLabel2:setText_1( e"Results:" )
        l_jPanel3Layout := GroupLayout():jinit_GroupLayout_1( Self:f_jPanel3 )
        Self:f_jPanel3:setLayout_1( l_jPanel3Layout )
        l_jPanel3Layout:setHorizontalGroup_1( l_jPanel3Layout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_LEADING ):add_1( l_jPanel3Layout:createSequentialGroup_0():add_1( ::f_jLabel2 ):addContainerGap_2( 377, Short_jcls():f_MAX_VALUE ) ) )
        l_jPanel3Layout:setVerticalGroup_1( l_jPanel3Layout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_LEADING ):add_1( ::f_jLabel2 ) )
        l_layout := GroupLayout():jinit_GroupLayout_1( Self )
        ::setLayout_1( l_layout )
        l_layout:setHorizontalGroup_1( l_layout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_LEADING ):add_5( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_TRAILING, ::f_jPanel2, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ):add_1( l_layout:createSequentialGroup_0():addContainerGap_0():add_4( ::f_jPanel3, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ):addContainerGap_0() ):add_4( ::f_jPanel1, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ) )
        l_layout:setVerticalGroup_1( l_layout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_LEADING ):add_1( l_layout:createSequentialGroup_0():add_4( ::f_jPanel2, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_PREFERRED_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_PREFERRED_SIZE ):addPreferredGap_1( org_jcls():f_jdesktop:f_layout:f_LayoutStyle:f_UNRELATED ):add_4( ::f_jPanel3, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_PREFERRED_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_PREFERRED_SIZE ):addPreferredGap_1( org_jcls():f_jdesktop:f_layout:f_LayoutStyle:f_RELATED ):add_4( ::f_jPanel1, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ) ) )
    RETURN NIL

    
METHOD generateJButtonActionPerformed_1(l_evt) CLASS RotationImageJPanel
        ::process_0()
    RETURN NIL

    
METHOD totalAngleJComboBoxActionPerformed_1(l_evt) CLASS RotationImageJPanel
    RETURN NIL

    
METHOD getImageProcessorInput_0() CLASS RotationImageJPanel
        RETURN Self:f_imageProcessorInput

    
METHOD setImageProcessorInput_1(l_imageProcessorInput) CLASS RotationImageJPanel
        Self:f_imageProcessorInput := l_imageProcessorInput
    RETURN NIL

    
METHOD visit_3(l_generatedBufferedImage, l_name, l_index) CLASS RotationImageJPanel
   LOCAL l_file, l_filePath, l_extensionIndex, l_isWritten
        Self:f_result := l_generatedBufferedImage
        ::getParent_0():repaint_0()
        l_file := Self:f_imageProcessorInput:getFiles_0()[ l_index + 1 ]
        IF ( ! Self:f_writeOverOriginalJCheckBox:isSelected_0() )
            l_filePath := l_file:getAbsolutePath_0()
            l_extensionIndex := l_filePath:indexOf_1( Self:f_imageStrings:f_PNG_EXTENSION )
            l_filePath := StringMaker():jinit_StringMaker_0():append_1( l_filePath:substring_2( 0, l_extensionIndex ) ):append_1( CommonSeps_jcls():getInstance_0():f_UNDERSCORE ):append_1( l_name ):append_1( Self:f_imageStrings:f_PNG_EXTENSION ):toString_0()
            l_file := JFile():jinit_JFile_1( l_filePath )
        ENDIF
        l_isWritten := ImageIO_jcls():write_3( Self:f_result, ::f_imageStrings:f_PNG, l_file )
        Self:f_logUtil:putF_3( ( ( ( e"File: " + JR_Str( l_file ) ) + e" Wrote: " ) + JR_BoolString( l_isWritten ) ), Self, Self:f_commonStrings:f_RUN )
    RETURN NIL


CREATE CLASS RotationImageJPanel_RotationImag_989a1c0883 INHERIT JThread
   VAR f_jouter
   MESSAGE initFields_RotationImageJPanel_R_48155b982f METHOD jm1()
   MESSAGE jinit_RotationImageJPanel_Rotati_6be35f3bda METHOD jm2(l_jouter)
   METHOD run_0()
ENDCLASS

CREATE CLASS RotationImageJPanel_RotationImag_989a1c0883_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RotationImageJPanel_RotationImag_989a1c0883_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RotationImageJPanel_RotationImag_989a1c0883_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RotationImageJPanel_RotationImag_989a1c0883_jstatics
   RETURN Self

METHOD jm1() CLASS RotationImageJPanel_RotationImag_989a1c0883
   RotationImageJPanel_RotationImag_989a1c0883_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS RotationImageJPanel_RotationImag_989a1c0883
            ::JThread:jinit_JThread_0(  )
            ::initFields_RotationImageJPanel_R_48155b982f()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD run_0() CLASS RotationImageJPanel_RotationImag_989a1c0883
   LOCAL l_logUtil, l_angleAsString, jvcN76483, l_e
            l_logUtil := LogUtil_jcls():getInstance_0()
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_angleAsString := ::f_jouter:f_totalAngleJComboBox:getSelectedItem_0()
                ImageArrayRotationUtil_jcls():getInstance_0():process_3( ::f_jouter:getImageProcessorInput_0(), l_angleAsString, ::f_jouter )
            RECOVER USING jvcN76483
                IF ValType( jvcN76483 ) != "C"
                    jvcN76483 := JR_Caught( jvcN76483 )
                    IF JR_InstanceOf( jvcN76483, "Exception" )
                    l_e := jvcN76483
                l_logUtil:put_4( ::f_jouter:f_commonStrings:f_EXCEPTION, Self, ::f_jouter:f_commonStrings:f_RUN, l_e )
                    ELSE
                        Break( jvcN76483 )
                    ENDIF
                ENDIF
            END SEQUENCE
        RETURN NIL


CREATE CLASS RotationImageJPanel_RotationImag_4094d73a16 INHERIT JPanel
   VAR f_jouter
   MESSAGE initFields_RotationImageJPanel_R_ff5812f0ea METHOD jm1()
   MESSAGE jinit_RotationImageJPanel_Rotati_3a40c91043 METHOD jm2(l_jouter)
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS RotationImageJPanel_RotationImag_4094d73a16_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RotationImageJPanel_RotationImag_4094d73a16_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RotationImageJPanel_RotationImag_4094d73a16_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RotationImageJPanel_RotationImag_4094d73a16_jstatics
   RETURN Self

METHOD jm1() CLASS RotationImageJPanel_RotationImag_4094d73a16
   RotationImageJPanel_RotationImag_4094d73a16_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS RotationImageJPanel_RotationImag_4094d73a16
            ::JPanel:jinit_JPanel_0(  )
            ::initFields_RotationImageJPanel_R_ff5812f0ea()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD paint_1(l_graphics) CLASS RotationImageJPanel_RotationImag_4094d73a16
            IF ( ::f_jouter:f_result != NIL )
                l_graphics:drawImage_6( ::f_jouter:f_result, 0, 0, ::f_jouter:f_result:getWidth_1( NIL ), ::f_jouter:f_result:getHeight_1( NIL ), NIL )
            ENDIF
        RETURN NIL


CREATE CLASS RotationImageJPanel_RotationImag_4094d73a17 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_RotationImageJPanel_R_ff5812f0eb METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_RotationImageJPanel_Rotati_3a40c91404 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS RotationImageJPanel_RotationImag_4094d73a17_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RotationImageJPanel_RotationImag_4094d73a17_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RotationImageJPanel_RotationImag_4094d73a17_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RotationImageJPanel_RotationImag_4094d73a17_jstatics
   RETURN Self

METHOD jm1() CLASS RotationImageJPanel_RotationImag_4094d73a17
   RotationImageJPanel_RotationImag_4094d73a17_jcls()
   RETURN Self

METHOD jifaces() CLASS RotationImageJPanel_RotationImag_4094d73a17
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS RotationImageJPanel_RotationImag_4094d73a17
   ::JObject:jinit_JObject_0()
   ::initFields_RotationImageJPanel_R_ff5812f0eb()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS RotationImageJPanel_RotationImag_4094d73a17
            ::f_jouter:generateJButtonActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS RotationImageJPanel_RotationImag_4094d73a18 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_RotationImageJPanel_R_ff5812f0ec METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_RotationImageJPanel_Rotati_3a40c917c5 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS RotationImageJPanel_RotationImag_4094d73a18_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RotationImageJPanel_RotationImag_4094d73a18_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RotationImageJPanel_RotationImag_4094d73a18_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RotationImageJPanel_RotationImag_4094d73a18_jstatics
   RETURN Self

METHOD jm1() CLASS RotationImageJPanel_RotationImag_4094d73a18
   RotationImageJPanel_RotationImag_4094d73a18_jcls()
   RETURN Self

METHOD jifaces() CLASS RotationImageJPanel_RotationImag_4094d73a18
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS RotationImageJPanel_RotationImag_4094d73a18
   ::JObject:jinit_JObject_0()
   ::initFields_RotationImageJPanel_R_ff5812f0ec()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS RotationImageJPanel_RotationImag_4094d73a18
            ::f_jouter:totalAngleJComboBoxActionPerformed_1( l_evt )
        RETURN NIL



