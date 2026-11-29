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
module EmailQueueFactory_m
  use JR_m
  use BasicEmailQueue_m
  use EmailQueueInterface_m
  implicit none

  type, extends(JObject) :: EmailQueueFactory
  end type

  class(EmailQueueInterface), pointer, save :: EmailQueueFactory_jcell_emailQueueInterface => null()
  logical, save :: EmailQueueFactory_jset_emailQueueInterface = .false.

contains

  function EmailQueueFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(EmailQueueFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (EmailQueueFactory)
      jresult => object
    end select
  end function

  function EmailQueueFactory_jstatic_emailQueueInterface() result(jresult)
    class(EmailQueueInterface), pointer :: jresult
    if (.not. EmailQueueFactory_jset_emailQueueInterface) then
      EmailQueueFactory_jset_emailQueueInterface = .true.
      EmailQueueFactory_jcell_emailQueueInterface => EmailQueueInterface_jcast(BasicEmailQueue_jm_getInstance_0())
    end if
    jresult => EmailQueueFactory_jcell_emailQueueInterface
  end function

  subroutine EmailQueueFactory_jsetstatic_emailQueueInterface(jvalue)
    class(EmailQueueInterface), target, optional :: jvalue
    EmailQueueFactory_jset_emailQueueInterface = .true.
    if (present(jvalue)) then
      EmailQueueFactory_jcell_emailQueueInterface => jvalue
    else
      EmailQueueFactory_jcell_emailQueueInterface => null()
    end if
  end subroutine

  recursive function EmailQueueFactory_jnew_0() result(this)
    class(EmailQueueFactory), pointer :: this
    allocate(this)
    this%jclass = 'EmailQueueFactory'
        continue
  end function

  recursive function EmailQueueFactory_jm_getInstance_0() result(jresult)
    class(EmailQueueInterface), pointer :: jresult
        jresult => EmailQueueFactory_jstatic_emailQueueInterface()
        return
  end function
end module EmailQueueFactory_m

