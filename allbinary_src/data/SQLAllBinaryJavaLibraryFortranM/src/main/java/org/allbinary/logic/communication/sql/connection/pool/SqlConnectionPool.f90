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
! package org.allbinary.logic.communication.sql.connection.pool
module SqlConnectionPool_m
  use JR_m
  use Connection_m
  use DriverManager_m
  use SQLException_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use StdUtil_m
  use LogUtil_m
  use StringMaker_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  implicit none

  type, extends(JObject) :: SqlConnectionPool
    class(LogUtil), pointer :: f_logUtil => null()
    class(StdUtil), pointer :: f_stdUtil => null()
    class(HashMap), pointer :: f_connectionHashMap => null()
    character(len=:), allocatable :: f_FIRST_NEW_CONNECTION_CREATED
    character(len=:), allocatable :: f_FIRST
    character(len=:), allocatable :: f_NEW_CONNECTION_FOR
    character(len=:), allocatable :: f_CREATED
    character(len=:), allocatable :: f_NUMBER_OF_SQL_CONNECTIONS_FOR
    character(len=:), allocatable :: f_NUMBER_OF_SQL_CONNECTION_VECTORS
    character(len=:), allocatable :: f_IS
    character(len=:), allocatable :: f_CONNECTION_ALLREADY_CLOSED
    character(len=:), allocatable :: f_METHOD_GET
    character(len=:), allocatable :: f_METHOD_ADD
  contains
    procedure :: jm_get_1 => SqlConnectionPool_jm_get_1
    procedure :: jm_add_2 => SqlConnectionPool_jm_add_2
  end type

  class(SqlConnectionPool), pointer, save :: SqlConnectionPool_jcell_instance => null()
  logical, save :: SqlConnectionPool_jset_instance = .false.

