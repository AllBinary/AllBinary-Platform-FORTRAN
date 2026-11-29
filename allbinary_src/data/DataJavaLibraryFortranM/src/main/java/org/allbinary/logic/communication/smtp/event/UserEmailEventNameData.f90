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
module UserEmailEventNameData_m
  use JR_m
  use HashMap_m
  use OrderHistoryData_m
  use StdUtil_m
  implicit none

  type, extends(JObject) :: UserEmailEventNameData
    integer(4) :: f_eventNameId = 0
    character(len=:), allocatable :: f_eventHandlerName
  contains
    procedure :: jm_initNextId_0 => UserEmailEventNameData_jm_initNextId_0
    procedure :: jm_isEvent_1 => UserEmailEventNameData_jm_isEvent_1
    procedure :: jm_toString_0 => UserEmailEventNameData_jm_toString_0
  end type

  class(HashMap), pointer, save :: UserEmailEventNameData_jcell_userNameEvenNameHashMap => null()
  logical, save :: UserEmailEventNameData_jset_userNameEvenNameHashMap = .false.
  integer(4), save :: UserEmailEventNameData_jcell_nextId
  logical, save :: UserEmailEventNameData_jset_nextId = .false.
  class(UserEmailEventNameData), pointer, save :: UserEmailEventNameData_jcell_INSTALLER => null()
  logical, save :: UserEmailEventNameData_jset_INSTALLER = .false.
  class(UserEmailEventNameData), pointer, save :: UserEmailEventNameData_jcell_EXCEPTION => null()
  logical, save :: UserEmailEventNameData_jset_EXCEPTION = .false.
  class(UserEmailEventNameData), pointer, save :: UserEmailEventNameData_jcell_LOGGEDEXCEPTION => null()
  logical, save :: UserEmailEventNameData_jset_LOGGEDEXCEPTION = .false.
  class(UserEmailEventNameData), pointer, save :: UserEmailEventNameData_jcell_ERROR => null()
  logical, save :: UserEmailEventNameData_jset_ERROR = .false.
  class(UserEmailEventNameData), pointer, save :: UserEmailEventNameData_jcell_OUTOFMEMORY => null()
  logical, save :: UserEmailEventNameData_jset_OUTOFMEMORY = .false.
  class(UserEmailEventNameData), pointer, save :: UserEmailEventNameData_jcell_ADMINGENERATINGSTATICPAGES => null()
  logical, save :: UserEmailEventNameData_jset_ADMINGENERATINGSTATICPAGES = .false.
  class(UserEmailEventNameData), pointer, save :: UserEmailEventNameData_jcell_STOREERROROCCURRED => null()
  logical, save :: UserEmailEventNameData_jset_STOREERROROCCURRED = .false.
  class(UserEmailEventNameData), pointer, save :: UserEmailEventNameData_jcell_STOREOUTOFMEMORY => null()
  logical, save :: UserEmailEventNameData_jset_STOREOUTOFMEMORY = .false.
  class(UserEmailEventNameData), pointer, save :: UserEmailEventNameData_jcell_STORECREATED => null()
  logical, save :: UserEmailEventNameData_jset_STORECREATED = .false.
  class(UserEmailEventNameData), pointer, save :: UserEmailEventNameData_jcell_STOREOPENED => null()
  logical, save :: UserEmailEventNameData_jset_STOREOPENED = .false.
  class(UserEmailEventNameData), pointer, save :: UserEmailEventNameData_jcell_STORECLOSED => null()
  logical, save :: UserEmailEventNameData_jset_STORECLOSED = .false.
  class(UserEmailEventNameData), pointer, save :: UserEmailEventNameData_jcell_STOREGENERATINGSTATICPAGES => null()
  logical, save :: UserEmailEventNameData_jset_STOREGENERATINGSTATICPAGES = .false.
  class(UserEmailEventNameData), pointer, save :: UserEmailEventNameData_jcell_PRODUCTISOUT => null()
  logical, save :: UserEmailEventNameData_jset_PRODUCTISOUT = .false.
  class(UserEmailEventNameData), pointer, save :: UserEmailEventNameData_jcell_PRODUCTISAVAILABLE => null()
  logical, save :: UserEmailEventNameData_jset_PRODUCTISAVAILABLE = .false.
  class(UserEmailEventNameData), pointer, save :: UserEmailEventNameData_jcell_PRODUCTISOLD => null()
  logical, save :: UserEmailEventNameData_jset_PRODUCTISOLD = .false.
  class(UserEmailEventNameData), pointer, save :: UserEmailEventNameData_jcell_PRODUCTISONSALE => null()
  logical, save :: UserEmailEventNameData_jset_PRODUCTISONSALE = .false.
  class(UserEmailEventNameData), pointer, save :: UserEmailEventNameData_jcell_PRODUCTSALEISOVER => null()
  logical, save :: UserEmailEventNameData_jset_PRODUCTSALEISOVER = .false.
  class(UserEmailEventNameData), pointer, save :: UserEmailEventNameData_jcell_ORDERPREPROCESSING => null()
  logical, save :: UserEmailEventNameData_jset_ORDERPREPROCESSING = .false.
  class(UserEmailEventNameData), pointer, save :: UserEmailEventNameData_jcell_ORDERPROCESSING => null()
  logical, save :: UserEmailEventNameData_jset_ORDERPROCESSING = .false.
  class(UserEmailEventNameData), pointer, save :: UserEmailEventNameData_jcell_ORDERCANCELLED => null()
  logical, save :: UserEmailEventNameData_jset_ORDERCANCELLED = .false.
  class(UserEmailEventNameData), pointer, save :: UserEmailEventNameData_jcell_ORDERPARTIALLYSHIPPED => null()
  logical, save :: UserEmailEventNameData_jset_ORDERPARTIALLYSHIPPED = .false.
  class(UserEmailEventNameData), pointer, save :: UserEmailEventNameData_jcell_ORDERSHIPPED => null()
  logical, save :: UserEmailEventNameData_jset_ORDERSHIPPED = .false.
  class(UserEmailEventNameData), pointer, save :: UserEmailEventNameData_jcell_QUOTEREQUEST => null()
  logical, save :: UserEmailEventNameData_jset_QUOTEREQUEST = .false.
  class(UserEmailEventNameData), pointer, save :: UserEmailEventNameData_jcell_NEWPASSWORD => null()
  logical, save :: UserEmailEventNameData_jset_NEWPASSWORD = .false.

