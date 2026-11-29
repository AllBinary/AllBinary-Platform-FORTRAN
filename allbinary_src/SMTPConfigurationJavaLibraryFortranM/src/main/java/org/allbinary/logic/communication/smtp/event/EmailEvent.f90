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
! package org.allbinary.logic.communication.smtp.event
module EmailEvent_m
  use JR_m
  use EventObject_m
  use EmailInfo_m
  use StringMaker_m
  use UserEmailEventNameData_m
  implicit none

  type, extends(EventObject) :: EmailEvent
    class(EmailInfo), pointer :: f_emailInfo => null()
    class(UserEmailEventNameData), pointer :: f_userEmailEventNameData => null()
    integer(4) :: f_attempts = 0
  contains
    procedure :: jm_getEmailInfo_0 => EmailEvent_jm_getEmailInfo_0
    procedure :: jm_getAttempts_0 => EmailEvent_jm_getAttempts_0
    procedure :: jm_setAttempts_1 => EmailEvent_jm_setAttempts_1
    procedure :: jm_toString_0 => EmailEvent_jm_toString_0
  end type


contains

  function EmailEvent_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(EmailEvent), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (EmailEvent)
      jresult => object
    end select
  end function

  recursive function EmailEvent_jnew_4(j_emailEventHandler, j_userEmailEventNameData, j_emailInfo, j_attempts) result(this)
    class(JObject), target, optional :: j_emailEventHandler
    class(UserEmailEventNameData), target, optional :: j_userEmailEventNameData
    class(EmailInfo), target, optional :: j_emailInfo
    integer(4), value :: j_attempts
    class(EmailEvent), pointer :: this
    allocate(this)
    this%jclass = 'EmailEvent'
    
    
    
        continue ! super()
        this%f_userEmailEventNameData => j_userEmailEventNameData
        this%f_emailInfo => j_emailInfo
  end function

  recursive function EmailEvent_jm_getEmailInfo_0(this) result(jresult)
    class(EmailEvent), target :: this
    class(EmailInfo), pointer :: jresult
        jresult => this%f_emailInfo
        return
  end function

  recursive function EmailEvent_jm_getAttempts_0(this) result(jresult)
    class(EmailEvent), target :: this
    integer(4) :: jresult
        jresult = this%f_attempts
        return
  end function

  recursive subroutine EmailEvent_jm_setAttempts_1(this, j_attempts)
    class(EmailEvent), target :: this
    integer(4), value :: j_attempts
        this%f_attempts = j_attempts
  end subroutine

  recursive function EmailEvent_jm_toString_0(this) result(jresult)
    class(EmailEvent), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(EmailInfo), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('EmailEvent Log: \n'))
        jdiscardRef => j_stringBuffer%jm_append_1('Event Name: ')
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_userEmailEventNameData%jm_toString_0())
        jtemp1 => this%jm_getEmailInfo_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp1%jm_toString_0())
        jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\nNumber of Attempts: '))
        jdiscardRef => j_stringBuffer%jm_appendint_1(this%jm_getAttempts_0())
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function
end module EmailEvent_m

