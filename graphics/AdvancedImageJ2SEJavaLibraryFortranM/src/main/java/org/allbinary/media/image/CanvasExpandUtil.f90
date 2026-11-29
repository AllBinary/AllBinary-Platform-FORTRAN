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
module CanvasExpandUtil_m
  use JR_m
  use BufferedImage_m
  use LogUtil_m
  use StringUtil_m
  use ImageUtil_m
  use ImageProcessorInput_m
  use ImageProcessedVisitor_m
  implicit none

  type, extends(JObject) :: CanvasExpandUtil
    class(LogUtil), pointer :: f_logUtil => null()
    class(StringUtil), pointer :: f_stringUtil => null()
  contains
    procedure :: jm_process_4 => CanvasExpandUtil_jm_process_4
  end type

  class(CanvasExpandUtil), pointer, save :: CanvasExpandUtil_jcell_instance => null()
  logical, save :: CanvasExpandUtil_jset_instance = .false.

contains

  function CanvasExpandUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CanvasExpandUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CanvasExpandUtil)
      jresult => object
    end select
  end function

  function CanvasExpandUtil_jstatic_instance() result(jresult)
    class(CanvasExpandUtil), pointer :: jresult
    if (.not. CanvasExpandUtil_jset_instance) then
      CanvasExpandUtil_jset_instance = .true.
      CanvasExpandUtil_jcell_instance => CanvasExpandUtil_jnew_0()
    end if
    jresult => CanvasExpandUtil_jcell_instance
  end function

  subroutine CanvasExpandUtil_jsetstatic_instance(jvalue)
    class(CanvasExpandUtil), target, optional :: jvalue
    CanvasExpandUtil_jset_instance = .true.
    if (present(jvalue)) then
      CanvasExpandUtil_jcell_instance => jvalue
    else
      CanvasExpandUtil_jcell_instance => null()
    end if
  end subroutine

  function CanvasExpandUtil_jnew_0() result(this)
    class(CanvasExpandUtil), pointer :: this
    allocate(this)
    this%jclass = 'CanvasExpandUtil'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_stringUtil => StringUtil_jm_getInstance_0()
  end function

  recursive function CanvasExpandUtil_jm_getInstance_0() result(jresult)
    class(CanvasExpandUtil), pointer :: jresult
        jresult => CanvasExpandUtil_jstatic_instance()
        return
  end function

  recursive subroutine CanvasExpandUtil_jm_process_4(this, j_imageProcessorInput, j_increaseX, j_increaseY, j_visitor)
    class(CanvasExpandUtil), target :: this
    class(ImageProcessorInput), target, optional :: j_imageProcessorInput
    integer(4), value :: j_increaseX
    integer(4), value :: j_increaseY
    class(ImageProcessedVisitor), target, optional :: j_visitor
    class(ImageUtil), pointer :: j_imageUtil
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
        j_imageUtil => ImageUtil_jm_getInstance_0()
        j_bufferedImageArray = j_imageProcessorInput%jm_getBufferedImageArray_0()
        j_subBufferedImageArray = JR_newRefArray(size(j_bufferedImageArray, 1))
        j_size = size(j_bufferedImageArray, 1)
        continue
        j_index = 0
        do while ((j_index < j_size))
            j_bufferedImage => BufferedImage_jcast(j_bufferedImageArray((j_index) + 1)%v)
            j_subBufferedImageArray((j_index) + 1)%v => j_imageUtil%jm_createBufferedImage_4(j_bufferedImage, (j_bufferedImage%jm_getWidth_0() + j_increaseX), (j_bufferedImage%jm_getHeight_0() + j_increaseY), .false.)
            call j_visitor%jm_visit_3(BufferedImage_jcast(j_subBufferedImageArray((j_index) + 1)%v), this%f_stringUtil%f_EMPTY_STRING, j_index)
            j_index = j_index + 1
        end do
  end subroutine
end module CanvasExpandUtil_m

