!
! AllBinary Open License Version 1
! Copyright (c) 2011 AllBinary
! 
! By agreeing to this license you and any business entity you represent are
! legally bound to the AllBinary Open License Version 1 legal agreement.
! 
! You may obtain the AllBinary Open License Version 1 legal agreement from
! AllBinary or the root directory of AllBinary's AllBinary Platform repository.
! 
! Created By: Travis Berthelot
!  
! Generated Code Do Not Modify
! package org.allbinary.image.gui
module MirrorSpriteImageJPanel_m
  use JR_m
  use BufferedImage_m
  use RenderedImage_m
  use File_m
  use LogUtil_m
  use BufferedImageUtil2_m
  use ImageProcessorInput_m
  use ImageProcessorInputCompositeInterface_m
  use ImageStrings_m
  use MirrorImageUtil_m
  use CommonStrings_m
  use ActionEvent_m
  use ActionListener_m
  use Short_m
  use Thread_m
  use Graphics_m
  use Thread_m
  implicit none

  type, extends(JPanel) :: MirrorSpriteImageJPanel
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(ImageStrings), pointer :: f_imageStrings => null()
    class(ImageProcessorInput), pointer :: f_imageProcessorInput => null()
    class(BufferedImage), pointer :: f_result => null()
    class(JButton), pointer :: f_generateJButton => null()
    class(JCheckBox), pointer :: f_horizontalJCheckBox => null()
    class(JCheckBox), pointer :: f_imageHeightIsFrameSizeJCheckBox => null()
    class(JLabel), pointer :: f_jLabel2 => null()
    class(JLayeredPane), pointer :: f_jLayeredPane1 => null()
    class(JPanel), pointer :: f_jPanel1 => null()
    class(JPanel), pointer :: f_jPanel2 => null()
    class(JPanel), pointer :: f_jPanel3 => null()
    class(JCheckBox), pointer :: f_verticleJCheckBox => null()
    class(JCheckBox), pointer :: f_writeOverOriginalJCheckBox => null()
  contains
    procedure :: jm_process_0 => MirrorSpriteImageJPanel_jm_process_0
    procedure :: jm_initComponents_0 => MirrorSpriteImageJPanel_jm_initComponents_0
    procedure :: jm_generateJButtonActionPerformed_1 => MirrorSpriteImageJPanel_jm_generateJButtonActionPerformed_1
    procedure :: jm_imageHeightIsFrameSizeJCheckBoxActionPerformed_1 => MirrorSpriteImageJPanel_jm_imageHeightIsFrameSizeJChec_2335789f
    procedure :: jm_getImageProcessorInput_0 => MirrorSpriteImageJPanel_jm_getImageProcessorInput_0
    procedure :: jm_setImageProcessorInput_1 => MirrorSpriteImageJPanel_jm_setImageProcessorInput_1
  end type

  ! MirrorSpriteImageJPanel used as a ImageProcessorInputCompositeInterface
  type, extends(ImageProcessorInputCompositeInterface) :: MirrorSpriteImageJPanel_jas_ImageProcessorInputComposi_ad391074
    class(MirrorSpriteImageJPanel), pointer :: jtarget => null()
  contains
    procedure :: jm_getImageProcessorInput_0 => MirrorSpriteImageJPanel_jas_ImageProcessorInputComposi_1c02e3ff
    procedure :: jm_setImageProcessorInput_1 => MirrorSpriteImageJPanel_jas_ImageProcessorInputComposi_ec159674
  end type


