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
! package org.allbinary.logic.communication.sql
module AbSqlTableUtil_m
  use JR_m
  use Portion_m
  use StringMaker_m
  use StringUtil_m
  use CommonSeps_m
  use CommonStrings_m
  use SqlStrings_m
  use AbSqlTable_m
  implicit none

  type, extends(JObject) :: AbSqlTableUtil
    character(len=:), allocatable :: f_TABLE_LABEL
    class(StringUtil), pointer :: f_stringUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(CommonSeps), pointer :: f_commonSeps => null()
    class(SqlStrings), pointer :: f_sqlStrings => null()
  contains
    procedure :: jm_backupTable_1 => AbSqlTableUtil_jm_backupTable_1
    procedure :: jm_restoreTable_2 => AbSqlTableUtil_jm_restoreTable_2
  end type

  class(AbSqlTableUtil), pointer, save :: AbSqlTableUtil_jcell_instance => null()
  logical, save :: AbSqlTableUtil_jset_instance = .false.

contains

  function AbSqlTableUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AbSqlTableUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AbSqlTableUtil)
      jresult => object
    end select
  end function

  function AbSqlTableUtil_jstatic_instance() result(jresult)
    class(AbSqlTableUtil), pointer :: jresult
    if (.not. AbSqlTableUtil_jset_instance) then
      AbSqlTableUtil_jset_instance = .true.
      AbSqlTableUtil_jcell_instance => AbSqlTableUtil_jnew_0()
    end if
    jresult => AbSqlTableUtil_jcell_instance
  end function

  subroutine AbSqlTableUtil_jsetstatic_instance(jvalue)
    class(AbSqlTableUtil), target, optional :: jvalue
    AbSqlTableUtil_jset_instance = .true.
    if (present(jvalue)) then
      AbSqlTableUtil_jcell_instance => jvalue
    else
      AbSqlTableUtil_jcell_instance => null()
    end if
  end subroutine

  function AbSqlTableUtil_jnew_0() result(this)
    class(AbSqlTableUtil), pointer :: this
    allocate(this)
    this%jclass = 'AbSqlTableUtil'
    this%f_TABLE_LABEL = ''
    this%f_TABLE_LABEL = 'Table: '
    this%f_stringUtil => StringUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_commonSeps => CommonSeps_jm_getInstance_0()
    this%f_sqlStrings => SqlStrings_jm_getInstance_0()
  end function

  recursive function AbSqlTableUtil_jm_getInstance_0() result(jresult)
    class(AbSqlTableUtil), pointer :: jresult
        jresult => AbSqlTableUtil_jstatic_instance()
        return
  end function

  recursive function AbSqlTableUtil_jm_backupTable_1(this, j_abSqlTable) result(jresult)
    class(AbSqlTableUtil), target :: this
    class(AbSqlTable), target, optional :: j_abSqlTable
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_tableName
        j_tableName = j_abSqlTable%jm_getTableName_0()
        jresult = ((this%f_TABLE_LABEL // j_tableName) // ' Backup Failed')
        return
  end function

  recursive function AbSqlTableUtil_jm_restoreTable_2(this, j_abSqlTable, j_portion) result(jresult)
    class(AbSqlTableUtil), target :: this
    class(AbSqlTable), target, optional :: j_abSqlTable
    class(Portion), target, optional :: j_portion
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_tableName
    class(StringMaker), pointer :: j_stringBuffer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_tableName = j_abSqlTable%jm_getTableName_0()
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_TABLE_LABEL)
        jdiscardRef => j_stringBuffer%jm_append_1(j_tableName)
        jdiscardRef => j_stringBuffer%jm_append_1(' Restoration Failed')
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function
end module AbSqlTableUtil_m

