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
! package org.allbinary.business.user
module UserData_m
  use JR_m
  implicit none

  type, extends(JObject) :: UserData
  end type

  integer(4), save :: UserData_jcell_MAXLEN
  logical, save :: UserData_jset_MAXLEN = .false.
  character(len=:), allocatable, save :: UserData_jcell_NAME
  logical, save :: UserData_jset_NAME = .false.
  character(len=:), allocatable, save :: UserData_jcell_USERNAME
  logical, save :: UserData_jset_USERNAME = .false.
  character(len=:), allocatable, save :: UserData_jcell_PASSWORD
  logical, save :: UserData_jset_PASSWORD = .false.
  character(len=:), allocatable, save :: UserData_jcell_PREFIXNAME
  logical, save :: UserData_jset_PREFIXNAME = .false.
  character(len=:), allocatable, save :: UserData_jcell_FIRSTNAME
  logical, save :: UserData_jset_FIRSTNAME = .false.
  character(len=:), allocatable, save :: UserData_jcell_LASTNAME
  logical, save :: UserData_jset_LASTNAME = .false.
  character(len=:), allocatable, save :: UserData_jcell_MIDDLENAME
  logical, save :: UserData_jset_MIDDLENAME = .false.
  character(len=:), allocatable, save :: UserData_jcell_SUFFIXNAME
  logical, save :: UserData_jset_SUFFIXNAME = .false.
  character(len=:), allocatable, save :: UserData_jcell_COMPANY
  logical, save :: UserData_jset_COMPANY = .false.
  character(len=:), allocatable, save :: UserData_jcell_POSITIONATCOMPANY
  logical, save :: UserData_jset_POSITIONATCOMPANY = .false.
  character(len=:), allocatable, save :: UserData_jcell_MAINEMAIL
  logical, save :: UserData_jset_MAINEMAIL = .false.
  character(len=:), allocatable, save :: UserData_jcell_SECONDARYEMAIL
  logical, save :: UserData_jset_SECONDARYEMAIL = .false.
  character(len=:), allocatable, save :: UserData_jcell_HOMEPHONE
  logical, save :: UserData_jset_HOMEPHONE = .false.
  character(len=:), allocatable, save :: UserData_jcell_CELLPHONE
  logical, save :: UserData_jset_CELLPHONE = .false.
  character(len=:), allocatable, save :: UserData_jcell_WORKPHONE
  logical, save :: UserData_jset_WORKPHONE = .false.
  character(len=:), allocatable, save :: UserData_jcell_OTHERCONTACT
  logical, save :: UserData_jset_OTHERCONTACT = .false.
  character(len=:), allocatable, save :: UserData_jcell_ELECTRONICDEVICE
  logical, save :: UserData_jset_ELECTRONICDEVICE = .false.
  character(len=:), allocatable, save :: UserData_jcell_FAX
  logical, save :: UserData_jset_FAX = .false.
  character(len=:), allocatable, save :: UserData_jcell_SECRET
  logical, save :: UserData_jset_SECRET = .false.
  character(len=:), allocatable, save :: UserData_jcell_PERMISSIONS
  logical, save :: UserData_jset_PERMISSIONS = .false.
  character(len=:), allocatable, save :: UserData_jcell_CONFIGURATION
  logical, save :: UserData_jset_CONFIGURATION = .false.