contains

  function UserEmailEventNameData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UserEmailEventNameData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UserEmailEventNameData)
      jresult => object
    end select
  end function

  function UserEmailEventNameData_jstatic_userNameEvenNameHashMap() result(jresult)
    class(HashMap), pointer :: jresult
    class(StdUtil), pointer :: jtemp1
    if (.not. UserEmailEventNameData_jset_userNameEvenNameHashMap) then
      UserEmailEventNameData_jset_userNameEvenNameHashMap = .true.
      jtemp1 => StdUtil_jm_getInstance_0()
    UserEmailEventNameData_jcell_userNameEvenNameHashMap => jtemp1%jm_createHashMap_0()
    end if
    jresult => UserEmailEventNameData_jcell_userNameEvenNameHashMap
  end function

  subroutine UserEmailEventNameData_jsetstatic_userNameEvenNameHashMap(jvalue)
    class(HashMap), target, optional :: jvalue
    UserEmailEventNameData_jset_userNameEvenNameHashMap = .true.
    if (present(jvalue)) then
      UserEmailEventNameData_jcell_userNameEvenNameHashMap => jvalue
    else
      UserEmailEventNameData_jcell_userNameEvenNameHashMap => null()
    end if
  end subroutine

  function UserEmailEventNameData_jstatic_nextId() result(jresult)
    integer(4) :: jresult
    if (.not. UserEmailEventNameData_jset_nextId) then
      UserEmailEventNameData_jset_nextId = .true.
      UserEmailEventNameData_jcell_nextId = 0
    end if
    jresult = UserEmailEventNameData_jcell_nextId
  end function

  subroutine UserEmailEventNameData_jsetstatic_nextId(jvalue)
    integer(4), value :: jvalue
    UserEmailEventNameData_jset_nextId = .true.
    UserEmailEventNameData_jcell_nextId = jvalue
  end subroutine

  function UserEmailEventNameData_jstatic_INSTALLER() result(jresult)
    class(UserEmailEventNameData), pointer :: jresult
    if (.not. UserEmailEventNameData_jset_INSTALLER) then
      UserEmailEventNameData_jset_INSTALLER = .true.
      UserEmailEventNameData_jcell_INSTALLER => UserEmailEventNameData_jnew_1('Installer')
    end if
    jresult => UserEmailEventNameData_jcell_INSTALLER
  end function

  subroutine UserEmailEventNameData_jsetstatic_INSTALLER(jvalue)
    class(UserEmailEventNameData), target, optional :: jvalue
    UserEmailEventNameData_jset_INSTALLER = .true.
    if (present(jvalue)) then
      UserEmailEventNameData_jcell_INSTALLER => jvalue
    else
      UserEmailEventNameData_jcell_INSTALLER => null()
    end if
  end subroutine

  function UserEmailEventNameData_jstatic_EXCEPTION() result(jresult)
    class(UserEmailEventNameData), pointer :: jresult
    if (.not. UserEmailEventNameData_jset_EXCEPTION) then
      UserEmailEventNameData_jset_EXCEPTION = .true.
      UserEmailEventNameData_jcell_EXCEPTION => UserEmailEventNameData_jnew_1('Exception')
    end if
    jresult => UserEmailEventNameData_jcell_EXCEPTION
  end function

  subroutine UserEmailEventNameData_jsetstatic_EXCEPTION(jvalue)
    class(UserEmailEventNameData), target, optional :: jvalue
    UserEmailEventNameData_jset_EXCEPTION = .true.
    if (present(jvalue)) then
      UserEmailEventNameData_jcell_EXCEPTION => jvalue
    else
      UserEmailEventNameData_jcell_EXCEPTION => null()
    end if
  end subroutine

  function UserEmailEventNameData_jstatic_LOGGEDEXCEPTION() result(jresult)
    class(UserEmailEventNameData), pointer :: jresult
    if (.not. UserEmailEventNameData_jset_LOGGEDEXCEPTION) then
      UserEmailEventNameData_jset_LOGGEDEXCEPTION = .true.
      UserEmailEventNameData_jcell_LOGGEDEXCEPTION => UserEmailEventNameData_jnew_1('Logged Exception')
    end if
    jresult => UserEmailEventNameData_jcell_LOGGEDEXCEPTION
  end function

  subroutine UserEmailEventNameData_jsetstatic_LOGGEDEXCEPTION(jvalue)
    class(UserEmailEventNameData), target, optional :: jvalue
    UserEmailEventNameData_jset_LOGGEDEXCEPTION = .true.
    if (present(jvalue)) then
      UserEmailEventNameData_jcell_LOGGEDEXCEPTION => jvalue
    else
      UserEmailEventNameData_jcell_LOGGEDEXCEPTION => null()
    end if
  end subroutine

  function UserEmailEventNameData_jstatic_ERROR() result(jresult)
    class(UserEmailEventNameData), pointer :: jresult
    if (.not. UserEmailEventNameData_jset_ERROR) then
      UserEmailEventNameData_jset_ERROR = .true.
      UserEmailEventNameData_jcell_ERROR => UserEmailEventNameData_jnew_1('Error')
    end if
    jresult => UserEmailEventNameData_jcell_ERROR
  end function

  subroutine UserEmailEventNameData_jsetstatic_ERROR(jvalue)
    class(UserEmailEventNameData), target, optional :: jvalue
    UserEmailEventNameData_jset_ERROR = .true.
    if (present(jvalue)) then
      UserEmailEventNameData_jcell_ERROR => jvalue
    else
      UserEmailEventNameData_jcell_ERROR => null()
    end if
  end subroutine

  function UserEmailEventNameData_jstatic_OUTOFMEMORY() result(jresult)
    class(UserEmailEventNameData), pointer :: jresult
    if (.not. UserEmailEventNameData_jset_OUTOFMEMORY) then
      UserEmailEventNameData_jset_OUTOFMEMORY = .true.
      UserEmailEventNameData_jcell_OUTOFMEMORY => UserEmailEventNameData_jnew_1('Out Of Memory Error')
    end if
    jresult => UserEmailEventNameData_jcell_OUTOFMEMORY
  end function

  subroutine UserEmailEventNameData_jsetstatic_OUTOFMEMORY(jvalue)
    class(UserEmailEventNameData), target, optional :: jvalue
    UserEmailEventNameData_jset_OUTOFMEMORY = .true.
    if (present(jvalue)) then
      UserEmailEventNameData_jcell_OUTOFMEMORY => jvalue
    else
      UserEmailEventNameData_jcell_OUTOFMEMORY => null()
    end if
  end subroutine

  function UserEmailEventNameData_jstatic_ADMINGENERATINGSTATICPAGES() result(jresult)
    class(UserEmailEventNameData), pointer :: jresult
    if (.not. UserEmailEventNameData_jset_ADMINGENERATINGSTATICPAGES) then
      UserEmailEventNameData_jset_ADMINGENERATINGSTATICPAGES = .true.
      UserEmailEventNameData_jcell_ADMINGENERATINGSTATICPAGES => UserEmailEventNameData_jnew_1('Admin Generating Static Pages')
    end if
    jresult => UserEmailEventNameData_jcell_ADMINGENERATINGSTATICPAGES
  end function

  subroutine UserEmailEventNameData_jsetstatic_ADMINGENERATINGSTATICPAGES(jvalue)
    class(UserEmailEventNameData), target, optional :: jvalue
    UserEmailEventNameData_jset_ADMINGENERATINGSTATICPAGES = .true.
    if (present(jvalue)) then
      UserEmailEventNameData_jcell_ADMINGENERATINGSTATICPAGES => jvalue
    else
      UserEmailEventNameData_jcell_ADMINGENERATINGSTATICPAGES => null()
    end if
  end subroutine

  function UserEmailEventNameData_jstatic_STOREERROROCCURRED() result(jresult)
    class(UserEmailEventNameData), pointer :: jresult
    if (.not. UserEmailEventNameData_jset_STOREERROROCCURRED) then
      UserEmailEventNameData_jset_STOREERROROCCURRED = .true.
      UserEmailEventNameData_jcell_STOREERROROCCURRED => UserEmailEventNameData_jnew_1('Store Error Occurred')
    end if
    jresult => UserEmailEventNameData_jcell_STOREERROROCCURRED
  end function

  subroutine UserEmailEventNameData_jsetstatic_STOREERROROCCURRED(jvalue)
    class(UserEmailEventNameData), target, optional :: jvalue
    UserEmailEventNameData_jset_STOREERROROCCURRED = .true.
    if (present(jvalue)) then
      UserEmailEventNameData_jcell_STOREERROROCCURRED => jvalue
    else
      UserEmailEventNameData_jcell_STOREERROROCCURRED => null()
    end if
  end subroutine

  function UserEmailEventNameData_jstatic_STOREOUTOFMEMORY() result(jresult)
    class(UserEmailEventNameData), pointer :: jresult
    if (.not. UserEmailEventNameData_jset_STOREOUTOFMEMORY) then
      UserEmailEventNameData_jset_STOREOUTOFMEMORY = .true.
      UserEmailEventNameData_jcell_STOREOUTOFMEMORY => UserEmailEventNameData_jnew_1('Store Out Of Memory Error')
    end if
    jresult => UserEmailEventNameData_jcell_STOREOUTOFMEMORY
  end function

  subroutine UserEmailEventNameData_jsetstatic_STOREOUTOFMEMORY(jvalue)
    class(UserEmailEventNameData), target, optional :: jvalue
    UserEmailEventNameData_jset_STOREOUTOFMEMORY = .true.
    if (present(jvalue)) then
      UserEmailEventNameData_jcell_STOREOUTOFMEMORY => jvalue
    else
      UserEmailEventNameData_jcell_STOREOUTOFMEMORY => null()
    end if
  end subroutine

  function UserEmailEventNameData_jstatic_STORECREATED() result(jresult)
    class(UserEmailEventNameData), pointer :: jresult
    if (.not. UserEmailEventNameData_jset_STORECREATED) then
      UserEmailEventNameData_jset_STORECREATED = .true.
      UserEmailEventNameData_jcell_STORECREATED => UserEmailEventNameData_jnew_1('Store Created')
    end if
    jresult => UserEmailEventNameData_jcell_STORECREATED
  end function

  subroutine UserEmailEventNameData_jsetstatic_STORECREATED(jvalue)
    class(UserEmailEventNameData), target, optional :: jvalue
    UserEmailEventNameData_jset_STORECREATED = .true.
    if (present(jvalue)) then
      UserEmailEventNameData_jcell_STORECREATED => jvalue
    else
      UserEmailEventNameData_jcell_STORECREATED => null()
    end if
  end subroutine

  function UserEmailEventNameData_jstatic_STOREOPENED() result(jresult)
    class(UserEmailEventNameData), pointer :: jresult
    if (.not. UserEmailEventNameData_jset_STOREOPENED) then
      UserEmailEventNameData_jset_STOREOPENED = .true.
      UserEmailEventNameData_jcell_STOREOPENED => UserEmailEventNameData_jnew_1('Store Opened')
    end if
    jresult => UserEmailEventNameData_jcell_STOREOPENED
  end function

  subroutine UserEmailEventNameData_jsetstatic_STOREOPENED(jvalue)
    class(UserEmailEventNameData), target, optional :: jvalue
    UserEmailEventNameData_jset_STOREOPENED = .true.
    if (present(jvalue)) then
      UserEmailEventNameData_jcell_STOREOPENED => jvalue
    else
      UserEmailEventNameData_jcell_STOREOPENED => null()
    end if
  end subroutine

  function UserEmailEventNameData_jstatic_STORECLOSED() result(jresult)
    class(UserEmailEventNameData), pointer :: jresult
    if (.not. UserEmailEventNameData_jset_STORECLOSED) then
      UserEmailEventNameData_jset_STORECLOSED = .true.
      UserEmailEventNameData_jcell_STORECLOSED => UserEmailEventNameData_jnew_1('Store Closed')
    end if
    jresult => UserEmailEventNameData_jcell_STORECLOSED
  end function

  subroutine UserEmailEventNameData_jsetstatic_STORECLOSED(jvalue)
    class(UserEmailEventNameData), target, optional :: jvalue
    UserEmailEventNameData_jset_STORECLOSED = .true.
    if (present(jvalue)) then
      UserEmailEventNameData_jcell_STORECLOSED => jvalue
    else
      UserEmailEventNameData_jcell_STORECLOSED => null()
    end if
  end subroutine

  function UserEmailEventNameData_jstatic_STOREGENERATINGSTATICPAGES() result(jresult)
    class(UserEmailEventNameData), pointer :: jresult
    if (.not. UserEmailEventNameData_jset_STOREGENERATINGSTATICPAGES) then
      UserEmailEventNameData_jset_STOREGENERATINGSTATICPAGES = .true.
      UserEmailEventNameData_jcell_STOREGENERATINGSTATICPAGES => UserEmailEventNameData_jnew_1('Store Generating Static Pages')
    end if
    jresult => UserEmailEventNameData_jcell_STOREGENERATINGSTATICPAGES
  end function

  subroutine UserEmailEventNameData_jsetstatic_STOREGENERATINGSTATICPAGES(jvalue)
    class(UserEmailEventNameData), target, optional :: jvalue
    UserEmailEventNameData_jset_STOREGENERATINGSTATICPAGES = .true.
    if (present(jvalue)) then
      UserEmailEventNameData_jcell_STOREGENERATINGSTATICPAGES => jvalue
    else
      UserEmailEventNameData_jcell_STOREGENERATINGSTATICPAGES => null()
    end if
  end subroutine

  function UserEmailEventNameData_jstatic_PRODUCTISOUT() result(jresult)
    class(UserEmailEventNameData), pointer :: jresult
    if (.not. UserEmailEventNameData_jset_PRODUCTISOUT) then
      UserEmailEventNameData_jset_PRODUCTISOUT = .true.
      UserEmailEventNameData_jcell_PRODUCTISOUT => UserEmailEventNameData_jnew_1('Product Is Out')
    end if
    jresult => UserEmailEventNameData_jcell_PRODUCTISOUT
  end function

  subroutine UserEmailEventNameData_jsetstatic_PRODUCTISOUT(jvalue)
    class(UserEmailEventNameData), target, optional :: jvalue
    UserEmailEventNameData_jset_PRODUCTISOUT = .true.
    if (present(jvalue)) then
      UserEmailEventNameData_jcell_PRODUCTISOUT => jvalue
    else
      UserEmailEventNameData_jcell_PRODUCTISOUT => null()
    end if
  end subroutine

  function UserEmailEventNameData_jstatic_PRODUCTISAVAILABLE() result(jresult)
    class(UserEmailEventNameData), pointer :: jresult
    if (.not. UserEmailEventNameData_jset_PRODUCTISAVAILABLE) then
      UserEmailEventNameData_jset_PRODUCTISAVAILABLE = .true.
      UserEmailEventNameData_jcell_PRODUCTISAVAILABLE => UserEmailEventNameData_jnew_1('Product Is Available')
    end if
    jresult => UserEmailEventNameData_jcell_PRODUCTISAVAILABLE
  end function

  subroutine UserEmailEventNameData_jsetstatic_PRODUCTISAVAILABLE(jvalue)
    class(UserEmailEventNameData), target, optional :: jvalue
    UserEmailEventNameData_jset_PRODUCTISAVAILABLE = .true.
    if (present(jvalue)) then
      UserEmailEventNameData_jcell_PRODUCTISAVAILABLE => jvalue
    else
      UserEmailEventNameData_jcell_PRODUCTISAVAILABLE => null()
    end if
  end subroutine

  function UserEmailEventNameData_jstatic_PRODUCTISOLD() result(jresult)
    class(UserEmailEventNameData), pointer :: jresult
    if (.not. UserEmailEventNameData_jset_PRODUCTISOLD) then
      UserEmailEventNameData_jset_PRODUCTISOLD = .true.
      UserEmailEventNameData_jcell_PRODUCTISOLD => UserEmailEventNameData_jnew_1('Product Is Old')
    end if
    jresult => UserEmailEventNameData_jcell_PRODUCTISOLD
  end function

  subroutine UserEmailEventNameData_jsetstatic_PRODUCTISOLD(jvalue)
    class(UserEmailEventNameData), target, optional :: jvalue
    UserEmailEventNameData_jset_PRODUCTISOLD = .true.
    if (present(jvalue)) then
      UserEmailEventNameData_jcell_PRODUCTISOLD => jvalue
    else
      UserEmailEventNameData_jcell_PRODUCTISOLD => null()
    end if
  end subroutine

  function UserEmailEventNameData_jstatic_PRODUCTISONSALE() result(jresult)
    class(UserEmailEventNameData), pointer :: jresult
    if (.not. UserEmailEventNameData_jset_PRODUCTISONSALE) then
      UserEmailEventNameData_jset_PRODUCTISONSALE = .true.
      UserEmailEventNameData_jcell_PRODUCTISONSALE => UserEmailEventNameData_jnew_1('Product Is On Sale')
    end if
    jresult => UserEmailEventNameData_jcell_PRODUCTISONSALE
  end function

  subroutine UserEmailEventNameData_jsetstatic_PRODUCTISONSALE(jvalue)
    class(UserEmailEventNameData), target, optional :: jvalue
    UserEmailEventNameData_jset_PRODUCTISONSALE = .true.
    if (present(jvalue)) then
      UserEmailEventNameData_jcell_PRODUCTISONSALE => jvalue
    else
      UserEmailEventNameData_jcell_PRODUCTISONSALE => null()
    end if
  end subroutine

  function UserEmailEventNameData_jstatic_PRODUCTSALEISOVER() result(jresult)
    class(UserEmailEventNameData), pointer :: jresult
    if (.not. UserEmailEventNameData_jset_PRODUCTSALEISOVER) then
      UserEmailEventNameData_jset_PRODUCTSALEISOVER = .true.
      UserEmailEventNameData_jcell_PRODUCTSALEISOVER => UserEmailEventNameData_jnew_1('Product Sale Is Over')
    end if
    jresult => UserEmailEventNameData_jcell_PRODUCTSALEISOVER
  end function

  subroutine UserEmailEventNameData_jsetstatic_PRODUCTSALEISOVER(jvalue)
    class(UserEmailEventNameData), target, optional :: jvalue
    UserEmailEventNameData_jset_PRODUCTSALEISOVER = .true.
    if (present(jvalue)) then
      UserEmailEventNameData_jcell_PRODUCTSALEISOVER => jvalue
    else
      UserEmailEventNameData_jcell_PRODUCTSALEISOVER => null()
    end if
  end subroutine

  function UserEmailEventNameData_jstatic_ORDERPREPROCESSING() result(jresult)
    class(UserEmailEventNameData), pointer :: jresult
    if (.not. UserEmailEventNameData_jset_ORDERPREPROCESSING) then
      UserEmailEventNameData_jset_ORDERPREPROCESSING = .true.
      UserEmailEventNameData_jcell_ORDERPREPROCESSING => UserEmailEventNameData_jnew_1(OrderHistoryData_jstatic_PREPROCESSING())
    end if
    jresult => UserEmailEventNameData_jcell_ORDERPREPROCESSING
  end function

  subroutine UserEmailEventNameData_jsetstatic_ORDERPREPROCESSING(jvalue)
    class(UserEmailEventNameData), target, optional :: jvalue
    UserEmailEventNameData_jset_ORDERPREPROCESSING = .true.
    if (present(jvalue)) then
      UserEmailEventNameData_jcell_ORDERPREPROCESSING => jvalue
    else
      UserEmailEventNameData_jcell_ORDERPREPROCESSING => null()
    end if
  end subroutine

  function UserEmailEventNameData_jstatic_ORDERPROCESSING() result(jresult)
    class(UserEmailEventNameData), pointer :: jresult
    if (.not. UserEmailEventNameData_jset_ORDERPROCESSING) then
      UserEmailEventNameData_jset_ORDERPROCESSING = .true.
      UserEmailEventNameData_jcell_ORDERPROCESSING => UserEmailEventNameData_jnew_1(OrderHistoryData_jstatic_PROCESSING())
    end if
    jresult => UserEmailEventNameData_jcell_ORDERPROCESSING
  end function

  subroutine UserEmailEventNameData_jsetstatic_ORDERPROCESSING(jvalue)
    class(UserEmailEventNameData), target, optional :: jvalue
    UserEmailEventNameData_jset_ORDERPROCESSING = .true.
    if (present(jvalue)) then
      UserEmailEventNameData_jcell_ORDERPROCESSING => jvalue
    else
      UserEmailEventNameData_jcell_ORDERPROCESSING => null()
    end if
  end subroutine

  function UserEmailEventNameData_jstatic_ORDERCANCELLED() result(jresult)
    class(UserEmailEventNameData), pointer :: jresult
    if (.not. UserEmailEventNameData_jset_ORDERCANCELLED) then
      UserEmailEventNameData_jset_ORDERCANCELLED = .true.
      UserEmailEventNameData_jcell_ORDERCANCELLED => UserEmailEventNameData_jnew_1(OrderHistoryData_jstatic_CANCELLED())
    end if
    jresult => UserEmailEventNameData_jcell_ORDERCANCELLED
  end function

  subroutine UserEmailEventNameData_jsetstatic_ORDERCANCELLED(jvalue)
    class(UserEmailEventNameData), target, optional :: jvalue
    UserEmailEventNameData_jset_ORDERCANCELLED = .true.
    if (present(jvalue)) then
      UserEmailEventNameData_jcell_ORDERCANCELLED => jvalue
    else
      UserEmailEventNameData_jcell_ORDERCANCELLED => null()
    end if
  end subroutine

  function UserEmailEventNameData_jstatic_ORDERPARTIALLYSHIPPED() result(jresult)
    class(UserEmailEventNameData), pointer :: jresult
    if (.not. UserEmailEventNameData_jset_ORDERPARTIALLYSHIPPED) then
      UserEmailEventNameData_jset_ORDERPARTIALLYSHIPPED = .true.
      UserEmailEventNameData_jcell_ORDERPARTIALLYSHIPPED => UserEmailEventNameData_jnew_1(OrderHistoryData_jstatic_PARTIALLYSHIPPED())
    end if
    jresult => UserEmailEventNameData_jcell_ORDERPARTIALLYSHIPPED
  end function

  subroutine UserEmailEventNameData_jsetstatic_ORDERPARTIALLYSHIPPED(jvalue)
    class(UserEmailEventNameData), target, optional :: jvalue
    UserEmailEventNameData_jset_ORDERPARTIALLYSHIPPED = .true.
    if (present(jvalue)) then
      UserEmailEventNameData_jcell_ORDERPARTIALLYSHIPPED => jvalue
    else
      UserEmailEventNameData_jcell_ORDERPARTIALLYSHIPPED => null()
    end if
  end subroutine

  function UserEmailEventNameData_jstatic_ORDERSHIPPED() result(jresult)
    class(UserEmailEventNameData), pointer :: jresult
    if (.not. UserEmailEventNameData_jset_ORDERSHIPPED) then
      UserEmailEventNameData_jset_ORDERSHIPPED = .true.
      UserEmailEventNameData_jcell_ORDERSHIPPED => UserEmailEventNameData_jnew_1(OrderHistoryData_jstatic_SHIPPED())
    end if
    jresult => UserEmailEventNameData_jcell_ORDERSHIPPED
  end function

  subroutine UserEmailEventNameData_jsetstatic_ORDERSHIPPED(jvalue)
    class(UserEmailEventNameData), target, optional :: jvalue
    UserEmailEventNameData_jset_ORDERSHIPPED = .true.
    if (present(jvalue)) then
      UserEmailEventNameData_jcell_ORDERSHIPPED => jvalue
    else
      UserEmailEventNameData_jcell_ORDERSHIPPED => null()
    end if
  end subroutine

  function UserEmailEventNameData_jstatic_QUOTEREQUEST() result(jresult)
    class(UserEmailEventNameData), pointer :: jresult
    if (.not. UserEmailEventNameData_jset_QUOTEREQUEST) then
      UserEmailEventNameData_jset_QUOTEREQUEST = .true.
      UserEmailEventNameData_jcell_QUOTEREQUEST => UserEmailEventNameData_jnew_1('Quote Request')
    end if
    jresult => UserEmailEventNameData_jcell_QUOTEREQUEST
  end function

  subroutine UserEmailEventNameData_jsetstatic_QUOTEREQUEST(jvalue)
    class(UserEmailEventNameData), target, optional :: jvalue
    UserEmailEventNameData_jset_QUOTEREQUEST = .true.
    if (present(jvalue)) then
      UserEmailEventNameData_jcell_QUOTEREQUEST => jvalue
    else
      UserEmailEventNameData_jcell_QUOTEREQUEST => null()
    end if
  end subroutine

  function UserEmailEventNameData_jstatic_NEWPASSWORD() result(jresult)
    class(UserEmailEventNameData), pointer :: jresult
    if (.not. UserEmailEventNameData_jset_NEWPASSWORD) then
      UserEmailEventNameData_jset_NEWPASSWORD = .true.
      UserEmailEventNameData_jcell_NEWPASSWORD => UserEmailEventNameData_jnew_1('New Password')
    end if
    jresult => UserEmailEventNameData_jcell_NEWPASSWORD
  end function

  subroutine UserEmailEventNameData_jsetstatic_NEWPASSWORD(jvalue)
    class(UserEmailEventNameData), target, optional :: jvalue
    UserEmailEventNameData_jset_NEWPASSWORD = .true.
    if (present(jvalue)) then
      UserEmailEventNameData_jcell_NEWPASSWORD => jvalue
    else
      UserEmailEventNameData_jcell_NEWPASSWORD => null()
    end if
  end subroutine

  recursive function UserEmailEventNameData_jnew_1(j_eventHandlerName) result(this)
    character(len=*), intent(in) :: j_eventHandlerName
    class(UserEmailEventNameData), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'UserEmailEventNameData'
    this%f_eventHandlerName = ''
    
    
        this%f_eventHandlerName = j_eventHandlerName
        call this%jm_initNextId_0()
        associate (jstaticref1 => UserEmailEventNameData_jstatic_userNameEvenNameHashMap())
        jdiscardRef => jstaticref1%jm_put_2(this%f_eventHandlerName, this)
        end associate
  end function

  recursive subroutine UserEmailEventNameData_jm_initNextId_0(this)
    class(UserEmailEventNameData), target :: this
        this%f_eventNameId = UserEmailEventNameData_jstatic_nextId()
        call UserEmailEventNameData_jsetstatic_nextId(UserEmailEventNameData_jstatic_nextId() + 1)
  end subroutine

  recursive function UserEmailEventNameData_jm_isEvent_1(this, j_userEmailEventNameString) result(jresult)
    class(UserEmailEventNameData), target :: this
    character(len=*), intent(in) :: j_userEmailEventNameString
    logical :: jresult
        associate (jstaticref2 => UserEmailEventNameData_jstatic_userNameEvenNameHashMap())
        jresult = jstaticref2%jm_containsKey_1(j_userEmailEventNameString)
        end associate
        return
  end function

  recursive function UserEmailEventNameData_jm_getInstance_1(j_userEmailEventNameString) result(jresult)
    character(len=*), intent(in) :: j_userEmailEventNameString
    class(UserEmailEventNameData), pointer :: jresult
    class(UserEmailEventNameData), pointer :: j_userEmailEventNameData
        associate (jstaticref3 => UserEmailEventNameData_jstatic_userNameEvenNameHashMap())
        j_userEmailEventNameData => UserEmailEventNameData_jcast(jstaticref3%jm_get_1(j_userEmailEventNameString))
        end associate
        if ((.not. associated(j_userEmailEventNameData))) then
            error stop JR_toString(JR_newJObject('Exception'))
        else
            jresult => j_userEmailEventNameData
            return
        end if
  end function

  recursive function UserEmailEventNameData_jm_toString_0(this) result(jresult)
    class(UserEmailEventNameData), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_eventHandlerName
        return
  end function
end module UserEmailEventNameData_m

