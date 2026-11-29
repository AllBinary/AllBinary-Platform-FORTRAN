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
! package org.allbinary.business.init.db
module DbConnectionInfo_m
  use JR_m
  use AbPathData_m
  use StringMaker_m
  use CommonSeps_m
  use DatabaseConnectionInfoInterface_m
  use String_m
  implicit none

  type, extends(DatabaseConnectionInfoInterface) :: DbConnectionInfo
    character(len=:), allocatable :: f_jdbcDriver
    character(len=:), allocatable :: f_name
    character(len=:), allocatable :: f_userName
    character(len=:), allocatable :: f_password
    character(len=:), allocatable :: f_schema
    character(len=:), allocatable :: f_server
    character(len=:), allocatable :: f_port
    character(len=:), allocatable :: f_url
    character(len=:), allocatable :: f_host
    character(len=:), allocatable :: f_SCHEMA_SEP
    character(len=:), allocatable :: f_USER_NAME_KEY
    character(len=:), allocatable :: f_PASSWORD_KEY
  contains
    procedure :: jm_updateUrl_0 => DbConnectionInfo_jm_updateUrl_0
    procedure :: jm_getUrl_0 => DbConnectionInfo_jm_getUrl_0
    procedure :: jm_getJdbcDriver_0 => DbConnectionInfo_jm_getJdbcDriver_0
    procedure :: jm_getName_0 => DbConnectionInfo_jm_getName_0
    procedure :: jm_getUserName_0 => DbConnectionInfo_jm_getUserName_0
    procedure :: jm_getPassword_0 => DbConnectionInfo_jm_getPassword_0
    procedure :: jm_updateHost_0 => DbConnectionInfo_jm_updateHost_0
    procedure :: jm_getHost_0 => DbConnectionInfo_jm_getHost_0
    procedure :: jm_getSchema_0 => DbConnectionInfo_jm_getSchema_0
    procedure :: jm_getServer_0 => DbConnectionInfo_jm_getServer_0
    procedure :: jm_getPort_0 => DbConnectionInfo_jm_getPort_0
    procedure :: jm_setJdbcDriver_1 => DbConnectionInfo_jm_setJdbcDriver_1
    procedure :: jm_setName_1 => DbConnectionInfo_jm_setName_1
    procedure :: jm_setUserName_1 => DbConnectionInfo_jm_setUserName_1
    procedure :: jm_setPassword_1 => DbConnectionInfo_jm_setPassword_1
    procedure :: jm_setSchema_1 => DbConnectionInfo_jm_setSchema_1
    procedure :: jm_setServer_1 => DbConnectionInfo_jm_setServer_1
    procedure :: jm_setPort_1 => DbConnectionInfo_jm_setPort_1
    procedure :: jm_getUserNameKey_0 => DbConnectionInfo_jm_getUserNameKey_0
    procedure :: jm_getPasswordKey_0 => DbConnectionInfo_jm_getPasswordKey_0
  end type


