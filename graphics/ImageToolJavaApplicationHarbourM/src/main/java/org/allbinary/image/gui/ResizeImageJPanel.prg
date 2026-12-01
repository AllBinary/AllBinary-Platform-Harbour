// Generated Code Do Not Modify
// package org.allbinary.image.gui
#include "hbclass.ch"

CREATE CLASS ResizeImageJPanel INHERIT JPanel
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_imageProcessorInput
   VAR f_aboveJButton
   VAR f_adjustFor16AboveJButton
   VAR f_adjustFor16BelowJButton
   VAR f_floatPercentJTextField
   VAR f_jComboBox1
   VAR f_jLabel1
   VAR f_jLabel2
   VAR f_jLabel3
   VAR f_jTextField1
   VAR f_jTextField2
   VAR f_updateJButton
   METHOD initFields_ResizeImageJPanel()
   METHOD jifaces()
   METHOD jinit_ResizeImageJPanel_1(l_imageProcessorInput)
   METHOD process_0()
   METHOD update_0()
   METHOD updateFor16Above_0()
   METHOD updateFor16Below_0()
   METHOD getImageProcessorInput_0()
   METHOD setImageProcessorInput_1(l_imageProcessorInput)
   METHOD initComponents_0()
   METHOD aboveJButtonActionPerformed_1(l_evt)
   METHOD updateJButtonActionPerformed_1(l_evt)
   METHOD adjustFor16AboveJButtonActionPerformed_1(l_evt)
   METHOD adjustFor16BelowJButtonActionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS ResizeImageJPanel_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ResizeImageJPanel_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ResizeImageJPanel_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ResizeImageJPanel_jstatics
   RETURN Self

METHOD initFields_ResizeImageJPanel() CLASS ResizeImageJPanel
   ResizeImageJPanel_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS ResizeImageJPanel
   RETURN " ImageProcessorInputCompositeInterface " + ::JPanel:jifaces()

    
METHOD jinit_ResizeImageJPanel_1(l_imageProcessorInput) CLASS ResizeImageJPanel
   LOCAL l_numberStringArray, l_index, jvforN72801, l_araster
        ::JPanel:jinit_JPanel_0(  )
        ::initFields_ResizeImageJPanel()
        ::initComponents_0()
        Self:f_imageProcessorInput := l_imageProcessorInput
        l_numberStringArray := JR_NewArray( 101, NIL )
        l_numberStringArray[ 1 ] := Integer_jcls():toString_1( JR_I32( - ( 1 ) ) )
        l_index := 1
        jvforN72801 := .T.
        DO WHILE IIF( jvforN72801, ( jvforN72801 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < 100 ) )
            l_numberStringArray[ l_index + 1 ] := Integer_jcls():toString_1( l_index )
        ENDDO
        Self:f_jComboBox1:setModel_1( DefaultComboBoxModel():jinit_DefaultComboBoxModel_1( l_numberStringArray ) )
        l_araster := Self:f_imageProcessorInput:getBufferedImageArray_0()[ 1 ]:getAlphaRaster_0()
        IF ( l_araster == NIL )
            System_jcls():f_out:println_1( e"there is no Alpha channel!!!!!!!!!" )
        ELSE
            System_jcls():f_out:println_1( e"Alpha channel found !" )
        ENDIF
   RETURN Self

    
METHOD process_0() CLASS ResizeImageJPanel
        ResizeImageJPanel_ResizeImageJPa_88942ceeef():jinit_ResizeImageJPanel_ResizeIm_e4d8c031c6( Self ):start_0()
    RETURN NIL

    
METHOD update_0() CLASS ResizeImageJPanel
        ResizeImageJPanel_ResizeImageJPa_d15df9c7ed():jinit_ResizeImageJPanel_ResizeIm_b1478f64da( Self ):start_0()
    RETURN NIL

    
METHOD updateFor16Above_0() CLASS ResizeImageJPanel
        ResizeImageJPanel_ResizeImageJPa_6117c1121c():jinit_ResizeImageJPanel_ResizeIm_e578a0c189( Self ):start_0()
    RETURN NIL

    
