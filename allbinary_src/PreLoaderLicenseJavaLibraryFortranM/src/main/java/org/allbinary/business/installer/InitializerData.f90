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
! package org.allbinary.business.installer
module InitializerData_m
  use JR_m
  use StringMaker_m
  implicit none

  type, extends(JObject) :: InitializerData
    character(len=:), allocatable :: f_DBUSER
    character(len=:), allocatable :: f_DBPASSWORD
    character(len=:), allocatable :: f_ADMINJDBCDRIVER
    character(len=:), allocatable :: f_ADMINSCHEMA
    character(len=:), allocatable :: f_ADMINSERVER
    character(len=:), allocatable :: f_ADMINPORT
    character(len=:), allocatable :: f_CUSTOMERJDBCDRIVER
    character(len=:), allocatable :: f_CUSTOMERNAME
    character(len=:), allocatable :: f_CUSTOMERUSERNAME
    character(len=:), allocatable :: f_CUSTOMERPASSWORD
    character(len=:), allocatable :: f_CUSTOMERSCHEMA
    character(len=:), allocatable :: f_CUSTOMERSERVER
    character(len=:), allocatable :: f_CUSTOMERPORT
    character(len=:), allocatable :: f_HISTORYJDBCDRIVER
    character(len=:), allocatable :: f_HISTORYNAME
    character(len=:), allocatable :: f_HISTORYUSERNAME
    character(len=:), allocatable :: f_HISTORYPASSWORD
    character(len=:), allocatable :: f_HISTORYSCHEMA
    character(len=:), allocatable :: f_HISTORYSERVER
    character(len=:), allocatable :: f_HISTORYPORT
    character(len=:), allocatable :: f_LOGJDBCDRIVER
    character(len=:), allocatable :: f_LOGNAME
    character(len=:), allocatable :: f_LOGUSERNAME
    character(len=:), allocatable :: f_LOGPASSWORD
    character(len=:), allocatable :: f_LOGSCHEMA
    character(len=:), allocatable :: f_LOGSERVER
    character(len=:), allocatable :: f_LOGPORT
    character(len=:), allocatable :: f_INVENTORYJDBCDRIVER
    character(len=:), allocatable :: f_INVENTORYNAME
    character(len=:), allocatable :: f_INVENTORYUSERNAME
    character(len=:), allocatable :: f_INVENTORYPASSWORD
    character(len=:), allocatable :: f_INVENTORYSCHEMA
    character(len=:), allocatable :: f_INVENTORYSERVER
    character(len=:), allocatable :: f_INVENTORYPORT
    character(len=:), allocatable :: f_STATICPAGESJDBCDRIVER
    character(len=:), allocatable :: f_STATICPAGESNAME
    character(len=:), allocatable :: f_STATICPAGESUSERNAME
    character(len=:), allocatable :: f_STATICPAGESPASSWORD
    character(len=:), allocatable :: f_STATICPAGESSCHEMA
    character(len=:), allocatable :: f_STATICPAGESSERVER
    character(len=:), allocatable :: f_STATICPAGESPORT
  contains
    procedure :: jm_getJdbcDriverSolutionInfo_0 => InitializerData_jm_getJdbcDriverSolutionInfo_0
  end type

  class(InitializerData), pointer, save :: InitializerData_jcell_instance => null()
  logical, save :: InitializerData_jset_instance = .false.

