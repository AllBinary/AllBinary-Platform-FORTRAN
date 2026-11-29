! 
! AllBinary Open License Version 1 
! Copyright (c) 2022 AllBinary 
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
module CreateIconImagesJPanel_m
  use JR_m
  use BufferedImage_m
  use Raster_m
  use File_m
  use CanvasStrings_m
  use LogUtil_m
  use AbFile_m
  use StringMaker_m
  use ImagePersistanceUtil_m
  use ImageProcessorInput_m
  use ImageProcessorInputCompositeInterface_m
  use ImageUtil_m
  use CommonStrings_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use ActionEvent_m
  use ActionListener_m
  use System_m
  use Integer_m
  use Short_m
  use Thread_m
  use Thread_m
  implicit none

  type, extends(JPanel) :: CreateIconImagesJPanel
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(ImageProcessorInput), pointer :: f_imageProcessorInput => null()
    class(JButton), pointer :: f_aboveJButton => null()
  contains
    procedure :: jm_process_0 => CreateIconImagesJPanel_jm_process_0
    procedure :: jm_getImageProcessorInput_0 => CreateIconImagesJPanel_jm_getImageProcessorInput_0
    procedure :: jm_setImageProcessorInput_1 => CreateIconImagesJPanel_jm_setImageProcessorInput_1
    procedure :: jm_initComponents_0 => CreateIconImagesJPanel_jm_initComponents_0
    procedure :: jm_aboveJButtonActionPerformed_1 => CreateIconImagesJPanel_jm_aboveJButtonActionPerformed_1
  end type

  ! CreateIconImagesJPanel used as a ImageProcessorInputCompositeInterface
  type, extends(ImageProcessorInputCompositeInterface) :: CreateIconImagesJPanel_jas_ImageProcessorInputComposit_f17f86ca
    class(CreateIconImagesJPanel), pointer :: jtarget => null()
  contains
    procedure :: jm_getImageProcessorInput_0 => CreateIconImagesJPanel_jas_ImageProcessorInputComposit_8f731d55
    procedure :: jm_setImageProcessorInput_1 => CreateIconImagesJPanel_jas_ImageProcessorInputComposit_5f85cfca
  end type