METHOD updateFor16Below_0() CLASS ResizeImageJPanel
        ResizeImageJPanel_ResizeImageJPa_615198a5b0():jinit_ResizeImageJPanel_ResizeIm_be9ae1c01d( Self ):start_0()
    RETURN NIL

    
METHOD getImageProcessorInput_0() CLASS ResizeImageJPanel
        RETURN Self:f_imageProcessorInput

    
METHOD setImageProcessorInput_1(l_imageProcessorInput) CLASS ResizeImageJPanel
        Self:f_imageProcessorInput := l_imageProcessorInput
    RETURN NIL

    
METHOD initComponents_0() CLASS ResizeImageJPanel
   LOCAL l_layout
        Self:f_jLabel1 := JLabel():jinit_JLabel_0()
        Self:f_jComboBox1 := JComboBox():jinit_JComboBox_0()
        Self:f_aboveJButton := JButton():jinit_JButton_0()
        Self:f_jTextField1 := JTextField():jinit_JTextField_0()
        Self:f_jLabel2 := JLabel():jinit_JLabel_0()
        Self:f_jLabel3 := JLabel():jinit_JLabel_0()
        Self:f_jTextField2 := JTextField():jinit_JTextField_0()
        Self:f_updateJButton := JButton():jinit_JButton_0()
        Self:f_floatPercentJTextField := JTextField():jinit_JTextField_0()
        Self:f_adjustFor16AboveJButton := JButton():jinit_JButton_0()
        Self:f_adjustFor16BelowJButton := JButton():jinit_JButton_0()
        Self:f_jLabel1:setText_1( e"Percent:" )
        Self:f_jComboBox1:setModel_1( DefaultComboBoxModel():jinit_DefaultComboBoxModel_1( { e"Item 1", e"Item 2", e"Item 3", e"Item 4" } ) )
        Self:f_aboveJButton:setText_1( e"Process" )
        Self:f_aboveJButton:addActionListener_1( ResizeImageJPanel_ResizeImageJPa_5e4a16822a():jinit_ResizeImageJPanel_ResizeIm_76c2efd8d7( Self ) )
        Self:f_jLabel2:setText_1( e"Width:" )
        Self:f_jLabel3:setText_1( e"Height:" )
        Self:f_updateJButton:setText_1( e"Update" )
        Self:f_updateJButton:addActionListener_1( ResizeImageJPanel_ResizeImageJPa_5e4a16822b():jinit_ResizeImageJPanel_ResizeIm_76c2efdc98( Self ) )
        Self:f_floatPercentJTextField:setText_1( e"-1.000000" )
        Self:f_floatPercentJTextField:setMinimumSize_1( Dimension():jinit_Dimension_2( 120, 22 ) )
        Self:f_adjustFor16AboveJButton:setText_1( e"Adjust for 16 Above" )
        Self:f_adjustFor16AboveJButton:addActionListener_1( ResizeImageJPanel_ResizeImageJPa_5e4a16822c():jinit_ResizeImageJPanel_ResizeIm_76c2efe059( Self ) )
        Self:f_adjustFor16BelowJButton:setText_1( e"Adjust for 16 Below" )
        Self:f_adjustFor16BelowJButton:addActionListener_1( ResizeImageJPanel_ResizeImageJPa_5e4a16822d():jinit_ResizeImageJPanel_ResizeIm_76c2efe41a( Self ) )
        l_layout := GroupLayout():jinit_GroupLayout_1( Self )
        ::setLayout_1( l_layout )
        l_layout:setHorizontalGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_layout:createSequentialGroup_0():addContainerGap_0():addGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addComponent_1( ::f_jLabel1 ):addComponent_1( ::f_jLabel2 ):addComponent_1( ::f_jLabel3 ) ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addGroup_1( l_layout:createParallelGroup_2( GroupLayout_jcls():f_Alignment:f_LEADING, .F. ):addComponent_4( ::f_jComboBox1, 0, GroupLayout_jcls():f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ):addComponent_1( ::f_jTextField1 ):addComponent_1( ::f_jTextField2 ) ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_UNRELATED ):addGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addComponent_4( ::f_floatPercentJTextField, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ):addComponent_1( ::f_adjustFor16AboveJButton ):addComponent_1( ::f_adjustFor16BelowJButton ) ):addContainerGap_2( GroupLayout_jcls():f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ) ):addGroup_1( l_layout:createSequentialGroup_0():addComponent_1( ::f_updateJButton ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_1( ::f_aboveJButton ):addGap_3( 0, 250, Short_jcls():f_MAX_VALUE ) ) )
        l_layout:setVerticalGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_layout:createSequentialGroup_0():addContainerGap_0():addGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_1( ::f_jLabel1 ):addComponent_4( ::f_jComboBox1, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ):addComponent_4( ::f_floatPercentJTextField, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ) ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_4( ::f_jTextField1, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ):addComponent_1( ::f_jLabel2 ):addComponent_1( ::f_adjustFor16AboveJButton ) ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_1( ::f_jLabel3 ):addComponent_4( ::f_jTextField2, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ):addComponent_1( ::f_adjustFor16BelowJButton ) ):addGap_3( 18, 18, 18 ):addGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_1( ::f_aboveJButton ):addComponent_1( ::f_updateJButton ) ):addContainerGap_2( 175, Short_jcls():f_MAX_VALUE ) ) )
    RETURN NIL

    
