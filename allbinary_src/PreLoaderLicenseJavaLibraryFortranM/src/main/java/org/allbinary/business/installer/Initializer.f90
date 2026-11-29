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
module Initializer_m
  use JR_m
  use HashMap_m
  use Map_m
  use Set_m
  use HistoryDbInitInfo_m
  use InventoryDbInitInfo_m
  use LogDbInitInfo_m
  use StaticPagesDbInitInfo_m
  use UserDbInitInfo_m
  use StdUtil_m
  use LogUtil_m
  use StringMaker_m
  use StringValidationUtil_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use InitializerData_m
  use Class_m
  implicit none

  type, extends(JObject) :: Initializer
    class(LogUtil), pointer :: f_logUtil => null()
    character(len=:), allocatable :: f_userJdbcDriver
    character(len=:), allocatable :: f_userName
    character(len=:), allocatable :: f_userUserName
    character(len=:), allocatable :: f_userPassword
    character(len=:), allocatable :: f_userSchema
    character(len=:), allocatable :: f_userServer
    character(len=:), allocatable :: f_userPort
    character(len=:), allocatable :: f_historyJdbcDriver
    character(len=:), allocatable :: f_historyName
    character(len=:), allocatable :: f_historyUserName
    character(len=:), allocatable :: f_historyPassword
    character(len=:), allocatable :: f_historySchema
    character(len=:), allocatable :: f_historyServer
    character(len=:), allocatable :: f_historyPort
    character(len=:), allocatable :: f_logJdbcDriver
    character(len=:), allocatable :: f_logName
    character(len=:), allocatable :: f_logUserName
    character(len=:), allocatable :: f_logPassword
    character(len=:), allocatable :: f_logSchema
    character(len=:), allocatable :: f_logServer
    character(len=:), allocatable :: f_logPort
    character(len=:), allocatable :: f_inventoryJdbcDriver
    character(len=:), allocatable :: f_inventoryName
    character(len=:), allocatable :: f_inventoryUserName
    character(len=:), allocatable :: f_inventoryPassword
    character(len=:), allocatable :: f_inventorySchema
    character(len=:), allocatable :: f_inventoryServer
    character(len=:), allocatable :: f_inventoryPort
    character(len=:), allocatable :: f_staticPagesJdbcDriver
    character(len=:), allocatable :: f_staticPagesName
    character(len=:), allocatable :: f_staticPagesUserName
    character(len=:), allocatable :: f_staticPagesPassword
    character(len=:), allocatable :: f_staticPagesSchema
    character(len=:), allocatable :: f_staticPagesServer
    character(len=:), allocatable :: f_staticPagesPort
  contains
    procedure :: jm_getFormData_1 => Initializer_jm_getFormData_1
    procedure :: jm_isJdbcDriverValid_1 => Initializer_jm_isJdbcDriverValid_1
    procedure :: jm_isValid_0 => Initializer_jm_isValid_0
    procedure :: jm_getJdbcDriverValidationInfo_1 => Initializer_jm_getJdbcDriverValidationInfo_1
    procedure :: jm_getJdbcDriverSolutionInfo_0 => Initializer_jm_getJdbcDriverSolutionInfo_0
    procedure :: jm_getInvalidInfo_0 => Initializer_jm_getInvalidInfo_0
    procedure :: jm_set_0 => Initializer_jm_set_0
  end type

  integer(4), save :: Initializer_jcell_MAXDB
  logical, save :: Initializer_jset_MAXDB = .false.
  integer(4), save :: Initializer_jcell_MAX
  logical, save :: Initializer_jset_MAX = .false.
  integer(4), save :: Initializer_jcell_MIN
  logical, save :: Initializer_jset_MIN = .false.
  integer(4), save :: Initializer_jcell_MINPASSWORD
  logical, save :: Initializer_jset_MINPASSWORD = .false.

