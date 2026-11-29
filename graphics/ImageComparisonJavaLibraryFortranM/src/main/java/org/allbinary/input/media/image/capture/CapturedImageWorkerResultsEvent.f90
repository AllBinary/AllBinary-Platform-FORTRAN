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
! package org.allbinary.input.media.image.capture
module CapturedImageWorkerResultsEvent_m
  use JR_m
  use BufferedImage_m
  use AllBinaryEventObject_m
  use Long_m
  implicit none

  type, extends(AllBinaryEventObject) :: CapturedImageWorkerResultsEvent
    integer(8) :: f_frame = 0_8
    class(BufferedImage), pointer :: f_bufferedImage => null()
  contains
    procedure :: jm_getBufferedImage_0 => CapturedImageWorkerResultsEvent_jm_getBufferedImage_0
    procedure :: jm_setBufferedImage_1 => CapturedImageWorkerResultsEvent_jm_setBufferedImage_1
    procedure :: jm_getFrame_0 => CapturedImageWorkerResultsEvent_jm_getFrame_0
  end type


contains

  function CapturedImageWorkerResultsEvent_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CapturedImageWorkerResultsEvent), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CapturedImageWorkerResultsEvent)
      jresult => object
    end select
  end function

  recursive function CapturedImageWorkerResultsEvent_jnew_3(j_anyType, j_frame, j_bufferedImage) result(this)
    class(JObject), target, optional :: j_anyType
    integer(8), value :: j_frame
    class(BufferedImage), target, optional :: j_bufferedImage
    class(CapturedImageWorkerResultsEvent), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'CapturedImageWorkerResultsEvent'
    
    
        continue ! super()
        this%f_frame = j_frame
        call this%jm_setBufferedImage_1(j_bufferedImage)
  end function

  recursive function CapturedImageWorkerResultsEvent_jm_getBufferedImage_0(this) result(jresult)
    class(CapturedImageWorkerResultsEvent), target :: this
    class(BufferedImage), pointer :: jresult
        jresult => this%f_bufferedImage
        return
  end function

  recursive subroutine CapturedImageWorkerResultsEvent_jm_setBufferedImage_1(this, j_bufferedImage)
    class(CapturedImageWorkerResultsEvent), target :: this
    class(BufferedImage), target, optional :: j_bufferedImage
        this%f_bufferedImage => j_bufferedImage
  end subroutine

  recursive function CapturedImageWorkerResultsEvent_jm_getFrame_0(this) result(jresult)
    class(CapturedImageWorkerResultsEvent), target :: this
    integer(8) :: jresult
        jresult = this%f_frame
        return
  end function
end module CapturedImageWorkerResultsEvent_m