METHOD aboveJButtonActionPerformed_1(l_evt) CLASS ResizeImageJPanel
        ::process_0()
    RETURN NIL

    
METHOD updateJButtonActionPerformed_1(l_evt) CLASS ResizeImageJPanel
        ::update_0()
    RETURN NIL

    
METHOD adjustFor16AboveJButtonActionPerformed_1(l_evt) CLASS ResizeImageJPanel
        ::updateFor16Above_0()
    RETURN NIL

    
METHOD adjustFor16BelowJButtonActionPerformed_1(l_evt) CLASS ResizeImageJPanel
        ::updateFor16Below_0()
    RETURN NIL


CREATE CLASS ResizeImageJPanel_ResizeImageJPa_88942ceeef INHERIT JThread
   VAR f_jouter
   MESSAGE initFields_ResizeImageJPanel_Res_b4c29f349b METHOD jm1()
   MESSAGE jinit_ResizeImageJPanel_ResizeIm_e4d8c031c6 METHOD jm2(l_jouter)
   METHOD run_0()
ENDCLASS

CREATE CLASS ResizeImageJPanel_ResizeImageJPa_88942ceeef_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ResizeImageJPanel_ResizeImageJPa_88942ceeef_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ResizeImageJPanel_ResizeImageJPa_88942ceeef_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ResizeImageJPanel_ResizeImageJPa_88942ceeef_jstatics
   RETURN Self

