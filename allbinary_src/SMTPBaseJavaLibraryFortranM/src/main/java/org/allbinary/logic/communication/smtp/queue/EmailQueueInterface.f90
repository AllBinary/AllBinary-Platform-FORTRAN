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
! package org.allbinary.logic.communication.smtp.queue
module EmailQueueInterface_m
  use JR_m
  use EmailInterface_m
  implicit none

  type, extends(JObject) :: EmailQueueInterface
  contains
    procedure :: jm_offer_1 => EmailQueueInterface_jm_offer_1
    procedure :: jm_remove_0 => EmailQueueInterface_jm_remove_0
  end type


contains

  function EmailQueueInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(EmailQueueInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (EmailQueueInterface)
      jresult => object
    end select
  end function

  function EmailQueueInterface_jnew_0() result(this)
    class(EmailQueueInterface), pointer :: this
    allocate(this)
    this%jclass = 'EmailQueueInterface'
  end function

  recursive function EmailQueueInterface_jm_offer_1(this, j_emailInterface) result(jresult)
    class(EmailQueueInterface), target :: this
    class(EmailInterface), target, optional :: j_emailInterface
    logical :: jresult
    error stop 'AbstractMethodError: EmailQueueInterface.offer'
  end function

  recursive function EmailQueueInterface_jm_remove_0(this) result(jresult)
    class(EmailQueueInterface), target :: this
    class(EmailInterface), pointer :: jresult
    error stop 'AbstractMethodError: EmailQueueInterface.remove'
  end function
end module EmailQueueInterface_m

