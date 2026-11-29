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
module CanvasTrimUtil_m
  use JR_m
  use BufferedImage_m
  use IOException_m
  use LogUtil_m
  use StringUtil_m
  use ImageProcessorInput_m
  use ImageProcessedVisitor_m
  implicit none

  type, extends(JObject) :: CanvasTrimUtil
    class(LogUtil), pointer :: f_logUtil => null()
    class(StringUtil), pointer :: f_stringUtil => null()
  contains
    procedure :: jm_process_6 => CanvasTrimUtil_jm_process_6
  end type

  class(CanvasTrimUtil), pointer, save :: CanvasTrimUtil_jcell_instance => null()
  logical, save :: CanvasTrimUtil_jset_instance = .false.

contains

  function CanvasTrimUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CanvasTrimUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CanvasTrimUtil)
      jresult => object
    end select
  end function

  function CanvasTrimUtil_jstatic_instance() result(jresult)
    class(CanvasTrimUtil), pointer :: jresult
    if (.not. CanvasTrimUtil_jset_instance) then
      CanvasTrimUtil_jset_instance = .true.
      CanvasTrimUtil_jcell_instance => CanvasTrimUtil_jnew_0()
    end if
    jresult => CanvasTrimUtil_jcell_instance
  end function

  subroutine CanvasTrimUtil_jsetstatic_instance(jvalue)
    class(CanvasTrimUtil), target, optional :: jvalue
    CanvasTrimUtil_jset_instance = .true.
    if (present(jvalue)) then
      CanvasTrimUtil_jcell_instance => jvalue
    else
      CanvasTrimUtil_jcell_instance => null()
    end if
  end subroutine

  function CanvasTrimUtil_jnew_0() result(this)
    class(CanvasTrimUtil), pointer :: this
    allocate(this)
    this%jclass = 'CanvasTrimUtil'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_stringUtil => StringUtil_jm_getInstance_0()
  end function

  recursive function CanvasTrimUtil_jm_getInstance_0() result(jresult)
    class(CanvasTrimUtil), pointer :: jresult
        jresult => CanvasTrimUtil_jstatic_instance()
        return
  end function

  recursive subroutine CanvasTrimUtil_jm_process_6(this, j_imageProcessorInput, j_cutCanvasFromLeftReduction, j_cutCanvasFromTopReduction, j_cutCanvasFromRightReduction, j_cutCanvasFromBottomReduction, j_visitor)
    class(CanvasTrimUtil), target :: this
    class(ImageProcessorInput), target, optional :: j_imageProcessorInput
    integer(4), value :: j_cutCanvasFromLeftReduction
    integer(4), value :: j_cutCanvasFromTopReduction
    integer(4), value :: j_cutCanvasFromRightReduction
    integer(4), value :: j_cutCanvasFromBottomReduction
    class(ImageProcessedVisitor), target, optional :: j_visitor
    type(JRef), allocatable :: j_bufferedImageArray(:)
    type(JRef), allocatable :: j_subBufferedImageArray(:)
    integer(4) :: j_size
    class(BufferedImage), pointer :: j_bufferedImage
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_bufferedImageArray = j_imageProcessorInput%jm_getBufferedImageArray_0()
        j_subBufferedImageArray = JR_newRefArray(size(j_bufferedImageArray, 1))
        j_size = size(j_bufferedImageArray, 1)
        continue
        j_index = 0
        do while ((j_index < j_size))
            j_bufferedImage => BufferedImage_jcast(j_bufferedImageArray((j_index) + 1)%v)
            j_subBufferedImageArray((j_index) + 1)%v => j_bufferedImage%jm_getSubimage_4(j_cutCanvasFromLeftReduction, j_cutCanvasFromTopReduction, ((j_bufferedImage%jm_getWidth_0() - j_cutCanvasFromLeftReduction) - j_cutCanvasFromRightReduction), ((j_bufferedImage%jm_getHeight_0() - j_cutCanvasFromTopReduction) - j_cutCanvasFromBottomReduction))
            call j_visitor%jm_visit_3(BufferedImage_jcast(j_subBufferedImageArray((j_index) + 1)%v), this%f_stringUtil%f_EMPTY_STRING, j_index)
            j_index = j_index + 1
        end do
  end subroutine
end module CanvasTrimUtil_m