contains

  function DbConnectionInfo_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DbConnectionInfo), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DbConnectionInfo)
      jresult => object
    end select
  end function

  recursive function DbConnectionInfo_jnew_0() result(this)
    class(DbConnectionInfo), pointer :: this
    allocate(this)
    this%jclass = 'DbConnectionInfo'
    this%f_jdbcDriver = ''
    this%f_name = ''
    this%f_userName = ''
    this%f_password = ''
    this%f_schema = ''
    this%f_server = ''
    this%f_port = ''
    this%f_url = ''
    this%f_host = ''
    this%f_SCHEMA_SEP = ''
    this%f_USER_NAME_KEY = ''
    this%f_PASSWORD_KEY = ''
    
    
    
    
    
    
    
    
    
    this%f_SCHEMA_SEP = '://'
    this%f_USER_NAME_KEY = '?user='
    this%f_PASSWORD_KEY = '&password='
        continue
  end function

  recursive subroutine DbConnectionInfo_jm_updateUrl_0(this)
    class(DbConnectionInfo), target :: this
    class(StringMaker), pointer :: j_stringBuffer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_updateHost_0()
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getHost_0())
        jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getUserNameKey_0())
        jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getUserName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getPasswordKey_0())
        jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getPassword_0())
        this%f_url = j_stringBuffer%jm_toString_0()
  end subroutine

  recursive function DbConnectionInfo_jm_getUrl_0(this) result(jresult)
    class(DbConnectionInfo), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_url
        return
  end function

  recursive function DbConnectionInfo_jm_getJdbcDriver_0(this) result(jresult)
    class(DbConnectionInfo), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_jdbcDriver
        return
  end function

  recursive function DbConnectionInfo_jm_getName_0(this) result(jresult)
    class(DbConnectionInfo), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_name
        return
  end function

  recursive function DbConnectionInfo_jm_getUserName_0(this) result(jresult)
    class(DbConnectionInfo), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_userName
        return
  end function

  recursive function DbConnectionInfo_jm_getPassword_0(this) result(jresult)
    class(DbConnectionInfo), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_password
        return
  end function

  recursive subroutine DbConnectionInfo_jm_updateHost_0(this)
    class(DbConnectionInfo), target :: this
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: jtemp1
    class(CommonSeps), pointer :: jtemp2
    class(AbPathData), pointer :: jtemp3
    logical :: jsc_N67722
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getSchema_0())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_SCHEMA_SEP)
        jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getServer_0())
        jsc_N67722 = associated(this%jm_getPort_0())
        if (jsc_N67722) then
            jtemp1 = this%jm_getPort_0()
            jsc_N67722 = (len(jtemp1) > 1)
        end if
        if (jsc_N67722) then
            jtemp2 => CommonSeps_jm_getInstance_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp2%f_COLON)
            jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getPort_0())
        end if
        jtemp3 => AbPathData_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp3%f_SEPARATOR)
        this%f_host = j_stringBuffer%jm_toString_0()
  end subroutine

  recursive function DbConnectionInfo_jm_getHost_0(this) result(jresult)
    class(DbConnectionInfo), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_host
        return
  end function

  recursive function DbConnectionInfo_jm_getSchema_0(this) result(jresult)
    class(DbConnectionInfo), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_schema
        return
  end function

  recursive function DbConnectionInfo_jm_getServer_0(this) result(jresult)
    class(DbConnectionInfo), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_server
        return
  end function

  recursive function DbConnectionInfo_jm_getPort_0(this) result(jresult)
    class(DbConnectionInfo), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_port
        return
  end function

  recursive subroutine DbConnectionInfo_jm_setJdbcDriver_1(this, j_value)
    class(DbConnectionInfo), target :: this
    character(len=*), intent(in) :: j_value
        this%f_jdbcDriver = j_value
  end subroutine

  recursive subroutine DbConnectionInfo_jm_setName_1(this, j_value)
    class(DbConnectionInfo), target :: this
    character(len=*), intent(in) :: j_value
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_name = j_value
        call this%jm_updateUrl_0()
  end subroutine

  recursive subroutine DbConnectionInfo_jm_setUserName_1(this, j_value)
    class(DbConnectionInfo), target :: this
    character(len=*), intent(in) :: j_value
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_userName = j_value
        call this%jm_updateUrl_0()
  end subroutine

  recursive subroutine DbConnectionInfo_jm_setPassword_1(this, j_value)
    class(DbConnectionInfo), target :: this
    character(len=*), intent(in) :: j_value
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_password = j_value
        call this%jm_updateUrl_0()
  end subroutine

  recursive subroutine DbConnectionInfo_jm_setSchema_1(this, j_value)
    class(DbConnectionInfo), target :: this
    character(len=*), intent(in) :: j_value
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_schema = j_value
        call this%jm_updateUrl_0()
  end subroutine

  recursive subroutine DbConnectionInfo_jm_setServer_1(this, j_value)
    class(DbConnectionInfo), target :: this
    character(len=*), intent(in) :: j_value
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_server = j_value
        call this%jm_updateUrl_0()
  end subroutine

  recursive subroutine DbConnectionInfo_jm_setPort_1(this, j_value)
    class(DbConnectionInfo), target :: this
    character(len=*), intent(in) :: j_value
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_port = j_value
        call this%jm_updateUrl_0()
  end subroutine

  recursive function DbConnectionInfo_jm_getUserNameKey_0(this) result(jresult)
    class(DbConnectionInfo), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_USER_NAME_KEY
        return
  end function

  recursive function DbConnectionInfo_jm_getPasswordKey_0(this) result(jresult)
    class(DbConnectionInfo), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_PASSWORD_KEY
        return
  end function
end module DbConnectionInfo_m