contains

  function Initializer_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(Initializer), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (Initializer)
      jresult => object
    end select
  end function

  function Initializer_jstatic_MAXDB() result(jresult)
    integer(4) :: jresult
    if (.not. Initializer_jset_MAXDB) then
      Initializer_jset_MAXDB = .true.
      Initializer_jcell_MAXDB = 30
    end if
    jresult = Initializer_jcell_MAXDB
  end function

  subroutine Initializer_jsetstatic_MAXDB(jvalue)
    integer(4), value :: jvalue
    Initializer_jset_MAXDB = .true.
    Initializer_jcell_MAXDB = jvalue
  end subroutine

  function Initializer_jstatic_MAX() result(jresult)
    integer(4) :: jresult
    if (.not. Initializer_jset_MAX) then
      Initializer_jset_MAX = .true.
      Initializer_jcell_MAX = 16
    end if
    jresult = Initializer_jcell_MAX
  end function

  subroutine Initializer_jsetstatic_MAX(jvalue)
    integer(4), value :: jvalue
    Initializer_jset_MAX = .true.
    Initializer_jcell_MAX = jvalue
  end subroutine

  function Initializer_jstatic_MIN() result(jresult)
    integer(4) :: jresult
    if (.not. Initializer_jset_MIN) then
      Initializer_jset_MIN = .true.
      Initializer_jcell_MIN = 4
    end if
    jresult = Initializer_jcell_MIN
  end function

  subroutine Initializer_jsetstatic_MIN(jvalue)
    integer(4), value :: jvalue
    Initializer_jset_MIN = .true.
    Initializer_jcell_MIN = jvalue
  end subroutine

  function Initializer_jstatic_MINPASSWORD() result(jresult)
    integer(4) :: jresult
    if (.not. Initializer_jset_MINPASSWORD) then
      Initializer_jset_MINPASSWORD = .true.
      Initializer_jcell_MINPASSWORD = 0
    end if
    jresult = Initializer_jcell_MINPASSWORD
  end function

  subroutine Initializer_jsetstatic_MINPASSWORD(jvalue)
    integer(4), value :: jvalue
    Initializer_jset_MINPASSWORD = .true.
    Initializer_jcell_MINPASSWORD = jvalue
  end subroutine

  recursive function Initializer_jnew_1(j_map) result(this)
    class(JObject), target, optional :: j_map
    class(Initializer), pointer :: this
    class(StringMaker), pointer :: j_stringBuffer
    class(HashMap), pointer :: j_hashMap
    class(JObject), pointer :: j_keys
    type(JRef), allocatable :: j_keyArray(:)
    integer(4) :: j_size
    character(len=:), allocatable :: j_key
    type(JString), allocatable :: j_values(:)
    integer(4) :: j_index
    class(StdUtil), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'Initializer'
    this%f_userJdbcDriver = ''
    this%f_userName = ''
    this%f_userUserName = ''
    this%f_userPassword = ''
    this%f_userSchema = ''
    this%f_userServer = ''
    this%f_userPort = ''
    this%f_historyJdbcDriver = ''
    this%f_historyName = ''
    this%f_historyUserName = ''
    this%f_historyPassword = ''
    this%f_historySchema = ''
    this%f_historyServer = ''
    this%f_historyPort = ''
    this%f_logJdbcDriver = ''
    this%f_logName = ''
    this%f_logUserName = ''
    this%f_logPassword = ''
    this%f_logSchema = ''
    this%f_logServer = ''
    this%f_logPort = ''
    this%f_inventoryJdbcDriver = ''
    this%f_inventoryName = ''
    this%f_inventoryUserName = ''
    this%f_inventoryPassword = ''
    this%f_inventorySchema = ''
    this%f_inventoryServer = ''
    this%f_inventoryPort = ''
    this%f_staticPagesJdbcDriver = ''
    this%f_staticPagesName = ''
    this%f_staticPagesUserName = ''
    this%f_staticPagesPassword = ''
    this%f_staticPagesSchema = ''
    this%f_staticPagesServer = ''
    this%f_staticPagesPort = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
        j_stringBuffer => StringMaker_jnew_0()
        jtemp1 => StdUtil_jm_getInstance_0()
        j_hashMap => jtemp1%jm_createHashMap_0()
        j_keys => j_map%jm_keySet_0()
        j_keyArray = j_keys%jm_toArray_0()
        j_size = size(j_keyArray, 1)
        j_index = 0
        do while ((j_index < j_size))
            j_key = JR_toString(j_keyArray((j_index) + 1)%v)
            j_values = j_map%jm_get_1(JR_boxString(j_key))
            jdiscardRef => j_hashMap%jm_put_2(j_key, j_values((0) + 1)%v)
            jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
            jdiscardRef => j_stringBuffer%jm_append_1('key: ')
            jdiscardRef => j_stringBuffer%jm_append_1(j_key)
            jdiscardRef => j_stringBuffer%jm_append_1(' Value: ')
            jdiscardRef => j_stringBuffer%jm_append_1(j_values((0) + 1)%v)
            call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'getFormData()')
            j_index = j_index + 1
        end do
        call this%jm_getFormData_1(j_hashMap)
  end function

  recursive function Initializer_jnew_1b(j_initHashMap) result(this)
    class(HashMap), target, optional :: j_initHashMap
    class(Initializer), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'Initializer'
    this%f_userJdbcDriver = ''
    this%f_userName = ''
    this%f_userUserName = ''
    this%f_userPassword = ''
    this%f_userSchema = ''
    this%f_userServer = ''
    this%f_userPort = ''
    this%f_historyJdbcDriver = ''
    this%f_historyName = ''
    this%f_historyUserName = ''
    this%f_historyPassword = ''
    this%f_historySchema = ''
    this%f_historyServer = ''
    this%f_historyPort = ''
    this%f_logJdbcDriver = ''
    this%f_logName = ''
    this%f_logUserName = ''
    this%f_logPassword = ''
    this%f_logSchema = ''
    this%f_logServer = ''
    this%f_logPort = ''
    this%f_inventoryJdbcDriver = ''
    this%f_inventoryName = ''
    this%f_inventoryUserName = ''
    this%f_inventoryPassword = ''
    this%f_inventorySchema = ''
    this%f_inventoryServer = ''
    this%f_inventoryPort = ''
    this%f_staticPagesJdbcDriver = ''
    this%f_staticPagesName = ''
    this%f_staticPagesUserName = ''
    this%f_staticPagesPassword = ''
    this%f_staticPagesSchema = ''
    this%f_staticPagesServer = ''
    this%f_staticPagesPort = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
        call this%jm_getFormData_1(j_initHashMap)
  end function

  recursive subroutine Initializer_jm_getFormData_1(this, j_hashMap)
    class(Initializer), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(InitializerData), pointer :: j_initializerData
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_initializerData => InitializerData_jm_getInstance_0()
            this%f_userJdbcDriver = JR_toString(j_hashMap%jm_get_1(j_initializerData%f_CUSTOMERJDBCDRIVER))
            this%f_userName = JR_toString(j_hashMap%jm_get_1(j_initializerData%f_CUSTOMERNAME))
            this%f_userUserName = JR_toString(j_hashMap%jm_get_1(j_initializerData%f_CUSTOMERUSERNAME))
            this%f_userPassword = JR_toString(j_hashMap%jm_get_1(j_initializerData%f_CUSTOMERPASSWORD))
            this%f_userSchema = JR_toString(j_hashMap%jm_get_1(j_initializerData%f_CUSTOMERSCHEMA))
            this%f_userServer = JR_toString(j_hashMap%jm_get_1(j_initializerData%f_CUSTOMERSERVER))
            this%f_userPort = JR_toString(j_hashMap%jm_get_1(j_initializerData%f_CUSTOMERPORT))
            this%f_historyJdbcDriver = JR_toString(j_hashMap%jm_get_1(j_initializerData%f_HISTORYJDBCDRIVER))
            this%f_historyName = JR_toString(j_hashMap%jm_get_1(j_initializerData%f_HISTORYNAME))
            this%f_historyUserName = JR_toString(j_hashMap%jm_get_1(j_initializerData%f_HISTORYUSERNAME))
            this%f_historyPassword = JR_toString(j_hashMap%jm_get_1(j_initializerData%f_HISTORYPASSWORD))
            this%f_historySchema = JR_toString(j_hashMap%jm_get_1(j_initializerData%f_HISTORYSCHEMA))
            this%f_historyServer = JR_toString(j_hashMap%jm_get_1(j_initializerData%f_HISTORYSERVER))
            this%f_historyPort = JR_toString(j_hashMap%jm_get_1(j_initializerData%f_HISTORYPORT))
            this%f_logJdbcDriver = JR_toString(j_hashMap%jm_get_1(j_initializerData%f_LOGJDBCDRIVER))
            this%f_logName = JR_toString(j_hashMap%jm_get_1(j_initializerData%f_LOGNAME))
            this%f_logUserName = JR_toString(j_hashMap%jm_get_1(j_initializerData%f_LOGUSERNAME))
            this%f_logPassword = JR_toString(j_hashMap%jm_get_1(j_initializerData%f_LOGPASSWORD))
            this%f_logSchema = JR_toString(j_hashMap%jm_get_1(j_initializerData%f_LOGSCHEMA))
            this%f_logServer = JR_toString(j_hashMap%jm_get_1(j_initializerData%f_LOGSERVER))
            this%f_logPort = JR_toString(j_hashMap%jm_get_1(j_initializerData%f_LOGPORT))
            this%f_inventoryJdbcDriver = JR_toString(j_hashMap%jm_get_1(j_initializerData%f_INVENTORYJDBCDRIVER))
            this%f_inventoryName = JR_toString(j_hashMap%jm_get_1(j_initializerData%f_INVENTORYNAME))
            this%f_inventoryUserName = JR_toString(j_hashMap%jm_get_1(j_initializerData%f_INVENTORYUSERNAME))
            this%f_inventoryPassword = JR_toString(j_hashMap%jm_get_1(j_initializerData%f_INVENTORYPASSWORD))
            this%f_inventorySchema = JR_toString(j_hashMap%jm_get_1(j_initializerData%f_INVENTORYSCHEMA))
            this%f_inventoryServer = JR_toString(j_hashMap%jm_get_1(j_initializerData%f_INVENTORYSERVER))
            this%f_inventoryPort = JR_toString(j_hashMap%jm_get_1(j_initializerData%f_INVENTORYPORT))
            this%f_staticPagesJdbcDriver = JR_toString(j_hashMap%jm_get_1(j_initializerData%f_STATICPAGESJDBCDRIVER))
            this%f_staticPagesName = JR_toString(j_hashMap%jm_get_1(j_initializerData%f_STATICPAGESNAME))
            this%f_staticPagesUserName = JR_toString(j_hashMap%jm_get_1(j_initializerData%f_STATICPAGESUSERNAME))
            this%f_staticPagesPassword = JR_toString(j_hashMap%jm_get_1(j_initializerData%f_STATICPAGESPASSWORD))
            this%f_staticPagesSchema = JR_toString(j_hashMap%jm_get_1(j_initializerData%f_STATICPAGESSCHEMA))
            this%f_staticPagesServer = JR_toString(j_hashMap%jm_get_1(j_initializerData%f_STATICPAGESSERVER))
            this%f_staticPagesPort = JR_toString(j_hashMap%jm_get_1(j_initializerData%f_STATICPAGESPORT))
  end subroutine

  recursive function Initializer_jm_isJdbcDriverValid_1(this, j_jdbcDriverClassPathString) result(jresult)
    class(Initializer), target :: this
    character(len=*), intent(in) :: j_jdbcDriverClassPathString
    logical :: jresult
    class(CommonStrings), pointer :: j_commonStrings
    class(String), pointer :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp2 => Class_jm_forName_1(j_jdbcDriverClassPathString)
            jdiscardRef => jtemp2%jm_newInstance_0()
            jresult = .true.
            return
  end function

  recursive function Initializer_jm_isValid_0(this) result(jresult)
    class(Initializer), target :: this
    logical :: jresult
    logical :: j_isValid
    class(StringValidationUtil), pointer :: j_stringValidationUtil
        j_isValid = .true.
        if ((.not. this%jm_isJdbcDriverValid_1(this%f_userJdbcDriver))) then
            j_isValid = .false.
        end if
        j_stringValidationUtil => StringValidationUtil_jm_getInstance_0()
        if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%f_userName, Initializer_jstatic_MIN(), Initializer_jstatic_MAXDB()))) then
            j_isValid = .false.
        end if
        if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%f_userUserName, Initializer_jstatic_MIN(), Initializer_jstatic_MAX()))) then
            j_isValid = .false.
        end if
        if ((.not. j_stringValidationUtil%jm_isValidNotRequired_3(this%f_userPassword, Initializer_jstatic_MINPASSWORD(), Initializer_jstatic_MAX()))) then
            j_isValid = .false.
        end if
        if ((.not. this%jm_isJdbcDriverValid_1(this%f_historyJdbcDriver))) then
            j_isValid = .false.
        end if
        if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%f_historyName, Initializer_jstatic_MIN(), Initializer_jstatic_MAXDB()))) then
            j_isValid = .false.
        end if
        if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%f_historyUserName, Initializer_jstatic_MIN(), Initializer_jstatic_MAX()))) then
            j_isValid = .false.
        end if
        if ((.not. j_stringValidationUtil%jm_isValidNotRequired_3(this%f_historyPassword, Initializer_jstatic_MINPASSWORD(), Initializer_jstatic_MAX()))) then
            j_isValid = .false.
        end if
        if ((.not. this%jm_isJdbcDriverValid_1(this%f_logJdbcDriver))) then
            j_isValid = .false.
        end if
        if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%f_logName, Initializer_jstatic_MIN(), Initializer_jstatic_MAXDB()))) then
            j_isValid = .false.
        end if
        if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%f_logUserName, Initializer_jstatic_MIN(), Initializer_jstatic_MAX()))) then
            j_isValid = .false.
        end if
        if ((.not. j_stringValidationUtil%jm_isValidNotRequired_3(this%f_logPassword, Initializer_jstatic_MINPASSWORD(), Initializer_jstatic_MAX()))) then
            j_isValid = .false.
        end if
        if ((.not. this%jm_isJdbcDriverValid_1(this%f_inventoryJdbcDriver))) then
            j_isValid = .false.
        end if
        if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%f_inventoryName, Initializer_jstatic_MIN(), Initializer_jstatic_MAXDB()))) then
            j_isValid = .false.
        end if
        if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%f_inventoryUserName, Initializer_jstatic_MIN(), Initializer_jstatic_MAX()))) then
            j_isValid = .false.
        end if
        if ((.not. j_stringValidationUtil%jm_isValidNotRequired_3(this%f_inventoryPassword, Initializer_jstatic_MINPASSWORD(), Initializer_jstatic_MAX()))) then
            j_isValid = .false.
        end if
        if ((.not. this%jm_isJdbcDriverValid_1(this%f_staticPagesJdbcDriver))) then
            j_isValid = .false.
        end if
        if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%f_staticPagesName, Initializer_jstatic_MIN(), Initializer_jstatic_MAXDB()))) then
            j_isValid = .false.
        end if
        if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%f_staticPagesUserName, Initializer_jstatic_MIN(), Initializer_jstatic_MAX()))) then
            j_isValid = .false.
        end if
        if ((.not. j_stringValidationUtil%jm_isValidNotRequired_3(this%f_staticPagesPassword, Initializer_jstatic_MINPASSWORD(), Initializer_jstatic_MAX()))) then
            j_isValid = .false.
        end if
        jresult = j_isValid
        return
  end function

  recursive function Initializer_jm_getJdbcDriverValidationInfo_1(this, j_jdbcDriver) result(jresult)
    class(Initializer), target :: this
    character(len=*), intent(in) :: j_jdbcDriver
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
        jdiscardRef => j_stringBuffer%jm_append_1('The JDBC driver (')
        jdiscardRef => j_stringBuffer%jm_append_1(j_jdbcDriver)
        jdiscardRef => j_stringBuffer%jm_append_1(') you have provided is not valid.<br/>')
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive function Initializer_jm_getJdbcDriverSolutionInfo_0(this) result(jresult)
    class(Initializer), target :: this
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

  recursive function Initializer_jm_getInvalidInfo_0(this) result(jresult)
    class(Initializer), target :: this
    character(len=:), allocatable :: jresult
    logical :: j_isJdbcDriversValid
    class(StringMaker), pointer :: j_stringBuffer
    class(StringValidationUtil), pointer :: j_stringValidationUtil
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_isJdbcDriversValid = .true.
        j_stringBuffer => StringMaker_jnew_0()
        if ((.not. this%jm_isJdbcDriverValid_1(this%f_userJdbcDriver))) then
            j_isJdbcDriversValid = .false.
            jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getJdbcDriverValidationInfo_1(this%f_userJdbcDriver))
        end if
        j_stringValidationUtil => StringValidationUtil_jm_getInstance_0()
        if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%f_userName, Initializer_jstatic_MIN(), Initializer_jstatic_MAXDB()))) then
            jdiscardRef => j_stringBuffer%jm_append_1((((('User db name should be < ' // JR_intString(Initializer_jstatic_MAXDB())) // ' and > ') // JR_intString(Initializer_jstatic_MIN())) // ' characters in length.<br />'))
        end if
        if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%f_userUserName, Initializer_jstatic_MIN(), Initializer_jstatic_MAX()))) then
            jdiscardRef => j_stringBuffer%jm_append_1((((('User db username should be < ' // JR_intString(Initializer_jstatic_MAX())) // ' and > ') // JR_intString(Initializer_jstatic_MIN())) // ' characters in length.<br />'))
        end if
        if ((.not. j_stringValidationUtil%jm_isValidNotRequired_3(this%f_userPassword, Initializer_jstatic_MINPASSWORD(), Initializer_jstatic_MAX()))) then
            jdiscardRef => j_stringBuffer%jm_append_1((((('User DB password should be < ' // JR_intString(Initializer_jstatic_MAX())) // ' and > ') // JR_intString(Initializer_jstatic_MINPASSWORD())) // ' characters in length.<br />'))
        end if
        if ((.not. this%jm_isJdbcDriverValid_1(this%f_historyJdbcDriver))) then
            j_isJdbcDriversValid = .false.
            jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getJdbcDriverValidationInfo_1(this%f_historyJdbcDriver))
        end if
        if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%f_historyName, Initializer_jstatic_MIN(), Initializer_jstatic_MAXDB()))) then
            jdiscardRef => j_stringBuffer%jm_append_1((((('History db should be < ' // JR_intString(Initializer_jstatic_MAXDB())) // ' and > ') // JR_intString(Initializer_jstatic_MIN())) // ' characters in length.<br />'))
        end if
        if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%f_historyUserName, Initializer_jstatic_MIN(), Initializer_jstatic_MAX()))) then
            jdiscardRef => j_stringBuffer%jm_append_1((((('History db username should be < ' // JR_intString(Initializer_jstatic_MAX())) // ' and > ') // JR_intString(Initializer_jstatic_MIN())) // ' characters in length.<br />'))
        end if
        if ((.not. j_stringValidationUtil%jm_isValidNotRequired_3(this%f_historyPassword, Initializer_jstatic_MINPASSWORD(), Initializer_jstatic_MAX()))) then
            jdiscardRef => j_stringBuffer%jm_append_1((((('History db password should be < ' // JR_intString(Initializer_jstatic_MAX())) // ' and > ') // JR_intString(Initializer_jstatic_MINPASSWORD())) // ' characters in length.<br />'))
        end if
        if ((.not. this%jm_isJdbcDriverValid_1(this%f_logJdbcDriver))) then
            j_isJdbcDriversValid = .false.
            jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getJdbcDriverValidationInfo_1(this%f_logJdbcDriver))
        end if
        if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%f_logName, Initializer_jstatic_MIN(), Initializer_jstatic_MAXDB()))) then
            jdiscardRef => j_stringBuffer%jm_append_1((((('Log db should be < ' // JR_intString(Initializer_jstatic_MAXDB())) // ' and > ') // JR_intString(Initializer_jstatic_MIN())) // ' characters in length.<br />'))
        end if
        if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%f_logUserName, Initializer_jstatic_MIN(), Initializer_jstatic_MAX()))) then
            jdiscardRef => j_stringBuffer%jm_append_1((((('Log db username should be < ' // JR_intString(Initializer_jstatic_MAX())) // ' and > ') // JR_intString(Initializer_jstatic_MIN())) // ' characters in length.<br />'))
        end if
        if ((.not. j_stringValidationUtil%jm_isValidNotRequired_3(this%f_logPassword, Initializer_jstatic_MINPASSWORD(), Initializer_jstatic_MAX()))) then
            jdiscardRef => j_stringBuffer%jm_append_1((((('Log db password should be < ' // JR_intString(Initializer_jstatic_MAX())) // ' and > ') // JR_intString(Initializer_jstatic_MINPASSWORD())) // ' characters in length.<br />'))
        end if
        if ((.not. this%jm_isJdbcDriverValid_1(this%f_inventoryJdbcDriver))) then
            j_isJdbcDriversValid = .false.
            jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getJdbcDriverValidationInfo_1(this%f_inventoryJdbcDriver))
        end if
        if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%f_inventoryName, Initializer_jstatic_MIN(), Initializer_jstatic_MAXDB()))) then
            jdiscardRef => j_stringBuffer%jm_append_1((((('Inventory db should be < ' // JR_intString(Initializer_jstatic_MAXDB())) // ' and > ') // JR_intString(Initializer_jstatic_MIN())) // ' characters in length.<br />'))
        end if
        if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%f_inventoryUserName, Initializer_jstatic_MIN(), Initializer_jstatic_MAX()))) then
            jdiscardRef => j_stringBuffer%jm_append_1((((('Inventory db username should be < ' // JR_intString(Initializer_jstatic_MAX())) // ' and > ') // JR_intString(Initializer_jstatic_MIN())) // ' characters in length.<br />'))
        end if
        if ((.not. j_stringValidationUtil%jm_isValidNotRequired_3(this%f_inventoryPassword, Initializer_jstatic_MINPASSWORD(), Initializer_jstatic_MAX()))) then
            jdiscardRef => j_stringBuffer%jm_append_1((((('Inventory DB password should be < ' // JR_intString(Initializer_jstatic_MAX())) // ' and > ') // JR_intString(Initializer_jstatic_MINPASSWORD())) // ' characters in length.<br />'))
        end if
        if ((.not. this%jm_isJdbcDriverValid_1(this%f_staticPagesJdbcDriver))) then
            j_isJdbcDriversValid = .false.
            jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getJdbcDriverValidationInfo_1(this%f_staticPagesJdbcDriver))
        end if
        if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%f_staticPagesName, Initializer_jstatic_MIN(), Initializer_jstatic_MAXDB()))) then
            jdiscardRef => j_stringBuffer%jm_append_1((((('Static Pages db should be < ' // JR_intString(Initializer_jstatic_MAXDB())) // ' and > ') // JR_intString(Initializer_jstatic_MIN())) // ' characters in length.<br />'))
        end if
        if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%f_staticPagesUserName, Initializer_jstatic_MIN(), Initializer_jstatic_MAX()))) then
            jdiscardRef => j_stringBuffer%jm_append_1((((('Static Pages db username should be < ' // JR_intString(Initializer_jstatic_MAX())) // ' and > ') // JR_intString(Initializer_jstatic_MIN())) // ' characters in length.<br />'))
        end if
        if ((.not. j_stringValidationUtil%jm_isValidNotRequired_3(this%f_staticPagesPassword, Initializer_jstatic_MINPASSWORD(), Initializer_jstatic_MAX()))) then
            jdiscardRef => j_stringBuffer%jm_append_1((((('Static Pages DB password should be < ' // JR_intString(Initializer_jstatic_MAX())) // ' and > ') // JR_intString(Initializer_jstatic_MINPASSWORD())) // ' characters in length.<br />'))
        end if
        if ((.not. j_isJdbcDriversValid)) then
            jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getJdbcDriverSolutionInfo_0())
        end if
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive subroutine Initializer_jm_set_0(this)
    class(Initializer), target :: this
    class(UserDbInitInfo), pointer :: j_userDbInitInfo
    class(HistoryDbInitInfo), pointer :: j_historyDbInitInfo
    class(LogDbInitInfo), pointer :: j_logDbInitInfo
    class(StaticPagesDbInitInfo), pointer :: j_staticPagesDbInitInfo
    class(InventoryDbInitInfo), pointer :: j_inventoryDbInitInfo
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3('Creating DB connection files', this, 'set()')
        j_userDbInitInfo => UserDbInitInfo_jnew_1(.false.)
        call j_userDbInitInfo%jm_setJdbcDriver_1(this%f_userJdbcDriver)
        call j_userDbInitInfo%jm_setName_1(this%f_userName)
        call j_userDbInitInfo%jm_setUserName_1(this%f_userUserName)
        call j_userDbInitInfo%jm_setPassword_1(this%f_userPassword)
        call j_userDbInitInfo%jm_setSchema_1(this%f_userSchema)
        call j_userDbInitInfo%jm_setServer_1(this%f_userServer)
        call j_userDbInitInfo%jm_setPort_1(this%f_userPort)
        call j_userDbInitInfo%jm_setHasRead_1(.true.)
        call j_userDbInitInfo%jm_write_0()
        j_historyDbInitInfo => HistoryDbInitInfo_jnew_1(.false.)
        call j_historyDbInitInfo%jm_setJdbcDriver_1(this%f_historyJdbcDriver)
        call j_historyDbInitInfo%jm_setName_1(this%f_historyName)
        call j_historyDbInitInfo%jm_setUserName_1(this%f_historyUserName)
        call j_historyDbInitInfo%jm_setPassword_1(this%f_historyPassword)
        call j_historyDbInitInfo%jm_setSchema_1(this%f_historySchema)
        call j_historyDbInitInfo%jm_setServer_1(this%f_historyServer)
        call j_historyDbInitInfo%jm_setPort_1(this%f_historyPort)
        call j_historyDbInitInfo%jm_setHasRead_1(.true.)
        call j_historyDbInitInfo%jm_write_0()
        j_logDbInitInfo => LogDbInitInfo_jnew_1(.false.)
        call j_logDbInitInfo%jm_setJdbcDriver_1(this%f_logJdbcDriver)
        call j_logDbInitInfo%jm_setName_1(this%f_logName)
        call j_logDbInitInfo%jm_setUserName_1(this%f_logUserName)
        call j_logDbInitInfo%jm_setPassword_1(this%f_logPassword)
        call j_logDbInitInfo%jm_setSchema_1(this%f_logSchema)
        call j_logDbInitInfo%jm_setServer_1(this%f_logServer)
        call j_logDbInitInfo%jm_setPort_1(this%f_logPort)
        call j_logDbInitInfo%jm_setHasRead_1(.true.)
        call j_logDbInitInfo%jm_write_0()
        j_staticPagesDbInitInfo => StaticPagesDbInitInfo_jnew_1(.false.)
        call j_staticPagesDbInitInfo%jm_setJdbcDriver_1(this%f_staticPagesJdbcDriver)
        call j_staticPagesDbInitInfo%jm_setName_1(this%f_staticPagesName)
        call j_staticPagesDbInitInfo%jm_setUserName_1(this%f_staticPagesUserName)
        call j_staticPagesDbInitInfo%jm_setPassword_1(this%f_staticPagesPassword)
        call j_staticPagesDbInitInfo%jm_setSchema_1(this%f_staticPagesSchema)
        call j_staticPagesDbInitInfo%jm_setServer_1(this%f_staticPagesServer)
        call j_staticPagesDbInitInfo%jm_setPort_1(this%f_staticPagesPort)
        call j_staticPagesDbInitInfo%jm_setHasRead_1(.true.)
        call j_staticPagesDbInitInfo%jm_write_0()
        j_inventoryDbInitInfo => InventoryDbInitInfo_jnew_1(.false.)
        call j_inventoryDbInitInfo%jm_setJdbcDriver_1(this%f_inventoryJdbcDriver)
        call j_inventoryDbInitInfo%jm_setName_1(this%f_inventoryName)
        call j_inventoryDbInitInfo%jm_setUserName_1(this%f_inventoryUserName)
        call j_inventoryDbInitInfo%jm_setPassword_1(this%f_inventoryPassword)
        call j_inventoryDbInitInfo%jm_setSchema_1(this%f_inventorySchema)
        call j_inventoryDbInitInfo%jm_setServer_1(this%f_inventoryServer)
        call j_inventoryDbInitInfo%jm_setPort_1(this%f_inventoryPort)
        call j_inventoryDbInitInfo%jm_setHasRead_1(.true.)
        call j_inventoryDbInitInfo%jm_write_0()
        call this%f_logUtil%jm_putF_3('Created DB connection files', this, 'set()')
  end subroutine
end module Initializer_m

