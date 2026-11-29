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
module InitDb_m
  use JR_m
  use DbConnectionInfo_m
  use LicensingException_m
  use Boolean_m
  implicit none

  type, extends(JObject) :: InitDb
    class(JObject), pointer :: f_anyType => null()
    character(len=:), allocatable :: f_METHOD_CALL_GET_HOST_NAME
    character(len=:), allocatable :: f_METHOD_CALL_ADD_USERS
    character(len=:), allocatable :: f_METHOD_CALL_ADD_DATABASES
    character(len=:), allocatable :: f_METHOD_CALL_ADD_TABLES
    character(len=:), allocatable :: f_METHOD_CALL_TEMP_MAIN_PATH
    character(len=:), allocatable :: f_METHOD_CALL_MAIN_PATH
  contains
    procedure :: jm_setHelper_1 => InitDb_jm_setHelper_1
    procedure :: jm_getHelper_0 => InitDb_jm_getHelper_0
    procedure :: jm_getHostName_0 => InitDb_jm_getHostName_0
    procedure :: jm_addUsers_0 => InitDb_jm_addUsers_0
    procedure :: jm_addDatabases_0 => InitDb_jm_addDatabases_0
    procedure :: jm_addTables_0 => InitDb_jm_addTables_0
    procedure :: jm_useTemporaryMainPath_0 => InitDb_jm_useTemporaryMainPath_0
    procedure :: jm_useNormalMainPath_0 => InitDb_jm_useNormalMainPath_0
  end type