METHOD jm1() CLASS ResizeImageJPanel_ResizeImageJPa_88942ceeef
   ResizeImageJPanel_ResizeImageJPa_88942ceeef_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS ResizeImageJPanel_ResizeImageJPa_88942ceeef
            ::JThread:jinit_JThread_0(  )
            ::initFields_ResizeImageJPanel_Res_b4c29f349b()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD run_0() CLASS ResizeImageJPanel_ResizeImageJPa_88942ceeef
   LOCAL l_logUtil, l_imageUtil, l_percent, l_percentAsFloat, l_imageProcessorInput, l_files, l_generatedBufferedImageArray, l_width, l_height, l_araster, l_imagePersistanceUtil, l_index, jvforN77970, jvcN76937, l_e
            l_logUtil := LogUtil_jcls():getInstance_0()
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_imageUtil := ImageUtil_jcls():getInstance_0()
                l_percent := Integer_jcls():valueOf_1( ::f_jouter:f_jComboBox1:getSelectedItem_0() )
                l_percentAsFloat := Float_jcls():parseFloat_1( ::f_jouter:f_floatPercentJTextField:getText_0() )
                l_imageProcessorInput := ::f_jouter:getImageProcessorInput_0()
                l_files := l_imageProcessorInput:getFiles_0()
                l_generatedBufferedImageArray := NIL
                IF ( l_percentAsFloat:intValue_0() != JR_I32( - ( 1 ) ) )
                    l_generatedBufferedImageArray := l_imageUtil:createBufferedImage2_3( l_imageProcessorInput:getBufferedImageArray_0(), l_percentAsFloat, .T. )
                ELSEIF ( l_percent:intValue_0() != JR_I32( - ( 1 ) ) )
                    l_generatedBufferedImageArray := l_imageUtil:createBufferedImageForResize_3( l_imageProcessorInput:getBufferedImageArray_0(), l_percent, .T. )
                ELSE
                    l_width := Integer_jcls():valueOf_1( ::f_jouter:f_jTextField1:getText_0() )
                    l_height := Integer_jcls():valueOf_1( ::f_jouter:f_jTextField2:getText_0() )
                    l_generatedBufferedImageArray := l_imageUtil:createBufferedImage3_4( l_imageProcessorInput:getBufferedImageArray_0(), l_width, l_height, .T. )
                ENDIF
                l_araster := l_generatedBufferedImageArray[ 1 ]:getAlphaRaster_0()
                IF ( l_araster == NIL )
                    System_jcls():f_out:println_1( e"No Alpha Channel In Result" )
                ELSE
                    System_jcls():f_out:println_1( e"Found Alpha Channel In Result" )
                ENDIF
                l_imagePersistanceUtil := ImagePersistanceUtil_jcls():getInstance_0()
                l_index := 0
                jvforN77970 := .T.
                DO WHILE IIF( jvforN77970, ( jvforN77970 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_generatedBufferedImageArray ) ) )
                    l_imagePersistanceUtil:saveWithBatik_2( FileWrapperUtil_jcls():wrapFile_1( l_files[ l_index + 1 ] ), l_generatedBufferedImageArray[ l_index + 1 ] )
                ENDDO
                ::f_jouter:getParent_0():repaint_0()
            RECOVER USING jvcN76937
                IF ValType( jvcN76937 ) != "C"
                    jvcN76937 := JR_Caught( jvcN76937 )
                    IF JR_InstanceOf( jvcN76937, "Exception" )
                    l_e := jvcN76937
                l_logUtil:put_4( ::f_jouter:f_commonStrings:f_EXCEPTION, Self, ::f_jouter:f_commonStrings:f_RUN, l_e )
                    ELSE
                        Break( jvcN76937 )
                    ENDIF
                ENDIF
            END SEQUENCE
        RETURN NIL


CREATE CLASS ResizeImageJPanel_ResizeImageJPa_d15df9c7ed INHERIT JThread
   VAR f_jouter
   MESSAGE initFields_ResizeImageJPanel_Res_b1c2921cc1 METHOD jm1()
   MESSAGE jinit_ResizeImageJPanel_ResizeIm_b1478f64da METHOD jm2(l_jouter)
   METHOD run_0()
ENDCLASS

CREATE CLASS ResizeImageJPanel_ResizeImageJPa_d15df9c7ed_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ResizeImageJPanel_ResizeImageJPa_d15df9c7ed_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ResizeImageJPanel_ResizeImageJPa_d15df9c7ed_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ResizeImageJPanel_ResizeImageJPa_d15df9c7ed_jstatics
   RETURN Self

