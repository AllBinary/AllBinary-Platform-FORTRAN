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
module EmailData_m
  use JR_m
  implicit none

  type, extends(JObject) :: EmailData
  end type

  character(len=:), allocatable, save :: EmailData_jcell_SERVER
  logical, save :: EmailData_jset_SERVER = .false.
  character(len=:), allocatable, save :: EmailData_jcell_NAME
  logical, save :: EmailData_jset_NAME = .false.
  character(len=:), allocatable, save :: EmailData_jcell_FROM
  logical, save :: EmailData_jset_FROM = .false.
  character(len=:), allocatable, save :: EmailData_jcell_TO
  logical, save :: EmailData_jset_TO = .false.
  character(len=:), allocatable, save :: EmailData_jcell_CC
  logical, save :: EmailData_jset_CC = .false.
  character(len=:), allocatable, save :: EmailData_jcell_BCC
  logical, save :: EmailData_jset_BCC = .false.
  character(len=:), allocatable, save :: EmailData_jcell_SUBJECT
  logical, save :: EmailData_jset_SUBJECT = .false.
  character(len=:), allocatable, save :: EmailData_jcell_CONTENT
  logical, save :: EmailData_jset_CONTENT = .false.

contains

  function EmailData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(EmailData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (EmailData)
      jresult => object
    end select
  end function

  function EmailData_jstatic_SERVER() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EmailData_jset_SERVER) then
      EmailData_jset_SERVER = .true.
      EmailData_jcell_SERVER = 'EMAIL_SERVER'
    end if
    jresult = EmailData_jcell_SERVER
  end function

  subroutine EmailData_jsetstatic_SERVER(jvalue)
    character(len=*), intent(in) :: jvalue
    EmailData_jset_SERVER = .true.
    EmailData_jcell_SERVER = jvalue
  end subroutine

  function EmailData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EmailData_jset_NAME) then
      EmailData_jset_NAME = .true.
      EmailData_jcell_NAME = 'EMAIL_NAME'
    end if
    jresult = EmailData_jcell_NAME
  end function

  subroutine EmailData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    EmailData_jset_NAME = .true.
    EmailData_jcell_NAME = jvalue
  end subroutine

  function EmailData_jstatic_FROM() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EmailData_jset_FROM) then
      EmailData_jset_FROM = .true.
      EmailData_jcell_FROM = 'EMAIL_FROM'
    end if
    jresult = EmailData_jcell_FROM
  end function

  subroutine EmailData_jsetstatic_FROM(jvalue)
    character(len=*), intent(in) :: jvalue
    EmailData_jset_FROM = .true.
    EmailData_jcell_FROM = jvalue
  end subroutine

  function EmailData_jstatic_TO() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EmailData_jset_TO) then
      EmailData_jset_TO = .true.
      EmailData_jcell_TO = 'EMAIL_TO'
    end if
    jresult = EmailData_jcell_TO
  end function

  subroutine EmailData_jsetstatic_TO(jvalue)
    character(len=*), intent(in) :: jvalue
    EmailData_jset_TO = .true.
    EmailData_jcell_TO = jvalue
  end subroutine

  function EmailData_jstatic_CC() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EmailData_jset_CC) then
      EmailData_jset_CC = .true.
      EmailData_jcell_CC = 'EMAIL_CC'
    end if
    jresult = EmailData_jcell_CC
  end function

  subroutine EmailData_jsetstatic_CC(jvalue)
    character(len=*), intent(in) :: jvalue
    EmailData_jset_CC = .true.
    EmailData_jcell_CC = jvalue
  end subroutine

  function EmailData_jstatic_BCC() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EmailData_jset_BCC) then
      EmailData_jset_BCC = .true.
      EmailData_jcell_BCC = 'EMAIL_BCC'
    end if
    jresult = EmailData_jcell_BCC
  end function

  subroutine EmailData_jsetstatic_BCC(jvalue)
    character(len=*), intent(in) :: jvalue
    EmailData_jset_BCC = .true.
    EmailData_jcell_BCC = jvalue
  end subroutine

  function EmailData_jstatic_SUBJECT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EmailData_jset_SUBJECT) then
      EmailData_jset_SUBJECT = .true.
      EmailData_jcell_SUBJECT = 'EMAIL_SUBJECT'
    end if
    jresult = EmailData_jcell_SUBJECT
  end function

  subroutine EmailData_jsetstatic_SUBJECT(jvalue)
    character(len=*), intent(in) :: jvalue
    EmailData_jset_SUBJECT = .true.
    EmailData_jcell_SUBJECT = jvalue
  end subroutine

  function EmailData_jstatic_CONTENT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EmailData_jset_CONTENT) then
      EmailData_jset_CONTENT = .true.
      EmailData_jcell_CONTENT = 'EMAIL_CONTENT'
    end if
    jresult = EmailData_jcell_CONTENT
  end function

  subroutine EmailData_jsetstatic_CONTENT(jvalue)
    character(len=*), intent(in) :: jvalue
    EmailData_jset_CONTENT = .true.
    EmailData_jcell_CONTENT = jvalue
  end subroutine

  recursive function EmailData_jnew_0() result(this)
    class(EmailData), pointer :: this
    allocate(this)
    this%jclass = 'EmailData'
        continue
  end function
end module EmailData_m

