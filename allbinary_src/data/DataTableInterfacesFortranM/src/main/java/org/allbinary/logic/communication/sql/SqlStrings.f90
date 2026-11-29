! Generated Code Do Not Modify
! package org.allbinary.logic.communication.sql
module SqlStrings_m
  use JR_m
  use CommonSeps_m
  implicit none

  type, extends(JObject) :: SqlStrings
    character(len=:), allocatable :: f_CREATE_DATABASE
    character(len=:), allocatable :: f_DROP_TABLE
    character(len=:), allocatable :: f_CREATE_TABLE
    character(len=:), allocatable :: f_START
    character(len=:), allocatable :: f_SELECT
    character(len=:), allocatable :: f_FROM
    character(len=:), allocatable :: f_SELECT_ALL
    character(len=:), allocatable :: f_WHERE
    character(len=:), allocatable :: f_AND
    character(len=:), allocatable :: f_UPDATE
    character(len=:), allocatable :: f_SET
    character(len=:), allocatable :: f_SELECT_ALL_FROM
    character(len=:), allocatable :: f_DELETE
    character(len=:), allocatable :: f_LIKE_QUOTE
    character(len=:), allocatable :: f_INSERT_INTO
    character(len=:), allocatable :: f_VALUES
    character(len=:), allocatable :: f_ORDER_BY
    character(len=:), allocatable :: f_COUNT
    character(len=:), allocatable :: f_ASC
    character(len=:), allocatable :: f_DESC
    character(len=:), allocatable :: f_PRIMARY_KEY
    character(len=:), allocatable :: f_END
    character(len=:), allocatable :: f_EQUAL_QUOTE
    character(len=:), allocatable :: f_CLOSE_QUOTE
    character(len=:), allocatable :: f_EQUAL_QUOTE_NO_SPACE
    character(len=:), allocatable :: f_ESCAPE
    character(len=:), allocatable :: f_DOUBLE_ESCAPE
    character(len=:), allocatable :: f_MORE_THAN_QUOTE
    character(len=:), allocatable :: f_LESS_THAN_QUOTE
    character(len=:), allocatable :: f_SINGLE_QUOTE_COMMA_SEP
    character(len=:), allocatable :: f_ID
    character(len=:), allocatable :: f_SQL_STATEMENT_LABEL
    character(len=:), allocatable :: f_COLUMN_VALUE
    character(len=:), allocatable :: f_CREATE_RETURN
    character(len=:), allocatable :: f_FIELD_VALUE
  end type

  class(SqlStrings), pointer, save :: SqlStrings_jcell_instance => null()
  logical, save :: SqlStrings_jset_instance = .false.

contains

  function SqlStrings_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SqlStrings), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SqlStrings)
      jresult => object
    end select
  end function

  function SqlStrings_jstatic_instance() result(jresult)
    class(SqlStrings), pointer :: jresult
    if (.not. SqlStrings_jset_instance) then
      SqlStrings_jset_instance = .true.
      SqlStrings_jcell_instance => SqlStrings_jnew_0()
    end if
    jresult => SqlStrings_jcell_instance
  end function

  subroutine SqlStrings_jsetstatic_instance(jvalue)
    class(SqlStrings), target, optional :: jvalue
    SqlStrings_jset_instance = .true.
    if (present(jvalue)) then
      SqlStrings_jcell_instance => jvalue
    else
      SqlStrings_jcell_instance => null()
    end if
  end subroutine

  function SqlStrings_jnew_0() result(this)
    class(SqlStrings), pointer :: this
    class(CommonSeps), pointer :: jtemp1
    allocate(this)
    this%jclass = 'SqlStrings'
    this%f_CREATE_DATABASE = ''
    this%f_DROP_TABLE = ''
    this%f_CREATE_TABLE = ''
    this%f_START = ''
    this%f_SELECT = ''
    this%f_FROM = ''
    this%f_SELECT_ALL = ''
    this%f_WHERE = ''
    this%f_AND = ''
    this%f_UPDATE = ''
    this%f_SET = ''
    this%f_SELECT_ALL_FROM = ''
    this%f_DELETE = ''
    this%f_LIKE_QUOTE = ''
    this%f_INSERT_INTO = ''
    this%f_VALUES = ''
    this%f_ORDER_BY = ''
    this%f_COUNT = ''
    this%f_ASC = ''
    this%f_DESC = ''
    this%f_PRIMARY_KEY = ''
    this%f_END = ''
    this%f_EQUAL_QUOTE = ''
    this%f_CLOSE_QUOTE = ''
    this%f_EQUAL_QUOTE_NO_SPACE = ''
    this%f_ESCAPE = ''
    this%f_DOUBLE_ESCAPE = ''
    this%f_MORE_THAN_QUOTE = ''
    this%f_LESS_THAN_QUOTE = ''
    this%f_SINGLE_QUOTE_COMMA_SEP = ''
    this%f_ID = ''
    this%f_SQL_STATEMENT_LABEL = ''
    this%f_COLUMN_VALUE = ''
    this%f_CREATE_RETURN = ''
    this%f_FIELD_VALUE = ''
    this%f_CREATE_DATABASE = 'CREATE DATABASE '
    this%f_DROP_TABLE = 'DROP TABLE '
    this%f_CREATE_TABLE = 'CREATE TABLE '
    this%f_START = ' ('
    this%f_SELECT = 'SELECT '
    this%f_FROM = ' FROM '
    this%f_SELECT_ALL = 'SELECT *'
    this%f_WHERE = ' WHERE '
    this%f_AND = ' AND '
    this%f_UPDATE = 'UPDATE '
    this%f_SET = ' SET '
    this%f_SELECT_ALL_FROM = (this%f_SELECT_ALL // this%f_FROM)
    this%f_DELETE = 'DELETE'
    this%f_LIKE_QUOTE = JR_unescape(' LIKE \"')
    this%f_INSERT_INTO = 'INSERT INTO '
    this%f_VALUES = ' VALUES ('''
    this%f_ORDER_BY = 'ORDER BY'
    this%f_COUNT = 'COUNT('
    this%f_ASC = 'ASC'
    this%f_DESC = 'DESC'
    this%f_PRIMARY_KEY = 'PRIMARY KEY('
    this%f_END = ') )'
    this%f_EQUAL_QUOTE = JR_unescape(' = \"')
    jtemp1 => CommonSeps_jm_getInstance_0()
    this%f_CLOSE_QUOTE = jtemp1%f_QUOTE
    this%f_EQUAL_QUOTE_NO_SPACE = JR_unescape('=\"')
    this%f_ESCAPE = JR_unescape('\\')
    this%f_DOUBLE_ESCAPE = JR_unescape('\\\\')
    this%f_MORE_THAN_QUOTE = JR_unescape(' > \"')
    this%f_LESS_THAN_QUOTE = JR_unescape(' < \"')
    this%f_SINGLE_QUOTE_COMMA_SEP = ''','''
    this%f_ID = 'ID'
    this%f_SQL_STATEMENT_LABEL = 'SQL Statement: '
    this%f_COLUMN_VALUE = JR_unescape('\nColumn Value: ')
    this%f_CREATE_RETURN = ' Created Successfully'
    this%f_FIELD_VALUE = JR_unescape('\nField Value: ')
  end function

  recursive function SqlStrings_jm_getInstance_0() result(jresult)
    class(SqlStrings), pointer :: jresult
        jresult => SqlStrings_jstatic_instance()
        return
  end function
end module SqlStrings_m

