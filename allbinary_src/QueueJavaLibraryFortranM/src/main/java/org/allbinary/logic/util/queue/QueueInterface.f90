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
! package org.allbinary.logic.util.queue
module QueueInterface_m
  use JR_m
  implicit none

  type, extends(JObject) :: QueueInterface
  contains
    procedure :: jm_offer_1 => QueueInterface_jm_offer_1
    procedure :: jm_remove_1 => QueueInterface_jm_remove_1
    procedure :: jm_remove_0 => QueueInterface_jm_remove_0
  end type


contains

  function QueueInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(QueueInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (QueueInterface)
      jresult => object
    end select
  end function

  function QueueInterface_jnew_0() result(this)
    class(QueueInterface), pointer :: this
    allocate(this)
    this%jclass = 'QueueInterface'
  end function

  recursive function QueueInterface_jm_offer_1(this, j_anyType) result(jresult)
    class(QueueInterface), target :: this
    class(JObject), target, optional :: j_anyType
    logical :: jresult
    error stop 'AbstractMethodError: QueueInterface.offer'
  end function

  recursive subroutine QueueInterface_jm_remove_1(this, j_anyType)
    class(QueueInterface), target :: this
    class(JObject), target, optional :: j_anyType
    error stop 'AbstractMethodError: QueueInterface.remove'
  end subroutine

  recursive function QueueInterface_jm_remove_0(this) result(jresult)
    class(QueueInterface), target :: this
    class(JObject), pointer :: jresult
    error stop 'AbstractMethodError: QueueInterface.remove'
  end function
end module QueueInterface_m