contains

  function InitDb_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InitDb), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InitDb)
      jresult => object
    end select
  end function

  recursive function InitDb_jnew_0() result(this)
    class(InitDb), pointer :: this
    allocate(this)
    this%jclass = 'InitDb'
    this%f_METHOD_CALL_GET_HOST_NAME = ''
    this%f_METHOD_CALL_ADD_USERS = ''
    this%f_METHOD_CALL_ADD_DATABASES = ''
    this%f_METHOD_CALL_ADD_TABLES = ''
    this%f_METHOD_CALL_TEMP_MAIN_PATH = ''
    this%f_METHOD_CALL_MAIN_PATH = ''
    
    this%f_METHOD_CALL_GET_HOST_NAME = 'getHostName'
    this%f_METHOD_CALL_ADD_USERS = 'addUsers'
    this%f_METHOD_CALL_ADD_DATABASES = 'addDatabases'
    this%f_METHOD_CALL_ADD_TABLES = 'addTables'
    this%f_METHOD_CALL_TEMP_MAIN_PATH = 'useTemporaryMainPath'
    this%f_METHOD_CALL_MAIN_PATH = 'useNormalMainPath'
        continue
  end function

  recursive function InitDb_jnew_1(j_dbConnectionInfo) result(this)
    class(DbConnectionInfo), target, optional :: j_dbConnectionInfo
    class(InitDb), pointer :: this
    allocate(this)
    this%jclass = 'InitDb'
    this%f_METHOD_CALL_GET_HOST_NAME = ''
    this%f_METHOD_CALL_ADD_USERS = ''
    this%f_METHOD_CALL_ADD_DATABASES = ''
    this%f_METHOD_CALL_ADD_TABLES = ''
    this%f_METHOD_CALL_TEMP_MAIN_PATH = ''
    this%f_METHOD_CALL_MAIN_PATH = ''
    
    this%f_METHOD_CALL_GET_HOST_NAME = 'getHostName'
    this%f_METHOD_CALL_ADD_USERS = 'addUsers'
    this%f_METHOD_CALL_ADD_DATABASES = 'addDatabases'
    this%f_METHOD_CALL_ADD_TABLES = 'addTables'
    this%f_METHOD_CALL_TEMP_MAIN_PATH = 'useTemporaryMainPath'
    this%f_METHOD_CALL_MAIN_PATH = 'useNormalMainPath'
        continue
  end function

  recursive subroutine InitDb_jm_setHelper_1(this, j_anyType)
    class(InitDb), target :: this
    class(JObject), target, optional :: j_anyType
        this%f_anyType => j_anyType
  end subroutine

  recursive function InitDb_jm_getHelper_0(this) result(jresult)
    class(InitDb), target :: this
    class(JObject), pointer :: jresult
        jresult => this%f_anyType
        return
  end function

  recursive function InitDb_jm_getHostName_0(this) result(jresult)
    class(InitDb), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_dynamicClass
    class(Method), pointer :: j_method
    character(len=:), allocatable :: j_result
        continue ! try
            j_dynamicClass = JR_className(this%f_anyType)
            j_method => j_dynamicClass%jm_getMethod_2(this%f_METHOD_CALL_GET_HOST_NAME, null())
            j_result = JR_toString(j_method%jm_invoke_2(this%f_anyType, null()))
            jresult = j_result
            return
  end function

  recursive function InitDb_jm_addUsers_0(this) result(jresult)
    class(InitDb), target :: this
    logical :: jresult
    character(len=:), allocatable :: j_dynamicClass
    class(Method), pointer :: j_method
    logical :: j_result
        continue ! try
            j_dynamicClass = JR_className(this%f_anyType)
            j_method => j_dynamicClass%jm_getMethod_2(this%f_METHOD_CALL_ADD_USERS, null())
            j_result = JR_unboxBoolean(j_method%jm_invoke_2(this%f_anyType, null()))
            jresult = j_result
            return
  end function

  recursive function InitDb_jm_addDatabases_0(this) result(jresult)
    class(InitDb), target :: this
    logical :: jresult
    character(len=:), allocatable :: j_dynamicClass
    class(Method), pointer :: j_method
    logical :: j_result
        continue ! try
            j_dynamicClass = JR_className(this%f_anyType)
            j_method => j_dynamicClass%jm_getMethod_2(this%f_METHOD_CALL_ADD_DATABASES, null())
            j_result = JR_unboxBoolean(j_method%jm_invoke_2(this%f_anyType, null()))
            jresult = j_result
            return
  end function

  recursive function InitDb_jm_addTables_0(this) result(jresult)
    class(InitDb), target :: this
    logical :: jresult
    character(len=:), allocatable :: j_dynamicClass
    class(Method), pointer :: j_method
    logical :: j_result
        continue ! try
            j_dynamicClass = JR_className(this%f_anyType)
            j_method => j_dynamicClass%jm_getMethod_2(this%f_METHOD_CALL_ADD_TABLES, null())
            j_result = JR_unboxBoolean(j_method%jm_invoke_2(this%f_anyType, null()))
            jresult = j_result
            return
  end function

  recursive function InitDb_jm_useTemporaryMainPath_0(this) result(jresult)
    class(InitDb), target :: this
    logical :: jresult
    character(len=:), allocatable :: j_dynamicClass
    class(Method), pointer :: j_method
    logical :: j_result
        continue ! try
            j_dynamicClass = JR_className(this%f_anyType)
            j_method => j_dynamicClass%jm_getMethod_2(this%f_METHOD_CALL_TEMP_MAIN_PATH, null())
            j_result = JR_unboxBoolean(j_method%jm_invoke_2(this%f_anyType, null()))
            jresult = j_result
            return
  end function

  recursive function InitDb_jm_useNormalMainPath_0(this) result(jresult)
    class(InitDb), target :: this
    logical :: jresult
    character(len=:), allocatable :: j_dynamicClass
    class(Method), pointer :: j_method
    logical :: j_result
        continue ! try
            j_dynamicClass = JR_className(this%f_anyType)
            j_method => j_dynamicClass%jm_getMethod_2(this%f_METHOD_CALL_MAIN_PATH, null())
            j_result = JR_unboxBoolean(j_method%jm_invoke_2(this%f_anyType, null()))
            jresult = j_result
            return
  end function
end module InitDb_m