contains

  function InitializerData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InitializerData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InitializerData)
      jresult => object
    end select
  end function

  function InitializerData_jstatic_instance() result(jresult)
    class(InitializerData), pointer :: jresult
    if (.not. InitializerData_jset_instance) then
      InitializerData_jset_instance = .true.
      InitializerData_jcell_instance => InitializerData_jnew_0()
    end if
    jresult => InitializerData_jcell_instance
  end function

  subroutine InitializerData_jsetstatic_instance(jvalue)
    class(InitializerData), target, optional :: jvalue
    InitializerData_jset_instance = .true.
    if (present(jvalue)) then
      InitializerData_jcell_instance => jvalue
    else
      InitializerData_jcell_instance => null()
    end if
  end subroutine

  function InitializerData_jnew_0() result(this)
    class(InitializerData), pointer :: this
    allocate(this)
    this%jclass = 'InitializerData'
    this%f_DBUSER = ''
    this%f_DBPASSWORD = ''
    this%f_ADMINJDBCDRIVER = ''
    this%f_ADMINSCHEMA = ''
    this%f_ADMINSERVER = ''
    this%f_ADMINPORT = ''
    this%f_CUSTOMERJDBCDRIVER = ''
    this%f_CUSTOMERNAME = ''
    this%f_CUSTOMERUSERNAME = ''
    this%f_CUSTOMERPASSWORD = ''
    this%f_CUSTOMERSCHEMA = ''
    this%f_CUSTOMERSERVER = ''
    this%f_CUSTOMERPORT = ''
    this%f_HISTORYJDBCDRIVER = ''
    this%f_HISTORYNAME = ''
    this%f_HISTORYUSERNAME = ''
    this%f_HISTORYPASSWORD = ''
    this%f_HISTORYSCHEMA = ''
    this%f_HISTORYSERVER = ''
    this%f_HISTORYPORT = ''
    this%f_LOGJDBCDRIVER = ''
    this%f_LOGNAME = ''
    this%f_LOGUSERNAME = ''
    this%f_LOGPASSWORD = ''
    this%f_LOGSCHEMA = ''
    this%f_LOGSERVER = ''
    this%f_LOGPORT = ''
    this%f_INVENTORYJDBCDRIVER = ''
    this%f_INVENTORYNAME = ''
    this%f_INVENTORYUSERNAME = ''
    this%f_INVENTORYPASSWORD = ''
    this%f_INVENTORYSCHEMA = ''
    this%f_INVENTORYSERVER = ''
    this%f_INVENTORYPORT = ''
    this%f_STATICPAGESJDBCDRIVER = ''
    this%f_STATICPAGESNAME = ''
    this%f_STATICPAGESUSERNAME = ''
    this%f_STATICPAGESPASSWORD = ''
    this%f_STATICPAGESSCHEMA = ''
    this%f_STATICPAGESSERVER = ''
    this%f_STATICPAGESPORT = ''
    this%f_DBUSER = 'DBUSER'
    this%f_DBPASSWORD = 'DBPASSWORD'
    this%f_ADMINJDBCDRIVER = 'ADMIN_JDBCDRIVER'
    this%f_ADMINSCHEMA = 'ADMINSCHEMA'
    this%f_ADMINSERVER = 'ADMINSERVER'
    this%f_ADMINPORT = 'ADMINPORT'
    this%f_CUSTOMERJDBCDRIVER = 'CUSTOMER_JDBCDRIVER'
    this%f_CUSTOMERNAME = 'CUSTOMERNAME'
    this%f_CUSTOMERUSERNAME = 'CUSTOMERUSERNAME'
    this%f_CUSTOMERPASSWORD = 'CUSTOMERPASSWORD'
    this%f_CUSTOMERSCHEMA = 'CUSTOMERSCHEMA'
    this%f_CUSTOMERSERVER = 'CUSTOMERSERVER'
    this%f_CUSTOMERPORT = 'CUSTOMERPORT'
    this%f_HISTORYJDBCDRIVER = 'HISTORY_JDBCDRIVER'
    this%f_HISTORYNAME = 'HISTORYNAME'
    this%f_HISTORYUSERNAME = 'HISTORYUSERNAME'
    this%f_HISTORYPASSWORD = 'HISTORYPASSWORD'
    this%f_HISTORYSCHEMA = 'HISTORYSCHEMA'
    this%f_HISTORYSERVER = 'HISTORYSERVER'
    this%f_HISTORYPORT = 'HISTORYPORT'
    this%f_LOGJDBCDRIVER = 'LOG_JDBCDRIVER'
    this%f_LOGNAME = 'LOGNAME'
    this%f_LOGUSERNAME = 'LOGUSERNAME'
    this%f_LOGPASSWORD = 'LOGPASSWORD'
    this%f_LOGSCHEMA = 'LOGSCHEMA'
    this%f_LOGSERVER = 'LOGSERVER'
    this%f_LOGPORT = 'LOGPORT'
    this%f_INVENTORYJDBCDRIVER = 'INVENTORY_JDBCDRIVER'
    this%f_INVENTORYNAME = 'INVENTORYNAME'
    this%f_INVENTORYUSERNAME = 'INVENTORYUSERNAME'
    this%f_INVENTORYPASSWORD = 'INVENTORYPASSWORD'
    this%f_INVENTORYSCHEMA = 'INVENTORYSCHEMA'
    this%f_INVENTORYSERVER = 'INVENTORYSERVER'
    this%f_INVENTORYPORT = 'INVENTORYPORT'
    this%f_STATICPAGESJDBCDRIVER = 'STATICPAGES_JDBCDRIVER'
    this%f_STATICPAGESNAME = 'STATICPAGESNAME'
    this%f_STATICPAGESUSERNAME = 'STATICPAGESUSERNAME'
    this%f_STATICPAGESPASSWORD = 'STATICPAGESPASSWORD'
    this%f_STATICPAGESSCHEMA = 'STATICPAGESSCHEMA'
    this%f_STATICPAGESSERVER = 'STATICPAGESSERVER'
    this%f_STATICPAGESPORT = 'STATICPAGESPORT'
  end function

  recursive function InitializerData_jm_getInstance_0() result(jresult)
    class(InitializerData), pointer :: jresult
        jresult => InitializerData_jstatic_instance()
        return
  end function

  recursive function InitializerData_jm_getJdbcDriverSolutionInfo_0(this) result(jresult)
    class(InitializerData), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1('The following describes the possible problems and solutions regarding the Jdbc Driver error(s):<p/>')
        jdiscardRef => j_stringBuffer%jm_append_1('1. A JDBC driver you specified is not in your classpath.<br/>')
        jdiscardRef => j_stringBuffer%jm_append_1('Solution 1: Move the JDBC driver into any directory specified in the existing classpath. <br/>')
        jdiscardRef => j_stringBuffer%jm_append_1('Solution 2: Add the directory that contains the JDBC driver to the classpath.<br/>')
        jdiscardRef => j_stringBuffer%jm_append_1('Solution 3: Add the JDBC driver to the WEB-INF/lib directory where you installed this webapp.<br/>')
        jdiscardRef => j_stringBuffer%jm_append_1('2. The JDBC driver you specified does not exit.<br/>')
        jdiscardRef => j_stringBuffer%jm_append_1('Solution: Get a JDBC driver. <br/>')
        jdiscardRef => j_stringBuffer%jm_append_1('3. The JDBC driver you specified is not valid.<br/>')
        jdiscardRef => j_stringBuffer%jm_append_1('Solution: Use a valid JDBC driver.<p/>')
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function
end module InitializerData_m