METHOD jm1() CLASS ResizeImageJPanel_ResizeImageJPa_d15df9c7ed
   ResizeImageJPanel_ResizeImageJPa_d15df9c7ed_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS ResizeImageJPanel_ResizeImageJPa_d15df9c7ed
            ::JThread:jinit_JThread_0(  )
            ::initFields_ResizeImageJPanel_Res_b1c2921cc1()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD run_0() CLASS ResizeImageJPanel_ResizeImageJPa_d15df9c7ed
   LOCAL l_logUtil, l_imageProcessorInput, l_size, l_bufferedImageArray, l_bufferedImage, l_index, jvforN78658, jvcN78466, l_e
            l_logUtil := LogUtil_jcls():getInstance_0()
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_imageProcessorInput := ::f_jouter:getImageProcessorInput_0()
                l_size := Len( l_imageProcessorInput:getBufferedImageArray_0() )
                l_bufferedImageArray := l_imageProcessorInput:getBufferedImageArray_0()
                l_bufferedImage := NIL
                l_index := 0
                jvforN78658 := .T.
                DO WHILE IIF( jvforN78658, ( jvforN78658 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                    l_bufferedImage := l_bufferedImageArray[ 1 ]
                    ::f_jouter:f_jTextField1:setText_1( Integer_jcls():toString_1( l_bufferedImage:getWidth_0() ) )
                    ::f_jouter:f_jTextField2:setText_1( Integer_jcls():toString_1( l_bufferedImage:getHeight_0() ) )
                ENDDO
                ::f_jouter:getParent_0():repaint_0()
            RECOVER USING jvcN78466
                IF ValType( jvcN78466 ) != "C"
                    jvcN78466 := JR_Caught( jvcN78466 )
                    IF JR_InstanceOf( jvcN78466, "Exception" )
                    l_e := jvcN78466
                l_logUtil:put_4( ::f_jouter:f_commonStrings:f_EXCEPTION, Self, ::f_jouter:f_commonStrings:f_RUN, l_e )
                    ELSE
                        Break( jvcN78466 )
                    ENDIF
                ENDIF
            END SEQUENCE
        RETURN NIL


CREATE CLASS ResizeImageJPanel_ResizeImageJPa_6117c1121c INHERIT JThread
   VAR f_jouter
   MESSAGE initFields_ResizeImageJPanel_Res_9cf6646df0 METHOD jm1()
   MESSAGE jinit_ResizeImageJPanel_ResizeIm_e578a0c189 METHOD jm2(l_jouter)
   METHOD run_0()
ENDCLASS

CREATE CLASS ResizeImageJPanel_ResizeImageJPa_6117c1121c_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ResizeImageJPanel_ResizeImageJPa_6117c1121c_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ResizeImageJPanel_ResizeImageJPa_6117c1121c_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ResizeImageJPanel_ResizeImageJPa_6117c1121c_jstatics
   RETURN Self

METHOD jm1() CLASS ResizeImageJPanel_ResizeImageJPa_6117c1121c
   ResizeImageJPanel_ResizeImageJPa_6117c1121c_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS ResizeImageJPanel_ResizeImageJPa_6117c1121c
            ::JThread:jinit_JThread_0(  )
            ::initFields_ResizeImageJPanel_Res_9cf6646df0()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD run_0() CLASS ResizeImageJPanel_ResizeImageJPa_6117c1121c
   LOCAL l_logUtil, l_imageProcessorInput, l_size, l_bufferedImageArray, l_bufferedImage, l_index, jvforN79417, jvcN79225, l_e
            l_logUtil := LogUtil_jcls():getInstance_0()
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_imageProcessorInput := ::f_jouter:getImageProcessorInput_0()
                l_size := Len( l_imageProcessorInput:getBufferedImageArray_0() )
                l_bufferedImageArray := l_imageProcessorInput:getBufferedImageArray_0()
                l_bufferedImage := NIL
                l_index := 0
                jvforN79417 := .T.
                DO WHILE IIF( jvforN79417, ( jvforN79417 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                    l_bufferedImage := l_bufferedImageArray[ 1 ]
                    ::f_jouter:f_jTextField1:setText_1( Integer_jcls():toString_1( JR_I32( JR_IDiv( l_bufferedImage:getWidth_0(), 16 ) * 16 ) ) )
                    ::f_jouter:f_jTextField2:setText_1( Integer_jcls():toString_1( JR_I32( JR_IDiv( l_bufferedImage:getHeight_0(), 16 ) * 16 ) ) )
                ENDDO
                ::f_jouter:getParent_0():repaint_0()
            RECOVER USING jvcN79225
                IF ValType( jvcN79225 ) != "C"
                    jvcN79225 := JR_Caught( jvcN79225 )
                    IF JR_InstanceOf( jvcN79225, "Exception" )
                    l_e := jvcN79225
                l_logUtil:put_4( ::f_jouter:f_commonStrings:f_EXCEPTION, Self, ::f_jouter:f_commonStrings:f_RUN, l_e )
                    ELSE
                        Break( jvcN79225 )
                    ENDIF
                ENDIF
            END SEQUENCE
        RETURN NIL


CREATE CLASS ResizeImageJPanel_ResizeImageJPa_615198a5b0 INHERIT JThread
   VAR f_jouter
   MESSAGE initFields_ResizeImageJPanel_Res_9d303c0184 METHOD jm1()
   MESSAGE jinit_ResizeImageJPanel_ResizeIm_be9ae1c01d METHOD jm2(l_jouter)
   METHOD run_0()
ENDCLASS

CREATE CLASS ResizeImageJPanel_ResizeImageJPa_615198a5b0_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ResizeImageJPanel_ResizeImageJPa_615198a5b0_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ResizeImageJPanel_ResizeImageJPa_615198a5b0_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ResizeImageJPanel_ResizeImageJPa_615198a5b0_jstatics
   RETURN Self

METHOD jm1() CLASS ResizeImageJPanel_ResizeImageJPa_615198a5b0
   ResizeImageJPanel_ResizeImageJPa_615198a5b0_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS ResizeImageJPanel_ResizeImageJPa_615198a5b0
            ::JThread:jinit_JThread_0(  )
            ::initFields_ResizeImageJPanel_Res_9d303c0184()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD run_0() CLASS ResizeImageJPanel_ResizeImageJPa_615198a5b0
   LOCAL l_logUtil, l_imageProcessorInput, l_size, l_bufferedImageArray, l_bufferedImage, l_index, jvforN80212, jvcN80020, l_e
            l_logUtil := LogUtil_jcls():getInstance_0()
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_imageProcessorInput := ::f_jouter:getImageProcessorInput_0()
                l_size := Len( l_imageProcessorInput:getBufferedImageArray_0() )
                l_bufferedImageArray := l_imageProcessorInput:getBufferedImageArray_0()
                l_bufferedImage := NIL
                l_index := 0
                jvforN80212 := .T.
                DO WHILE IIF( jvforN80212, ( jvforN80212 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                    l_bufferedImage := l_bufferedImageArray[ 1 ]
                    ::f_jouter:f_jTextField1:setText_1( Integer_jcls():toString_1( JR_I32( (JR_I32( (JR_IDiv( l_bufferedImage:getWidth_0(), 16 )) + 1 )) * 16 ) ) )
                    ::f_jouter:f_jTextField2:setText_1( Integer_jcls():toString_1( JR_I32( (JR_I32( (JR_IDiv( l_bufferedImage:getHeight_0(), 16 )) + 1 )) * 16 ) ) )
                ENDDO
                ::f_jouter:getParent_0():repaint_0()
            RECOVER USING jvcN80020
                IF ValType( jvcN80020 ) != "C"
                    jvcN80020 := JR_Caught( jvcN80020 )
                    IF JR_InstanceOf( jvcN80020, "Exception" )
                    l_e := jvcN80020
                l_logUtil:put_4( ::f_jouter:f_commonStrings:f_EXCEPTION, Self, ::f_jouter:f_commonStrings:f_RUN, l_e )
                    ELSE
                        Break( jvcN80020 )
                    ENDIF
                ENDIF
            END SEQUENCE
        RETURN NIL


CREATE CLASS ResizeImageJPanel_ResizeImageJPa_5e4a16822a INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_ResizeImageJPanel_Res_55d3c6c2fe METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ResizeImageJPanel_ResizeIm_76c2efd8d7 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS ResizeImageJPanel_ResizeImageJPa_5e4a16822a_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ResizeImageJPanel_ResizeImageJPa_5e4a16822a_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ResizeImageJPanel_ResizeImageJPa_5e4a16822a_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ResizeImageJPanel_ResizeImageJPa_5e4a16822a_jstatics
   RETURN Self

METHOD jm1() CLASS ResizeImageJPanel_ResizeImageJPa_5e4a16822a
   ResizeImageJPanel_ResizeImageJPa_5e4a16822a_jcls()
   RETURN Self

METHOD jifaces() CLASS ResizeImageJPanel_ResizeImageJPa_5e4a16822a
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS ResizeImageJPanel_ResizeImageJPa_5e4a16822a
   ::JObject:jinit_JObject_0()
   ::initFields_ResizeImageJPanel_Res_55d3c6c2fe()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS ResizeImageJPanel_ResizeImageJPa_5e4a16822a
            ::f_jouter:aboveJButtonActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS ResizeImageJPanel_ResizeImageJPa_5e4a16822b INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_ResizeImageJPanel_Res_55d3c6c2ff METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ResizeImageJPanel_ResizeIm_76c2efdc98 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS ResizeImageJPanel_ResizeImageJPa_5e4a16822b_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ResizeImageJPanel_ResizeImageJPa_5e4a16822b_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ResizeImageJPanel_ResizeImageJPa_5e4a16822b_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ResizeImageJPanel_ResizeImageJPa_5e4a16822b_jstatics
   RETURN Self

METHOD jm1() CLASS ResizeImageJPanel_ResizeImageJPa_5e4a16822b
   ResizeImageJPanel_ResizeImageJPa_5e4a16822b_jcls()
   RETURN Self

METHOD jifaces() CLASS ResizeImageJPanel_ResizeImageJPa_5e4a16822b
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS ResizeImageJPanel_ResizeImageJPa_5e4a16822b
   ::JObject:jinit_JObject_0()
   ::initFields_ResizeImageJPanel_Res_55d3c6c2ff()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS ResizeImageJPanel_ResizeImageJPa_5e4a16822b
            ::f_jouter:updateJButtonActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS ResizeImageJPanel_ResizeImageJPa_5e4a16822c INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_ResizeImageJPanel_Res_55d3c6c300 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ResizeImageJPanel_ResizeIm_76c2efe059 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS ResizeImageJPanel_ResizeImageJPa_5e4a16822c_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ResizeImageJPanel_ResizeImageJPa_5e4a16822c_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ResizeImageJPanel_ResizeImageJPa_5e4a16822c_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ResizeImageJPanel_ResizeImageJPa_5e4a16822c_jstatics
   RETURN Self

METHOD jm1() CLASS ResizeImageJPanel_ResizeImageJPa_5e4a16822c
   ResizeImageJPanel_ResizeImageJPa_5e4a16822c_jcls()
   RETURN Self

METHOD jifaces() CLASS ResizeImageJPanel_ResizeImageJPa_5e4a16822c
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS ResizeImageJPanel_ResizeImageJPa_5e4a16822c
   ::JObject:jinit_JObject_0()
   ::initFields_ResizeImageJPanel_Res_55d3c6c300()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS ResizeImageJPanel_ResizeImageJPa_5e4a16822c
            ::f_jouter:adjustFor16AboveJButtonActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS ResizeImageJPanel_ResizeImageJPa_5e4a16822d INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_ResizeImageJPanel_Res_55d3c6c301 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ResizeImageJPanel_ResizeIm_76c2efe41a METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS ResizeImageJPanel_ResizeImageJPa_5e4a16822d_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ResizeImageJPanel_ResizeImageJPa_5e4a16822d_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ResizeImageJPanel_ResizeImageJPa_5e4a16822d_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ResizeImageJPanel_ResizeImageJPa_5e4a16822d_jstatics
   RETURN Self

METHOD jm1() CLASS ResizeImageJPanel_ResizeImageJPa_5e4a16822d
   ResizeImageJPanel_ResizeImageJPa_5e4a16822d_jcls()
   RETURN Self

METHOD jifaces() CLASS ResizeImageJPanel_ResizeImageJPa_5e4a16822d
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS ResizeImageJPanel_ResizeImageJPa_5e4a16822d
   ::JObject:jinit_JObject_0()
   ::initFields_ResizeImageJPanel_Res_55d3c6c301()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS ResizeImageJPanel_ResizeImageJPa_5e4a16822d
            ::f_jouter:adjustFor16BelowJButtonActionPerformed_1( l_evt )
        RETURN NIL