contains

  function SqlConnectionPool_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SqlConnectionPool), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SqlConnectionPool)
      jresult => object
    end select
  end function

  function SqlConnectionPool_jstatic_instance() result(jresult)
    class(SqlConnectionPool), pointer :: jresult
    if (.not. SqlConnectionPool_jset_instance) then
      SqlConnectionPool_jset_instance = .true.
      SqlConnectionPool_jcell_instance => SqlConnectionPool_jnew_0()
    end if
    jresult => SqlConnectionPool_jcell_instance
  end function

  subroutine SqlConnectionPool_jsetstatic_instance(jvalue)
    class(SqlConnectionPool), target, optional :: jvalue
    SqlConnectionPool_jset_instance = .true.
    if (present(jvalue)) then
      SqlConnectionPool_jcell_instance => jvalue
    else
      SqlConnectionPool_jcell_instance => null()
    end if
  end subroutine

  recursive function SqlConnectionPool_jnew_0() result(this)
    class(SqlConnectionPool), pointer :: this
    allocate(this)
    this%jclass = 'SqlConnectionPool'
    this%f_FIRST_NEW_CONNECTION_CREATED = ''
    this%f_FIRST = ''
    this%f_NEW_CONNECTION_FOR = ''
    this%f_CREATED = ''
    this%f_NUMBER_OF_SQL_CONNECTIONS_FOR = ''
    this%f_NUMBER_OF_SQL_CONNECTION_VECTORS = ''
    this%f_IS = ''
    this%f_CONNECTION_ALLREADY_CLOSED = ''
    this%f_METHOD_GET = ''
    this%f_METHOD_ADD = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_stdUtil => StdUtil_jm_getInstance_0()
    this%f_connectionHashMap => null()
    this%f_FIRST_NEW_CONNECTION_CREATED = 'First New Connection Created: '
    this%f_FIRST = 'First '
    this%f_NEW_CONNECTION_FOR = 'New Connection For '
    this%f_CREATED = ' Created'
    this%f_NUMBER_OF_SQL_CONNECTIONS_FOR = 'Number Of Sql Connections for: '
    this%f_NUMBER_OF_SQL_CONNECTION_VECTORS = 'Number Of Sql Connection Vectors: '
    this%f_IS = ' is '
    this%f_CONNECTION_ALLREADY_CLOSED = 'Connection AllReady Closed'
    this%f_METHOD_GET = 'get()'
    this%f_METHOD_ADD = 'add()'
        continue
  end function

  recursive function SqlConnectionPool_jm_getInstance_0() result(jresult)
    class(SqlConnectionPool), pointer :: jresult
        jresult => SqlConnectionPool_jstatic_instance()
        return
  end function

  recursive function SqlConnectionPool_jm_get_1(this, j_url) result(jresult)
    class(SqlConnectionPool), target :: this
    character(len=*), intent(in) :: j_url
    class(Connection), pointer :: jresult
    class(BasicArrayList), pointer :: j_connectionVector
    class(StringMaker), pointer :: j_stringBuffer
    integer(4) :: j_size
    class(Connection), pointer :: j_sqlConnection
    integer(4) :: j_i
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(StringMaker), pointer :: jtemp3
    class(StringMaker), pointer :: jtemp4
    class(StringMaker), pointer :: jtemp5
    class(StringMaker), pointer :: jtemp6
    class(LogConfigTypeFactory), pointer :: jtemp7
    class(LogConfigTypeFactory), pointer :: jtemp8
    class(LogConfigTypeFactory), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if ((.not. associated(this%f_connectionHashMap))) then
            this%f_connectionHashMap => this%f_stdUtil%jm_createHashMap_0()
            associate (jstatic_N75441 => LogConfigTypes_jstatic_LOGGING())
            jtemp8 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N75441%jm_contains_1(jtemp8%f_SQLLOGGINGPOOL)) then
                call this%f_logUtil%jm_putF_3((this%f_FIRST_NEW_CONNECTION_CREATED // j_url), this, this%f_METHOD_GET)
            end if
            end associate
            jresult => DriverManager_jm_getConnection_1(j_url)
            return
        else
            j_connectionVector => BasicArrayList_jcast(this%f_connectionHashMap%jm_get_1(j_url))
            if ((.not. associated(j_connectionVector))) then
                j_connectionVector => BasicArrayListD_jnew_0()
                associate (jstatic_N75071 => LogConfigTypes_jstatic_LOGGING())
                jtemp7 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N75071%jm_contains_1(jtemp7%f_SQLLOGGINGPOOL)) then
                    j_stringBuffer => StringMaker_jnew_0()
                    jdiscardRef => j_stringBuffer%jm_append_1(this%f_FIRST)
                    jdiscardRef => j_stringBuffer%jm_append_1(this%f_NEW_CONNECTION_FOR)
                    jdiscardRef => j_stringBuffer%jm_append_1(j_url)
                    jdiscardRef => j_stringBuffer%jm_append_1(this%f_CREATED)
                    call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, this%f_METHOD_GET)
                end if
                end associate
                jresult => DriverManager_jm_getConnection_1(j_url)
                return
            else if ((j_connectionVector%jm_size_0() == 0)) then
                associate (jstatic_N74821 => LogConfigTypes_jstatic_LOGGING())
                jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N74821%jm_contains_1(jtemp2%f_SQLLOGGINGPOOL)) then
                    jtemp6 => StringMaker_jnew_0()
                    jtemp5 => jtemp6%jm_append_1(this%f_NEW_CONNECTION_FOR)
                    jtemp4 => jtemp5%jm_append_1(j_url)
                    jtemp3 => jtemp4%jm_append_1(this%f_CREATED)
                    call this%f_logUtil%jm_putF_3(jtemp3%jm_toString_0(), this, this%f_METHOD_GET)
                end if
                end associate
                jresult => DriverManager_jm_getConnection_1(j_url)
                return
            else
                j_stringBuffer => StringMaker_jnew_0()
                j_size = j_connectionVector%jm_size_0()
                j_i = 0
                do while ((j_i < j_size))
                    j_sqlConnection => Connection_jcast(j_connectionVector%jm_get_1(j_i))
                    if ((.not. j_sqlConnection%jm_isClosed_0())) then
                        jdiscardBoolean = j_connectionVector%jm_remove_1(j_sqlConnection)
                        jdiscardRef => this%f_connectionHashMap%jm_put_2(j_url, j_connectionVector)
                        associate (jstatic_N74353 => LogConfigTypes_jstatic_LOGGING())
                        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
                        if (jstatic_N74353%jm_contains_1(jtemp1%f_SQLLOGGINGPOOL)) then
                            jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
                            jdiscardRef => j_stringBuffer%jm_append_1(this%f_NUMBER_OF_SQL_CONNECTIONS_FOR)
                            jdiscardRef => j_stringBuffer%jm_append_1(j_url)
                            jdiscardRef => j_stringBuffer%jm_append_1(this%f_IS)
                            jdiscardRef => j_stringBuffer%jm_appendint_1(j_connectionVector%jm_size_0())
                            call this%f_logUtil%jm_putF_3((this%f_NUMBER_OF_SQL_CONNECTION_VECTORS // JR_intString(this%f_connectionHashMap%jm_size_0())), this, this%f_METHOD_GET)
                            call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, this%f_METHOD_GET)
                        end if
                        end associate
                        jresult => Connection_jcast(j_sqlConnection)
                        return
                    end if
                    j_i = j_i + 1
                end do
            end if
        end if
        associate (jstatic_N75598 => LogConfigTypes_jstatic_LOGGING())
        jtemp9 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N75598%jm_contains_1(jtemp9%f_SQLLOGGINGPOOL)) then
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_NEW_CONNECTION_FOR)
            jdiscardRef => j_stringBuffer%jm_append_1(j_url)
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_CREATED)
            call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, this%f_METHOD_GET)
        end if
        end associate
        jresult => DriverManager_jm_getConnection_1(j_url)
        return
  end function

  recursive subroutine SqlConnectionPool_jm_add_2(this, j_url, j_sqlConnection)
    class(SqlConnectionPool), target :: this
    character(len=*), intent(in) :: j_url
    class(Connection), target, optional :: j_sqlConnection
    class(BasicArrayList), pointer :: j_connectionVector
    class(StringMaker), pointer :: j_stringBuffer
    class(LogConfigTypeFactory), pointer :: jtemp10
    class(LogConfigTypeFactory), pointer :: jtemp11
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if ((.not. j_sqlConnection%jm_isClosed_0())) then
            continue
            if ((.not. associated(this%f_connectionHashMap))) then
                this%f_connectionHashMap => this%f_stdUtil%jm_createHashMap_0()
                j_connectionVector => BasicArrayListD_jnew_0()
                jdiscardBoolean = j_connectionVector%jm_add_1(j_sqlConnection)
            else
                j_connectionVector => BasicArrayList_jcast(this%f_connectionHashMap%jm_get_1(j_url))
                if ((.not. associated(j_connectionVector))) then
                    j_connectionVector => BasicArrayListD_jnew_0()
                end if
                jdiscardBoolean = j_connectionVector%jm_add_1(j_sqlConnection)
                jdiscardRef => this%f_connectionHashMap%jm_put_2(j_url, j_connectionVector)
            end if
            associate (jstatic_N76338 => LogConfigTypes_jstatic_LOGGING())
            jtemp10 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N76338%jm_contains_1(jtemp10%f_SQLLOGGINGPOOL)) then
                j_stringBuffer => StringMaker_jnew_0()
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_NUMBER_OF_SQL_CONNECTIONS_FOR)
                jdiscardRef => j_stringBuffer%jm_append_1(j_url)
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_IS)
                jdiscardRef => j_stringBuffer%jm_appendint_1(j_connectionVector%jm_size_0())
                call this%f_logUtil%jm_putF_3((this%f_NUMBER_OF_SQL_CONNECTION_VECTORS // JR_intString(this%f_connectionHashMap%jm_size_0())), this, this%f_METHOD_ADD)
                call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, this%f_METHOD_ADD)
            end if
            end associate
        end if
        associate (jstatic_N76715 => LogConfigTypes_jstatic_LOGGING())
        jtemp11 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N76715%jm_contains_1(jtemp11%f_SQLLOGGINGPOOL)) then
            call this%f_logUtil%jm_putF_3(this%f_CONNECTION_ALLREADY_CLOSED, this, this%f_METHOD_ADD)
        end if
        end associate
  end subroutine
end module SqlConnectionPool_m

