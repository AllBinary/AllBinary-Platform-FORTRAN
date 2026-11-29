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
! package org.allbinary.media.graphics.geography.map
module TrackListenerInterface_m
  use JR_m
  use AllBinaryLayer_m
  implicit none

  type, extends(JObject) :: TrackListenerInterface
  contains
    procedure :: jm_finished_1 => TrackListenerInterface_jm_finished_1
  end type


contains

  function TrackListenerInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TrackListenerInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TrackListenerInterface)
      jresult => object
    end select
  end function

  function TrackListenerInterface_jnew_0() result(this)
    class(TrackListenerInterface), pointer :: this
    allocate(this)
    this%jclass = 'TrackListenerInterface'
  end function

  recursive subroutine TrackListenerInterface_jm_finished_1(this, j_layerInterface)
    class(TrackListenerInterface), target :: this
    class(AllBinaryLayer), target, optional :: j_layerInterface
    error stop 'AbstractMethodError: TrackListenerInterface.finished'
  end subroutine
end module TrackListenerInterface_m

