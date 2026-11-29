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
module CaptureWorkerInterface_m
  use JR_m
  use BasicEventHandlerInterface_m
  use RunnableInterface_m
  implicit none

  type, extends(RunnableInterface) :: CaptureWorkerInterface
  end type


contains

  function CaptureWorkerInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CaptureWorkerInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CaptureWorkerInterface)
      jresult => object
    end select
  end function

  function CaptureWorkerInterface_jnew_0() result(this)
    class(CaptureWorkerInterface), pointer :: this
    allocate(this)
    this%jclass = 'CaptureWorkerInterface'
  end function
end module CaptureWorkerInterface_m

