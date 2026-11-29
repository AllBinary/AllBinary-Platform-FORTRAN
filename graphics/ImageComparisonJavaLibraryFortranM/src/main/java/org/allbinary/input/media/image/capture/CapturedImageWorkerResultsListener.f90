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
module CapturedImageWorkerResultsListener_m
  use JR_m
  use BasicEventListenerInterface_m
  use CapturedImageWorkerResultsEvent_m
  implicit none

  type, extends(BasicEventListenerInterface) :: CapturedImageWorkerResultsListener
  contains
    procedure :: jm_onCaptureEvent_1 => CapturedImageWorkerResultsListener_jm_onCaptureEvent_1
  end type


contains

  function CapturedImageWorkerResultsListener_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CapturedImageWorkerResultsListener), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CapturedImageWorkerResultsListener)
      jresult => object
    end select
  end function

  function CapturedImageWorkerResultsListener_jnew_0() result(this)
    class(CapturedImageWorkerResultsListener), pointer :: this
    allocate(this)
    this%jclass = 'CapturedImageWorkerResultsListener'
  end function

  recursive subroutine CapturedImageWorkerResultsListener_jm_onCaptureEvent_1(this, j_capturedimageworkerresultsevent)
    class(CapturedImageWorkerResultsListener), target :: this
    class(CapturedImageWorkerResultsEvent), target, optional :: j_capturedimageworkerresultsevent
    error stop 'AbstractMethodError: CapturedImageWorkerResultsListener.onCaptureEvent'
  end subroutine
end module CapturedImageWorkerResultsListener_m