contains

  function CreateIconImagesJPanel_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CreateIconImagesJPanel), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CreateIconImagesJPanel)
      jresult => object
    class is (CreateIconImagesJPanel_jas_ImageProcessorInputComposit_f17f86ca)
      jresult => object%jtarget
    end select
  end function

  function CreateIconImagesJPanel_jas_ImageProcessorInputComposit_2d63b94b(object) result(jresult)
    class(CreateIconImagesJPanel), target :: object
    class(CreateIconImagesJPanel_jas_ImageProcessorInputComposit_f17f86ca), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'CreateIconImagesJPanel'
    jresult%jtarget => object
  end function

  recursive function CreateIconImagesJPanel_jas_ImageProcessorInputComposit_8f731d55(this) result(jresult)
    class(CreateIconImagesJPanel_jas_ImageProcessorInputComposit_f17f86ca), target :: this
    class(ImageProcessorInput), pointer :: jresult
    jresult => this%jtarget%jm_getImageProcessorInput_0()
  end function

  recursive subroutine CreateIconImagesJPanel_jas_ImageProcessorInputComposit_5f85cfca(this, j_imageProcessorInput)
    class(CreateIconImagesJPanel_jas_ImageProcessorInputComposit_f17f86ca), target :: this
    class(ImageProcessorInput), target, optional :: j_imageProcessorInput
    call this%jtarget%jm_setImageProcessorInput_1(j_imageProcessorInput)
  end subroutine

  recursive function CreateIconImagesJPanel_jnew_1(j_imageProcessorInput) result(this)
    class(ImageProcessorInput), target, optional :: j_imageProcessorInput
    class(CreateIconImagesJPanel), pointer :: this
    type(JString), allocatable :: j_numberStringArray(:)
    integer(4) :: j_index
    class(Raster), pointer :: j_araster
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'CreateIconImagesJPanel'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
        continue ! super()
        call this%jm_initComponents_0()
        this%f_imageProcessorInput => j_imageProcessorInput
        j_numberStringArray = JR_newStringArray(101)
        j_numberStringArray((0) + 1)%v = JR_intString((-1))
        j_index = 1
        do while ((j_index < 100))
            j_numberStringArray((j_index) + 1)%v = JR_intString(j_index)
            j_index = j_index + 1
        end do
        associate (jstaticref1 => this%f_imageProcessorInput%jm_getBufferedImageArray_0())
        j_araster => jstaticref1((0) + 1)%jm_getAlphaRaster_0()
        end associate
        if ((.not. associated(j_araster))) then
            call JR_println('there is no Alpha channel!!!!!!!!!')
        else
            call JR_println('Alpha channel found !')
        end if
  end function

  recursive subroutine CreateIconImagesJPanel_jm_process_0(this)
    class(CreateIconImagesJPanel), target :: this
    class(LogUtil), pointer :: j_logUtil
    class(ImageUtil), pointer :: j_imageUtil
    class(StringMaker), pointer :: j_stringMaker
    class(ImageProcessorInput), pointer :: j_imageProcessorInput
    type(JRef), allocatable :: j_files(:)
    class(BasicArrayList), pointer :: j_iconWidthList
    class(BasicArrayList), pointer :: j_iconHeightList
    character(len=:), allocatable :: j_ANDROID
    character(len=:), allocatable :: j_IOS
    integer(4) :: j_size
    integer(4) :: j_width
    integer(4) :: j_height
    type(JRef), allocatable :: j_generatedBufferedImageArray(:)
    class(ImagePersistanceUtil), pointer :: j_imagePersistanceUtil
    character(len=:), allocatable :: j_filePath
    integer(4) :: j_endIndex
    character(len=:), allocatable :: j_path
    character(len=:), allocatable :: j_newFilePath
    integer(4) :: j_index
    integer(4) :: j_index2
    class(Thread), pointer :: jtemp1
    class(StringMaker), pointer :: jtemp2
    class(StringMaker), pointer :: jtemp3
    class(StringMaker), pointer :: jtemp4
    class(CanvasStrings), pointer :: jtemp5
    class(StringMaker), pointer :: jtemp6
    class(StringMaker), pointer :: jtemp7
    class(StringMaker), pointer :: jtemp8
    class(CanvasStrings), pointer :: jtemp9
    class(JObject), pointer :: jtemp10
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

  recursive function CreateIconImagesJPanel_jm_getImageProcessorInput_0(this) result(jresult)
    class(CreateIconImagesJPanel), target :: this
    class(ImageProcessorInput), pointer :: jresult
        jresult => this%f_imageProcessorInput
        return
  end function

  recursive subroutine CreateIconImagesJPanel_jm_setImageProcessorInput_1(this, j_imageProcessorInput)
    class(CreateIconImagesJPanel), target :: this
    class(ImageProcessorInput), target, optional :: j_imageProcessorInput
        this%f_imageProcessorInput => j_imageProcessorInput
  end subroutine

  recursive subroutine CreateIconImagesJPanel_jm_initComponents_0(this)
    class(CreateIconImagesJPanel), target :: this
    class(GroupLayout), pointer :: j_layout
    class(JObject), pointer :: jtemp11
    class(JObject), pointer :: jtemp12
    class(JObject), pointer :: jtemp13
    class(JObject), pointer :: jtemp14
    class(JObject), pointer :: jtemp15
    class(JObject), pointer :: jtemp16
    class(JObject), pointer :: jtemp17
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_aboveJButton => JButton_jnew_0()
        call this%f_aboveJButton%jm_setText_1('Process')
        call this%f_aboveJButton%jm_addActionListener_1(ActionListener_jnew_0())
        j_layout => GroupLayout_jnew_1(this)
        call this%jm_setLayout_1(j_layout)
        associate (jstatic_N75711 => GroupLayout_jstatic_Alignment())
        jtemp13 => j_layout%jm_createSequentialGroup_0()
        jtemp12 => jtemp13%jm_addComponent_1(this%f_aboveJButton)
        jtemp11 => j_layout%jm_createParallelGroup_1(jstatic_N75711%f_LEADING)
        call j_layout%jm_setHorizontalGroup_1(jtemp11%jm_addGroup_1(jtemp12%jm_addGap_3(0, 335, Short_jstatic_MAX_VALUE())))
        end associate
        associate (jstatic_N75858 => GroupLayout_jstatic_Alignment())
        jtemp17 => j_layout%jm_createSequentialGroup_0()
        jtemp16 => jtemp17%jm_addContainerGap_0()
        jtemp15 => jtemp16%jm_addComponent_1(this%f_aboveJButton)
        jtemp14 => j_layout%jm_createParallelGroup_1(jstatic_N75858%f_LEADING)
        call j_layout%jm_setVerticalGroup_1(jtemp14%jm_addGroup_1(jtemp15%jm_addContainerGap_2(286, Short_jstatic_MAX_VALUE())))
        end associate
  end subroutine

  recursive subroutine CreateIconImagesJPanel_jm_aboveJButtonActionPerformed_1(this, j_evt)
    class(CreateIconImagesJPanel), target :: this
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
end module CreateIconImagesJPanel_m