contains

  function MirrorSpriteImageJPanel_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MirrorSpriteImageJPanel), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MirrorSpriteImageJPanel)
      jresult => object
    class is (MirrorSpriteImageJPanel_jas_ImageProcessorInputComposi_ad391074)
      jresult => object%jtarget
    end select
  end function

  function MirrorSpriteImageJPanel_jas_ImageProcessorInputComposi_c74fa9e1(object) result(jresult)
    class(MirrorSpriteImageJPanel), target :: object
    class(MirrorSpriteImageJPanel_jas_ImageProcessorInputComposi_ad391074), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'MirrorSpriteImageJPanel'
    jresult%jtarget => object
  end function

  recursive function MirrorSpriteImageJPanel_jas_ImageProcessorInputComposi_1c02e3ff(this) result(jresult)
    class(MirrorSpriteImageJPanel_jas_ImageProcessorInputComposi_ad391074), target :: this
    class(ImageProcessorInput), pointer :: jresult
    jresult => this%jtarget%jm_getImageProcessorInput_0()
  end function

  recursive subroutine MirrorSpriteImageJPanel_jas_ImageProcessorInputComposi_ec159674(this, j_imageProcessorInput)
    class(MirrorSpriteImageJPanel_jas_ImageProcessorInputComposi_ad391074), target :: this
    class(ImageProcessorInput), target, optional :: j_imageProcessorInput
    call this%jtarget%jm_setImageProcessorInput_1(j_imageProcessorInput)
  end subroutine

  recursive function MirrorSpriteImageJPanel_jnew_1(j_imageProcessorInput) result(this)
    class(ImageProcessorInput), target, optional :: j_imageProcessorInput
    class(MirrorSpriteImageJPanel), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'MirrorSpriteImageJPanel'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_imageStrings => ImageStrings_jm_getInstance_0()
    
    
    
    
    
    
    
    
    
    
    
    
        continue ! super()
        call this%f_logUtil%jm_putF_3('Starting', this, this%f_commonStrings%f_CONSTRUCTOR)
        call this%jm_initComponents_0()
        this%f_imageProcessorInput => j_imageProcessorInput
  end function

  recursive subroutine MirrorSpriteImageJPanel_jm_process_0(this)
    class(MirrorSpriteImageJPanel), target :: this
    class(LogUtil), pointer :: j_logUtil
    type(JRef), allocatable :: j_generatedBufferedImageArray(:)
    class(ImageProcessorInput), pointer :: j_imageProcessorInput
    type(JRef), allocatable :: j_bufferedImageArray(:)
    class(File), pointer :: j_file
    character(len=:), allocatable :: j_filePath
    integer(4) :: j_extensionIndex
    logical :: j_isWritten
    integer(4) :: j_index
    class(Thread), pointer :: jtemp1
    class(MirrorImageUtil), pointer :: jtemp2
    class(BufferedImageUtil2), pointer :: jtemp3
    class(JObject), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => Thread_jnew_0()
        call jtemp1%jm_start_0()
  end subroutine

  recursive subroutine MirrorSpriteImageJPanel_jm_initComponents_0(this)
    class(MirrorSpriteImageJPanel), target :: this
    class(GroupLayout), pointer :: j_jPanel1Layout
    class(GroupLayout), pointer :: j_jPanel2Layout
    class(GroupLayout), pointer :: j_jPanel3Layout
    class(GroupLayout), pointer :: j_layout
    class(JObject), pointer :: jtemp5
    class(JObject), pointer :: jtemp6
    class(JObject), pointer :: jtemp7
    class(JObject), pointer :: jtemp8
    class(JObject), pointer :: jtemp9
    class(JObject), pointer :: jtemp10
    class(JObject), pointer :: jtemp11
    class(JObject), pointer :: jtemp12
    class(JObject), pointer :: jtemp13
    class(JObject), pointer :: jtemp14
    class(JObject), pointer :: jtemp15
    class(JObject), pointer :: jtemp16
    class(JObject), pointer :: jtemp17
    class(JObject), pointer :: jtemp18
    class(JObject), pointer :: jtemp19
    class(JObject), pointer :: jtemp20
    class(JObject), pointer :: jtemp21
    class(JObject), pointer :: jtemp22
    class(JObject), pointer :: jtemp23
    class(JObject), pointer :: jtemp24
    class(JObject), pointer :: jtemp25
    class(JObject), pointer :: jtemp26
    class(JObject), pointer :: jtemp27
    class(JObject), pointer :: jtemp28
    class(JObject), pointer :: jtemp29
    class(JObject), pointer :: jtemp30
    class(JObject), pointer :: jtemp31
    class(JObject), pointer :: jtemp32
    class(JObject), pointer :: jtemp33
    class(JObject), pointer :: jtemp34
    class(JObject), pointer :: jtemp35
    class(JObject), pointer :: jtemp36
    class(JObject), pointer :: jtemp37
    class(JObject), pointer :: jtemp38
    class(JObject), pointer :: jtemp39
    class(JObject), pointer :: jtemp40
    class(JObject), pointer :: jtemp41
    class(JObject), pointer :: jtemp42
    class(JObject), pointer :: jtemp43
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_jLayeredPane1 => JLayeredPane_jnew_0()
        this%f_jPanel1 => JPanel_jnew_0()
        this%f_jPanel2 => JPanel_jnew_0()
        this%f_imageHeightIsFrameSizeJCheckBox => JCheckBox_jnew_0()
        this%f_horizontalJCheckBox => JCheckBox_jnew_0()
        this%f_verticleJCheckBox => JCheckBox_jnew_0()
        this%f_writeOverOriginalJCheckBox => JCheckBox_jnew_0()
        this%f_generateJButton => JButton_jnew_0()
        this%f_jPanel3 => JPanel_jnew_0()
        this%f_jLabel2 => JLabel_jnew_0()
        j_jPanel1Layout => GroupLayout_jnew_1(this%f_jPanel1)
        call this%f_jPanel1%jm_setLayout_1(j_jPanel1Layout)
        associate (jstaticref1 => org_jstatic_jdesktop())
        jtemp5 => j_jPanel1Layout%jm_createParallelGroup_1(jstaticref1%f_layout%f_GroupLayout%f_LEADING)
        end associate
        call j_jPanel1Layout%jm_setHorizontalGroup_1(jtemp5%jm_add_3(0, 507, Short_jstatic_MAX_VALUE()))
        associate (jstaticref2 => org_jstatic_jdesktop())
        jtemp6 => j_jPanel1Layout%jm_createParallelGroup_1(jstaticref2%f_layout%f_GroupLayout%f_LEADING)
        end associate
        call j_jPanel1Layout%jm_setVerticalGroup_1(jtemp6%jm_add_3(0, 230, Short_jstatic_MAX_VALUE()))
        call this%f_imageHeightIsFrameSizeJCheckBox%jm_setSelected_1(.true.)
        call this%f_imageHeightIsFrameSizeJCheckBox%jm_setText_1('Image Height Is Frame Size')
        call this%f_imageHeightIsFrameSizeJCheckBox%jm_setEnabled_1(.false.)
        call this%f_imageHeightIsFrameSizeJCheckBox%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_horizontalJCheckBox%jm_setSelected_1(.true.)
        call this%f_horizontalJCheckBox%jm_setText_1('Horizontal')
        call this%f_horizontalJCheckBox%jm_setEnabled_1(.false.)
        call this%f_verticleJCheckBox%jm_setText_1('Verticle')
        call this%f_verticleJCheckBox%jm_setEnabled_1(.false.)
        call this%f_writeOverOriginalJCheckBox%jm_setText_1('Write Over Original')
        call this%f_generateJButton%jm_setText_1('Generate')
        call this%f_generateJButton%jm_addActionListener_1(ActionListener_jnew_0())
        j_jPanel2Layout => GroupLayout_jnew_1(this%f_jPanel2)
        call this%f_jPanel2%jm_setLayout_1(j_jPanel2Layout)
        jtemp17 => j_jPanel2Layout%jm_createSequentialGroup_0()
        associate (jstaticref3 => org_jstatic_jdesktop())
        jtemp16 => jtemp17%jm_addContainerGap_2(jstaticref3%f_layout%f_GroupLayout%f_DEFAULT_SIZE, Short_jstatic_MAX_VALUE())
        end associate
        jtemp15 => jtemp16%jm_add_1(this%f_verticleJCheckBox)
        associate (jstaticref4 => org_jstatic_jdesktop())
        jtemp14 => jtemp15%jm_addPreferredGap_1(jstaticref4%f_layout%f_LayoutStyle%f_UNRELATED)
        end associate
        jtemp13 => jtemp14%jm_add_1(this%f_horizontalJCheckBox)
        associate (jstaticref5 => org_jstatic_jdesktop())
        jtemp12 => jtemp13%jm_addPreferredGap_1(jstaticref5%f_layout%f_LayoutStyle%f_RELATED)
        end associate
        jtemp11 => jtemp12%jm_add_1(this%f_imageHeightIsFrameSizeJCheckBox)
        associate (jstaticref6 => org_jstatic_jdesktop())
        jtemp10 => jtemp11%jm_addPreferredGap_1(jstaticref6%f_layout%f_LayoutStyle%f_RELATED)
        end associate
        jtemp9 => jtemp10%jm_add_1(this%f_writeOverOriginalJCheckBox)
        associate (jstaticref7 => org_jstatic_jdesktop())
        jtemp8 => jtemp9%jm_addPreferredGap_1(jstaticref7%f_layout%f_LayoutStyle%f_RELATED)
        end associate
        associate (jstaticref8 => org_jstatic_jdesktop())
        jtemp7 => j_jPanel2Layout%jm_createParallelGroup_1(jstaticref8%f_layout%f_GroupLayout%f_LEADING)
        end associate
        call j_jPanel2Layout%jm_setHorizontalGroup_1(jtemp7%jm_add_1(jtemp8%jm_add_1(this%f_generateJButton)))
        associate (jstaticref9 => org_jstatic_jdesktop())
        jtemp25 => j_jPanel2Layout%jm_createParallelGroup_1(jstaticref9%f_layout%f_GroupLayout%f_BASELINE)
        end associate
        associate (jstaticref10 => org_jstatic_jdesktop())
        jtemp24 => jtemp25%jm_add_4(this%f_imageHeightIsFrameSizeJCheckBox, jstaticref10%f_layout%f_GroupLayout%f_DEFAULT_SIZE, jstaticref10%f_layout%f_GroupLayout%f_DEFAULT_SIZE, Short_jstatic_MAX_VALUE())
        end associate
        jtemp23 => jtemp24%jm_add_1(this%f_horizontalJCheckBox)
        jtemp22 => jtemp23%jm_add_1(this%f_verticleJCheckBox)
        jtemp21 => jtemp22%jm_add_1(this%f_writeOverOriginalJCheckBox)
        jtemp20 => j_jPanel2Layout%jm_createSequentialGroup_0()
        associate (jstaticref11 => org_jstatic_jdesktop())
        jtemp19 => jtemp20%jm_add_1(jtemp21%jm_add_4(this%f_generateJButton, jstaticref11%f_layout%f_GroupLayout%f_PREFERRED_SIZE, 25, jstaticref11%f_layout%f_GroupLayout%f_PREFERRED_SIZE))
        end associate
        associate (jstaticref12 => org_jstatic_jdesktop())
        jtemp18 => j_jPanel2Layout%jm_createParallelGroup_1(jstaticref12%f_layout%f_GroupLayout%f_LEADING)
        end associate
        call j_jPanel2Layout%jm_setVerticalGroup_1(jtemp18%jm_add_1(jtemp19%jm_addContainerGap_0()))
        call this%f_jLabel2%jm_setText_1('Results:')
        j_jPanel3Layout => GroupLayout_jnew_1(this%f_jPanel3)
        call this%f_jPanel3%jm_setLayout_1(j_jPanel3Layout)
        jtemp28 => j_jPanel3Layout%jm_createSequentialGroup_0()
        jtemp27 => jtemp28%jm_add_1(this%f_jLabel2)
        associate (jstaticref13 => org_jstatic_jdesktop())
        jtemp26 => j_jPanel3Layout%jm_createParallelGroup_1(jstaticref13%f_layout%f_GroupLayout%f_LEADING)
        end associate
        call j_jPanel3Layout%jm_setHorizontalGroup_1(jtemp26%jm_add_1(jtemp27%jm_addContainerGap_2(448, Short_jstatic_MAX_VALUE())))
        associate (jstaticref14 => org_jstatic_jdesktop())
        jtemp29 => j_jPanel3Layout%jm_createParallelGroup_1(jstaticref14%f_layout%f_GroupLayout%f_LEADING)
        end associate
        call j_jPanel3Layout%jm_setVerticalGroup_1(jtemp29%jm_add_1(this%f_jLabel2))
        j_layout => GroupLayout_jnew_1(this)
        call this%jm_setLayout_1(j_layout)
        jtemp35 => j_layout%jm_createSequentialGroup_0()
        jtemp34 => jtemp35%jm_addContainerGap_0()
        associate (jstaticref15 => org_jstatic_jdesktop())
        jtemp33 => jtemp34%jm_add_4(this%f_jPanel3, jstaticref15%f_layout%f_GroupLayout%f_DEFAULT_SIZE, jstaticref15%f_layout%f_GroupLayout%f_DEFAULT_SIZE, Short_jstatic_MAX_VALUE())
        end associate
        jtemp37 => j_layout%jm_createSequentialGroup_0()
        associate (jstaticref16 => org_jstatic_jdesktop())
        jtemp32 => j_layout%jm_createParallelGroup_1(jstaticref16%f_layout%f_GroupLayout%f_LEADING)
        end associate
        associate (jstaticref17 => org_jstatic_jdesktop())
        jtemp36 => jtemp37%jm_add_4(this%f_jPanel2, jstaticref17%f_layout%f_GroupLayout%f_PREFERRED_SIZE, jstaticref17%f_layout%f_GroupLayout%f_DEFAULT_SIZE, jstaticref17%f_layout%f_GroupLayout%f_PREFERRED_SIZE)
        end associate
        associate (jstaticref18 => org_jstatic_jdesktop())
        jtemp31 => jtemp32%jm_add_2(jstaticref18%f_layout%f_GroupLayout%f_TRAILING, jtemp33%jm_addContainerGap_0())
        end associate
        associate (jstaticref19 => org_jstatic_jdesktop())
        jtemp30 => jtemp31%jm_add_4(this%f_jPanel1, jstaticref19%f_layout%f_GroupLayout%f_DEFAULT_SIZE, jstaticref19%f_layout%f_GroupLayout%f_DEFAULT_SIZE, Short_jstatic_MAX_VALUE())
        end associate
        associate (jstaticref20 => org_jstatic_jdesktop())
        call j_layout%jm_setHorizontalGroup_1(jtemp30%jm_add_1(jtemp36%jm_addContainerGap_2(jstaticref20%f_layout%f_GroupLayout%f_DEFAULT_SIZE, Short_jstatic_MAX_VALUE())))
        end associate
        jtemp43 => j_layout%jm_createSequentialGroup_0()
        associate (jstaticref21 => org_jstatic_jdesktop())
        jtemp42 => jtemp43%jm_add_4(this%f_jPanel2, jstaticref21%f_layout%f_GroupLayout%f_PREFERRED_SIZE, 25, jstaticref21%f_layout%f_GroupLayout%f_PREFERRED_SIZE)
        end associate
        associate (jstaticref22 => org_jstatic_jdesktop())
        jtemp41 => jtemp42%jm_addPreferredGap_1(jstaticref22%f_layout%f_LayoutStyle%f_RELATED)
        end associate
        associate (jstaticref23 => org_jstatic_jdesktop())
        jtemp40 => jtemp41%jm_add_4(this%f_jPanel3, jstaticref23%f_layout%f_GroupLayout%f_PREFERRED_SIZE, jstaticref23%f_layout%f_GroupLayout%f_DEFAULT_SIZE, jstaticref23%f_layout%f_GroupLayout%f_PREFERRED_SIZE)
        end associate
        associate (jstaticref24 => org_jstatic_jdesktop())
        jtemp39 => jtemp40%jm_addPreferredGap_1(jstaticref24%f_layout%f_LayoutStyle%f_RELATED)
        end associate
        associate (jstaticref25 => org_jstatic_jdesktop())
        jtemp38 => j_layout%jm_createParallelGroup_1(jstaticref25%f_layout%f_GroupLayout%f_LEADING)
        end associate
        associate (jstaticref26 => org_jstatic_jdesktop())
        call j_layout%jm_setVerticalGroup_1(jtemp38%jm_add_1(jtemp39%jm_add_4(this%f_jPanel1, jstaticref26%f_layout%f_GroupLayout%f_DEFAULT_SIZE, jstaticref26%f_layout%f_GroupLayout%f_DEFAULT_SIZE, Short_jstatic_MAX_VALUE())))
        end associate
  end subroutine

  recursive subroutine MirrorSpriteImageJPanel_jm_generateJButtonActionPerformed_1(this, j_evt)
    class(MirrorSpriteImageJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_process_0()
  end subroutine

  recursive subroutine MirrorSpriteImageJPanel_jm_imageHeightIsFrameSizeJChec_2335789f(this, j_evt)
    class(MirrorSpriteImageJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    continue
  end subroutine

  recursive function MirrorSpriteImageJPanel_jm_getImageProcessorInput_0(this) result(jresult)
    class(MirrorSpriteImageJPanel), target :: this
    class(ImageProcessorInput), pointer :: jresult
        jresult => this%f_imageProcessorInput
        return
  end function

  recursive subroutine MirrorSpriteImageJPanel_jm_setImageProcessorInput_1(this, j_imageProcessorInput)
    class(MirrorSpriteImageJPanel), target :: this
    class(ImageProcessorInput), target, optional :: j_imageProcessorInput
        this%f_imageProcessorInput => j_imageProcessorInput
  end subroutine
end module MirrorSpriteImageJPanel_m