contains

  function UserData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UserData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UserData)
      jresult => object
    end select
  end function

  function UserData_jstatic_MAXLEN() result(jresult)
    integer(4) :: jresult
    if (.not. UserData_jset_MAXLEN) then
      UserData_jset_MAXLEN = .true.
      UserData_jcell_MAXLEN = 250
    end if
    jresult = UserData_jcell_MAXLEN
  end function

  subroutine UserData_jsetstatic_MAXLEN(jvalue)
    integer(4), value :: jvalue
    UserData_jset_MAXLEN = .true.
    UserData_jcell_MAXLEN = jvalue
  end subroutine

  function UserData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. UserData_jset_NAME) then
      UserData_jset_NAME = .true.
      UserData_jcell_NAME = 'USER_NAME'
    end if
    jresult = UserData_jcell_NAME
  end function

  subroutine UserData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    UserData_jset_NAME = .true.
    UserData_jcell_NAME = jvalue
  end subroutine

  function UserData_jstatic_USERNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. UserData_jset_USERNAME) then
      UserData_jset_USERNAME = .true.
      UserData_jcell_USERNAME = 'CUSTOMER_USER_NAME'
    end if
    jresult = UserData_jcell_USERNAME
  end function

  subroutine UserData_jsetstatic_USERNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    UserData_jset_USERNAME = .true.
    UserData_jcell_USERNAME = jvalue
  end subroutine

  function UserData_jstatic_PASSWORD() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. UserData_jset_PASSWORD) then
      UserData_jset_PASSWORD = .true.
      UserData_jcell_PASSWORD = 'CUSTOMER_PASSWORD'
    end if
    jresult = UserData_jcell_PASSWORD
  end function

  subroutine UserData_jsetstatic_PASSWORD(jvalue)
    character(len=*), intent(in) :: jvalue
    UserData_jset_PASSWORD = .true.
    UserData_jcell_PASSWORD = jvalue
  end subroutine

  function UserData_jstatic_PREFIXNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. UserData_jset_PREFIXNAME) then
      UserData_jset_PREFIXNAME = .true.
      UserData_jcell_PREFIXNAME = 'CUSTOMER_PREFIX_NAME'
    end if
    jresult = UserData_jcell_PREFIXNAME
  end function

  subroutine UserData_jsetstatic_PREFIXNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    UserData_jset_PREFIXNAME = .true.
    UserData_jcell_PREFIXNAME = jvalue
  end subroutine

  function UserData_jstatic_FIRSTNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. UserData_jset_FIRSTNAME) then
      UserData_jset_FIRSTNAME = .true.
      UserData_jcell_FIRSTNAME = 'CUSTOMER_FIRST_NAME'
    end if
    jresult = UserData_jcell_FIRSTNAME
  end function

  subroutine UserData_jsetstatic_FIRSTNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    UserData_jset_FIRSTNAME = .true.
    UserData_jcell_FIRSTNAME = jvalue
  end subroutine

  function UserData_jstatic_LASTNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. UserData_jset_LASTNAME) then
      UserData_jset_LASTNAME = .true.
      UserData_jcell_LASTNAME = 'CUSTOMER_LAST_NAME'
    end if
    jresult = UserData_jcell_LASTNAME
  end function

  subroutine UserData_jsetstatic_LASTNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    UserData_jset_LASTNAME = .true.
    UserData_jcell_LASTNAME = jvalue
  end subroutine

  function UserData_jstatic_MIDDLENAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. UserData_jset_MIDDLENAME) then
      UserData_jset_MIDDLENAME = .true.
      UserData_jcell_MIDDLENAME = 'CUSTOMER_MIDDLE_NAME'
    end if
    jresult = UserData_jcell_MIDDLENAME
  end function

  subroutine UserData_jsetstatic_MIDDLENAME(jvalue)
    character(len=*), intent(in) :: jvalue
    UserData_jset_MIDDLENAME = .true.
    UserData_jcell_MIDDLENAME = jvalue
  end subroutine

  function UserData_jstatic_SUFFIXNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. UserData_jset_SUFFIXNAME) then
      UserData_jset_SUFFIXNAME = .true.
      UserData_jcell_SUFFIXNAME = 'CUSTOMER_SUFFIX_NAME'
    end if
    jresult = UserData_jcell_SUFFIXNAME
  end function

  subroutine UserData_jsetstatic_SUFFIXNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    UserData_jset_SUFFIXNAME = .true.
    UserData_jcell_SUFFIXNAME = jvalue
  end subroutine

  function UserData_jstatic_COMPANY() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. UserData_jset_COMPANY) then
      UserData_jset_COMPANY = .true.
      UserData_jcell_COMPANY = 'CUSTOMER_COMPANY'
    end if
    jresult = UserData_jcell_COMPANY
  end function

  subroutine UserData_jsetstatic_COMPANY(jvalue)
    character(len=*), intent(in) :: jvalue
    UserData_jset_COMPANY = .true.
    UserData_jcell_COMPANY = jvalue
  end subroutine

  function UserData_jstatic_POSITIONATCOMPANY() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. UserData_jset_POSITIONATCOMPANY) then
      UserData_jset_POSITIONATCOMPANY = .true.
      UserData_jcell_POSITIONATCOMPANY = 'CUSTOMER_POSITION_AT_COMPANY'
    end if
    jresult = UserData_jcell_POSITIONATCOMPANY
  end function

  subroutine UserData_jsetstatic_POSITIONATCOMPANY(jvalue)
    character(len=*), intent(in) :: jvalue
    UserData_jset_POSITIONATCOMPANY = .true.
    UserData_jcell_POSITIONATCOMPANY = jvalue
  end subroutine

  function UserData_jstatic_MAINEMAIL() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. UserData_jset_MAINEMAIL) then
      UserData_jset_MAINEMAIL = .true.
      UserData_jcell_MAINEMAIL = 'CUSTOMER_MAIN_EMAIL'
    end if
    jresult = UserData_jcell_MAINEMAIL
  end function

  subroutine UserData_jsetstatic_MAINEMAIL(jvalue)
    character(len=*), intent(in) :: jvalue
    UserData_jset_MAINEMAIL = .true.
    UserData_jcell_MAINEMAIL = jvalue
  end subroutine

  function UserData_jstatic_SECONDARYEMAIL() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. UserData_jset_SECONDARYEMAIL) then
      UserData_jset_SECONDARYEMAIL = .true.
      UserData_jcell_SECONDARYEMAIL = 'CUSTOMER_SECONDARY_EMAIL'
    end if
    jresult = UserData_jcell_SECONDARYEMAIL
  end function

  subroutine UserData_jsetstatic_SECONDARYEMAIL(jvalue)
    character(len=*), intent(in) :: jvalue
    UserData_jset_SECONDARYEMAIL = .true.
    UserData_jcell_SECONDARYEMAIL = jvalue
  end subroutine

  function UserData_jstatic_HOMEPHONE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. UserData_jset_HOMEPHONE) then
      UserData_jset_HOMEPHONE = .true.
      UserData_jcell_HOMEPHONE = 'CUSTOMER_HOME_PHONE'
    end if
    jresult = UserData_jcell_HOMEPHONE
  end function

  subroutine UserData_jsetstatic_HOMEPHONE(jvalue)
    character(len=*), intent(in) :: jvalue
    UserData_jset_HOMEPHONE = .true.
    UserData_jcell_HOMEPHONE = jvalue
  end subroutine

  function UserData_jstatic_CELLPHONE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. UserData_jset_CELLPHONE) then
      UserData_jset_CELLPHONE = .true.
      UserData_jcell_CELLPHONE = 'CUSTOMER_CELL_PHONE'
    end if
    jresult = UserData_jcell_CELLPHONE
  end function

  subroutine UserData_jsetstatic_CELLPHONE(jvalue)
    character(len=*), intent(in) :: jvalue
    UserData_jset_CELLPHONE = .true.
    UserData_jcell_CELLPHONE = jvalue
  end subroutine

  function UserData_jstatic_WORKPHONE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. UserData_jset_WORKPHONE) then
      UserData_jset_WORKPHONE = .true.
      UserData_jcell_WORKPHONE = 'CUSTOMER_WORK_PHONE'
    end if
    jresult = UserData_jcell_WORKPHONE
  end function

  subroutine UserData_jsetstatic_WORKPHONE(jvalue)
    character(len=*), intent(in) :: jvalue
    UserData_jset_WORKPHONE = .true.
    UserData_jcell_WORKPHONE = jvalue
  end subroutine

  function UserData_jstatic_OTHERCONTACT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. UserData_jset_OTHERCONTACT) then
      UserData_jset_OTHERCONTACT = .true.
      UserData_jcell_OTHERCONTACT = 'CUSTOMER_OTHER_CONTACT'
    end if
    jresult = UserData_jcell_OTHERCONTACT
  end function

  subroutine UserData_jsetstatic_OTHERCONTACT(jvalue)
    character(len=*), intent(in) :: jvalue
    UserData_jset_OTHERCONTACT = .true.
    UserData_jcell_OTHERCONTACT = jvalue
  end subroutine

  function UserData_jstatic_ELECTRONICDEVICE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. UserData_jset_ELECTRONICDEVICE) then
      UserData_jset_ELECTRONICDEVICE = .true.
      UserData_jcell_ELECTRONICDEVICE = 'CUSTOMER_ELECTRONIC_DEVICE'
    end if
    jresult = UserData_jcell_ELECTRONICDEVICE
  end function

  subroutine UserData_jsetstatic_ELECTRONICDEVICE(jvalue)
    character(len=*), intent(in) :: jvalue
    UserData_jset_ELECTRONICDEVICE = .true.
    UserData_jcell_ELECTRONICDEVICE = jvalue
  end subroutine

  function UserData_jstatic_FAX() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. UserData_jset_FAX) then
      UserData_jset_FAX = .true.
      UserData_jcell_FAX = 'CUSTOMER_FAX'
    end if
    jresult = UserData_jcell_FAX
  end function

  subroutine UserData_jsetstatic_FAX(jvalue)
    character(len=*), intent(in) :: jvalue
    UserData_jset_FAX = .true.
    UserData_jcell_FAX = jvalue
  end subroutine

  function UserData_jstatic_SECRET() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. UserData_jset_SECRET) then
      UserData_jset_SECRET = .true.
      UserData_jcell_SECRET = 'CUSTOMER_SECRET'
    end if
    jresult = UserData_jcell_SECRET
  end function

  subroutine UserData_jsetstatic_SECRET(jvalue)
    character(len=*), intent(in) :: jvalue
    UserData_jset_SECRET = .true.
    UserData_jcell_SECRET = jvalue
  end subroutine

  function UserData_jstatic_PERMISSIONS() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. UserData_jset_PERMISSIONS) then
      UserData_jset_PERMISSIONS = .true.
      UserData_jcell_PERMISSIONS = 'CUSTOMER_PERMISSIONS'
    end if
    jresult = UserData_jcell_PERMISSIONS
  end function

  subroutine UserData_jsetstatic_PERMISSIONS(jvalue)
    character(len=*), intent(in) :: jvalue
    UserData_jset_PERMISSIONS = .true.
    UserData_jcell_PERMISSIONS = jvalue
  end subroutine

  function UserData_jstatic_CONFIGURATION() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. UserData_jset_CONFIGURATION) then
      UserData_jset_CONFIGURATION = .true.
      UserData_jcell_CONFIGURATION = 'CUSTOMER_CONFIGURATION'
    end if
    jresult = UserData_jcell_CONFIGURATION
  end function

  subroutine UserData_jsetstatic_CONFIGURATION(jvalue)
    character(len=*), intent(in) :: jvalue
    UserData_jset_CONFIGURATION = .true.
    UserData_jcell_CONFIGURATION = jvalue
  end subroutine

  recursive function UserData_jnew_0() result(this)
    class(UserData), pointer :: this
    allocate(this)
    this%jclass = 'UserData'
        continue
  end function
end module UserData_m

