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
! package org.allbinary.media.image
module ImageArrayRotationUtil_m
  use JR_m
  use BufferedImage_m
  use IOException_m
  use LogUtil_m
  use CommonStrings_m
  use Integer_m
  use ImageJ2SERotationUtil_m
  use ImageProcessorInput_m
  use ImageProcessedVisitor_m
  implicit none

  type, extends(JObject) :: ImageArrayRotationUtil
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    character(len=:), allocatable :: f_TOTAL_ANGLE
  contains
    procedure :: jm_process_3 => ImageArrayRotationUtil_jm_process_3
  end type

  class(ImageArrayRotationUtil), pointer, save :: ImageArrayRotationUtil_jcell_instance => null()
  logical, save :: ImageArrayRotationUtil_jset_instance = .false.

contains

  function ImageArrayRotationUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageArrayRotationUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageArrayRotationUtil)
      jresult => object
    end select
  end function

  function ImageArrayRotationUtil_jstatic_instance() result(jresult)
    class(ImageArrayRotationUtil), pointer :: jresult
    if (.not. ImageArrayRotationUtil_jset_instance) then
      ImageArrayRotationUtil_jset_instance = .true.
      ImageArrayRotationUtil_jcell_instance => ImageArrayRotationUtil_jnew_0()
    end if
    jresult => ImageArrayRotationUtil_jcell_instance
  end function

  subroutine ImageArrayRotationUtil_jsetstatic_instance(jvalue)
    class(ImageArrayRotationUtil), target, optional :: jvalue
    ImageArrayRotationUtil_jset_instance = .true.
    if (present(jvalue)) then
      ImageArrayRotationUtil_jcell_instance => jvalue
    else
      ImageArrayRotationUtil_jcell_instance => null()
    end if
  end subroutine

  function ImageArrayRotationUtil_jnew_0() result(this)
    class(ImageArrayRotationUtil), pointer :: this
    allocate(this)
    this%jclass = 'ImageArrayRotationUtil'
    this%f_TOTAL_ANGLE = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_TOTAL_ANGLE = 'totalAngle: '
  end function

  recursive function ImageArrayRotationUtil_jm_getInstance_0() result(jresult)
    class(ImageArrayRotationUtil), pointer :: jresult
        jresult => ImageArrayRotationUtil_jstatic_instance()
        return
  end function

  recursive subroutine ImageArrayRotationUtil_jm_process_3(this, j_imageProcessorInput, j_input, j_visitor)
    class(ImageArrayRotationUtil), target :: this
    class(ImageProcessorInput), target, optional :: j_imageProcessorInput
    character(len=*), intent(in) :: j_input
    class(ImageProcessedVisitor), target, optional :: j_visitor
    integer(4) :: j_totalAngle
    class(BufferedImage), pointer :: j_generatedBufferedImage
    type(JRef), allocatable :: j_bufferedImageArray(:)
    integer(4) :: j_index
    class(ImageJ2SERotationUtil), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue
        if (JR_strEquals(j_input, this%f_commonStrings%f_UP)) then
            j_totalAngle = JR_intString((-90))
        else if (JR_strEquals(j_input, this%f_commonStrings%f_DOWN)) then
            j_totalAngle = JR_intString(90)
        else
            j_totalAngle = Integer_jm_parseInt_1(j_input)
        end if
        continue
        j_bufferedImageArray = j_imageProcessorInput%jm_getBufferedImageArray_0()
        j_index = 0
        do while ((j_index < size(j_bufferedImageArray, 1)))
            call this%f_logUtil%jm_putF_3((this%f_TOTAL_ANGLE // JR_toString(j_totalAngle)), this, this%f_commonStrings%f_RUN)
            jtemp1 => ImageJ2SERotationUtil_jm_getInstance_0()
            j_generatedBufferedImage => jtemp1%jm_getRotatedImage_2(BufferedImage_jcast(j_bufferedImageArray((j_index) + 1)%v), int(j_totalAngle, 4))
            call j_visitor%jm_visit_3(j_generatedBufferedImage, j_input, j_index)
            j_index = j_index + 1
        end do
  end subroutine
end module ImageArrayRotationUtil_m

