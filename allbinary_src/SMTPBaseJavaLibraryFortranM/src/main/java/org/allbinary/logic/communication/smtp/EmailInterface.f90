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
! package org.allbinary.logic.communication.smtp
module EmailInterface_m
  use JR_m
  use DomNodeInterface_m
  use DomDocumentMappingInterface_m
  implicit none

  type, extends(DomNodeInterface) :: EmailInterface
  contains
    procedure :: jm_getDebugInfo_0 => EmailInterface_jm_getDebugInfo_0
    procedure :: jm_getMimeMessage_0 => EmailInterface_jm_getMimeMessage_0
    procedure :: jm_log_0 => EmailInterface_jm_log_0
  end type


contains

  function EmailInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(EmailInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (EmailInterface)
      jresult => object
    end select
  end function

  function EmailInterface_jnew_0() result(this)
    class(EmailInterface), pointer :: this
    allocate(this)
    this%jclass = 'EmailInterface'
  end function

  recursive function EmailInterface_jm_getDebugInfo_0(this) result(jresult)
    class(EmailInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: EmailInterface.getDebugInfo'
  end function

  recursive function EmailInterface_jm_getMimeMessage_0(this) result(jresult)
    class(EmailInterface), target :: this
    class(MimeMessage), pointer :: jresult
    error stop 'AbstractMethodError: EmailInterface.getMimeMessage'
  end function

  recursive function EmailInterface_jm_log_0(this) result(jresult)
    class(EmailInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: EmailInterface.log'
  end function
end module EmailInterface_m

