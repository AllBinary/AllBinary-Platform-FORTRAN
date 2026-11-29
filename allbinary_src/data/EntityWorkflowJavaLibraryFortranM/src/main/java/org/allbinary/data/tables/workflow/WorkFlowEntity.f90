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
! package org.allbinary.data.tables.workflow
module WorkFlowEntity_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use DynamicObjectData_m
  use StoreFrontData_m
  use EntryData_m
  use UserDbInitInfo_m
  use StdUtil_m
  use LogUtil_m
  use AbSqlBean_m
  use DbWorkFlowFactory_m
  use WorkFlowData_m
  use WorkFlowInterface_m
  use StringMaker_m
  use AbeClientInformationInterface_m
  use LicensingException_m
  use ServiceClientInformationInterfaceFactory_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use WorkFlowEntityInterface_m
  implicit none

  type, extends(AbSqlBean) :: WorkFlowEntity
    class(AbeClientInformationInterface), pointer :: f_abeClientInformation => null()
    character(len=:), allocatable :: f_METHOD_GET
    character(len=:), allocatable :: f_METHOD_UPDATE
  contains
    procedure :: jm_insert_1 => WorkFlowEntity_jm_insert_1
    procedure :: jm_delete_2 => WorkFlowEntity_jm_delete_2
    procedure :: jm_get_2 => WorkFlowEntity_jm_get_2
    procedure :: jm_get_1 => WorkFlowEntity_jm_get_1
    procedure :: jm_update_1 => WorkFlowEntity_jm_update_1
    procedure :: jm_createTableStatement_0 => WorkFlowEntity_jm_createTableStatement_0
    procedure :: jm_createTable_0 => WorkFlowEntity_jm_createTable_0
    procedure :: jm_dropTable_0 => WorkFlowEntity_jm_dropTable_0
  end type

  ! WorkFlowEntity used as a WorkFlowEntityInterface
  type, extends(WorkFlowEntityInterface) :: WorkFlowEntity_jas_WorkFlowEntityInterface
    class(WorkFlowEntity), pointer :: jtarget => null()
  contains
    procedure :: jm_insert_1 => WorkFlowEntity_jas_WorkFlowEntityInterface_jm_insert_1
    procedure :: jm_delete_2 => WorkFlowEntity_jas_WorkFlowEntityInterface_jm_delete_2
    procedure :: jm_get_2 => WorkFlowEntity_jas_WorkFlowEntityInterface_jm_get_2
    procedure :: jm_get_1 => WorkFlowEntity_jas_WorkFlowEntityInterface_jm_get_1
    procedure :: jm_update_1 => WorkFlowEntity_jas_WorkFlowEntityInterface_jm_update_1
  end type


contains

  function WorkFlowEntity_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(WorkFlowEntity), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (WorkFlowEntity)
      jresult => object
    class is (WorkFlowEntity_jas_WorkFlowEntityInterface)
      jresult => object%jtarget
    end select
  end function

  function WorkFlowEntity_jas_WorkFlowEntityInterface_jnew(object) result(jresult)
    class(WorkFlowEntity), target :: object
    class(WorkFlowEntity_jas_WorkFlowEntityInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'WorkFlowEntity'
    jresult%jtarget => object
  end function

  recursive subroutine WorkFlowEntity_jas_WorkFlowEntityInterface_jm_insert_1(this, j_values)
    class(WorkFlowEntity_jas_WorkFlowEntityInterface), target :: this
    class(BasicArrayList), target, optional :: j_values
    call this%jtarget%jm_insert_1(j_values)
  end subroutine

  recursive subroutine WorkFlowEntity_jas_WorkFlowEntityInterface_jm_delete_2(this, j_name, j_storeName)
    class(WorkFlowEntity_jas_WorkFlowEntityInterface), target :: this
    character(len=*), intent(in) :: j_name
    character(len=*), intent(in) :: j_storeName
    call this%jtarget%jm_delete_2(j_name, j_storeName)
  end subroutine

  recursive function WorkFlowEntity_jas_WorkFlowEntityInterface_jm_get_2(this, j_name, j_storeName) result(jresult)
    class(WorkFlowEntity_jas_WorkFlowEntityInterface), target :: this
    character(len=*), intent(in) :: j_name
    character(len=*), intent(in) :: j_storeName
    class(WorkFlowInterface), pointer :: jresult
    jresult => this%jtarget%jm_get_2(j_name, j_storeName)
  end function

  recursive function WorkFlowEntity_jas_WorkFlowEntityInterface_jm_get_1(this, j_storeName) result(jresult)
    class(WorkFlowEntity_jas_WorkFlowEntityInterface), target :: this
    character(len=*), intent(in) :: j_storeName
    class(BasicArrayList), pointer :: jresult
    jresult => this%jtarget%jm_get_1(j_storeName)
  end function

  recursive subroutine WorkFlowEntity_jas_WorkFlowEntityInterface_jm_update_1(this, j_updatedValues)
    class(WorkFlowEntity_jas_WorkFlowEntityInterface), target :: this
    class(HashMap), target, optional :: j_updatedValues
    call this%jtarget%jm_update_1(j_updatedValues)
  end subroutine

  recursive function WorkFlowEntity_jnew_0() result(this)
    class(WorkFlowEntity), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'WorkFlowEntity'
    this%f_tableName = ''
    this%f_METHOD_GET = ''
    this%f_METHOD_UPDATE = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_abeClientInformation => ServiceClientInformationInterfaceFactory_jm_getInstance_0()
    this%f_tableName = 'workflows'
    this%f_METHOD_GET = 'get()'
    this%f_METHOD_UPDATE = 'update'
        continue ! super()
        call this%jm_setTableName_1(this%f_tableName)
  end function

  recursive subroutine WorkFlowEntity_jm_insert_1(this, j_values)
    class(WorkFlowEntity), target :: this
    class(BasicArrayList), target, optional :: j_values
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%AbSqlBean%jm_insert_1(j_values)
            associate (jstatic_N74074 => LogConfigTypes_jstatic_LOGGING())
            jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N74074%jm_contains_1(jtemp1%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, this%f_INSERT)
            end if
            end associate
  end subroutine

  recursive subroutine WorkFlowEntity_jm_delete_2(this, j_name, j_storeName)
    class(WorkFlowEntity), target :: this
    character(len=*), intent(in) :: j_name
    character(len=*), intent(in) :: j_storeName
    class(HashMap), pointer :: j_keysAndValues
    class(StdUtil), pointer :: jtemp3
    class(WorkFlowData), pointer :: jtemp4
    class(StoreFrontData), pointer :: jtemp5
    class(LogConfigTypeFactory), pointer :: jtemp6
    class(LogConfigTypeFactory), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp3 => StdUtil_jm_getInstance_0()
            j_keysAndValues => jtemp3%jm_createHashMap_0()
            jtemp4 => WorkFlowData_jm_getInstance_0()
            jdiscardRef => j_keysAndValues%jm_put_2(jtemp4%f_NAME, j_name)
            jtemp5 => StoreFrontData_jm_getInstance_0()
            jdiscardRef => j_keysAndValues%jm_put_2(jtemp5%f_NAME, j_storeName)
            call this%AbSqlBean%jm_deleteWhere_1(j_keysAndValues)
            associate (jstatic_N74606 => LogConfigTypes_jstatic_LOGGING())
            jtemp6 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N74606%jm_contains_1(jtemp6%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, this%f_commonStrings%f_delete)
            end if
            end associate
  end subroutine

  recursive function WorkFlowEntity_jm_get_2(this, j_name, j_storeName) result(jresult)
    class(WorkFlowEntity), target :: this
    character(len=*), intent(in) :: j_name
    character(len=*), intent(in) :: j_storeName
    class(WorkFlowInterface), pointer :: jresult
    class(HashMap), pointer :: j_keysAndValues
    class(HashMap), pointer :: j_hashMap
    class(StdUtil), pointer :: jtemp8
    class(WorkFlowData), pointer :: jtemp9
    class(StoreFrontData), pointer :: jtemp10
    class(DbWorkFlowFactory), pointer :: jtemp11
    class(LogConfigTypeFactory), pointer :: jtemp12
    class(LogConfigTypeFactory), pointer :: jtemp13
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp8 => StdUtil_jm_getInstance_0()
            j_keysAndValues => jtemp8%jm_createHashMap_0()
            jtemp9 => WorkFlowData_jm_getInstance_0()
            jdiscardRef => j_keysAndValues%jm_put_2(jtemp9%f_NAME, j_name)
            jtemp10 => StoreFrontData_jm_getInstance_0()
            jdiscardRef => j_keysAndValues%jm_put_2(jtemp10%f_NAME, j_storeName)
            j_hashMap => this%AbSqlBean%jm_getRow_1(j_keysAndValues)
            jtemp11 => DbWorkFlowFactory_jm_getInstance_0()
            jresult => WorkFlowInterface_jcast(jtemp11%jm_getInstance_2(this%f_abeClientInformation, j_hashMap))
            return
  end function

  recursive function WorkFlowEntity_jm_get_1(this, j_storeName) result(jresult)
    class(WorkFlowEntity), target :: this
    character(len=*), intent(in) :: j_storeName
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_workFlowsVector
    class(HashMap), pointer :: j_keysAndValues
    class(BasicArrayList), pointer :: j_hashMapVector
    integer(4) :: j_size
    class(HashMap), pointer :: j_workFlowHashMap
    integer(4) :: j_i
    class(StdUtil), pointer :: jtemp14
    class(StoreFrontData), pointer :: jtemp15
    class(DbWorkFlowFactory), pointer :: jtemp16
    class(LogConfigTypeFactory), pointer :: jtemp17
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_workFlowsVector => BasicArrayListD_jnew_0()
            jtemp14 => StdUtil_jm_getInstance_0()
            j_keysAndValues => jtemp14%jm_createHashMap_0()
            jtemp15 => StoreFrontData_jm_getInstance_0()
            jdiscardRef => j_keysAndValues%jm_put_2(jtemp15%f_NAME, j_storeName)
            j_hashMapVector => this%AbSqlBean%jm_getRows_1(j_keysAndValues)
            j_size = j_hashMapVector%jm_size_0()
            j_i = 0
            do while ((j_i < j_size))
                j_workFlowHashMap => HashMap_jcast(j_hashMapVector%jm_get_1(j_i))
                if (associated(j_workFlowHashMap)) then
                    jtemp16 => DbWorkFlowFactory_jm_getInstance_0()
                    jdiscardBoolean = j_workFlowsVector%jm_add_1(jtemp16%jm_getInstance_2(this%f_abeClientInformation, j_workFlowHashMap))
                end if
                j_i = j_i + 1
            end do
            jresult => j_workFlowsVector
            return
  end function

  recursive subroutine WorkFlowEntity_jm_update_1(this, j_updatedValues)
    class(WorkFlowEntity), target :: this
    class(HashMap), target, optional :: j_updatedValues
    class(HashMap), pointer :: j_wherekeysAndValues
    class(StdUtil), pointer :: jtemp18
    class(WorkFlowData), pointer :: jtemp19
    class(WorkFlowData), pointer :: jtemp20
    class(StoreFrontData), pointer :: jtemp21
    class(StoreFrontData), pointer :: jtemp22
    class(LogConfigTypeFactory), pointer :: jtemp23
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp18 => StdUtil_jm_getInstance_0()
            j_wherekeysAndValues => jtemp18%jm_createHashMap_0()
            jtemp20 => WorkFlowData_jm_getInstance_0()
            jtemp19 => WorkFlowData_jm_getInstance_0()
            jdiscardRef => j_wherekeysAndValues%jm_put_2(jtemp19%f_NAME, JR_toString(j_updatedValues%jm_get_1(jtemp20%f_NAME)))
            jtemp22 => StoreFrontData_jm_getInstance_0()
            jtemp21 => StoreFrontData_jm_getInstance_0()
            jdiscardRef => j_wherekeysAndValues%jm_put_2(jtemp21%f_NAME, JR_toString(j_updatedValues%jm_get_1(jtemp22%f_NAME)))
            call this%AbSqlBean%jm_updateWhere_2(j_wherekeysAndValues, j_updatedValues)
  end subroutine

  recursive function WorkFlowEntity_jm_createTableStatement_0(this) result(jresult)
    class(WorkFlowEntity), target :: this
    character(len=:), allocatable :: jresult
    class(WorkFlowData), pointer :: j_workFlowData
    class(StringMaker), pointer :: j_stringBuffer
    class(StringMaker), pointer :: jtemp24
    class(StringMaker), pointer :: jtemp25
    class(StringMaker), pointer :: jtemp26
    class(StringMaker), pointer :: jtemp27
    class(StringMaker), pointer :: jtemp28
    class(StringMaker), pointer :: jtemp29
    class(StringMaker), pointer :: jtemp30
    class(StringMaker), pointer :: jtemp31
    class(StringMaker), pointer :: jtemp32
    class(StringMaker), pointer :: jtemp33
    class(StringMaker), pointer :: jtemp34
    class(StringMaker), pointer :: jtemp35
    class(StringMaker), pointer :: jtemp36
    class(StringMaker), pointer :: jtemp37
    class(StringMaker), pointer :: jtemp38
    class(StringMaker), pointer :: jtemp39
    class(StringMaker), pointer :: jtemp40
    class(StoreFrontData), pointer :: jtemp41
    class(EntryData), pointer :: jtemp42
    class(EntryData), pointer :: jtemp43
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_workFlowData => WorkFlowData_jm_getInstance_0()
        j_stringBuffer => StringMaker_jnew_0()
        jtemp40 => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_CREATE_TABLE)
        jtemp39 => jtemp40%jm_append_1(this%f_tableName)
        jtemp38 => jtemp39%jm_append_1(this%f_sqlStrings%f_START)
        jtemp41 => StoreFrontData_jm_getInstance_0()
        jtemp37 => jtemp38%jm_append_1(j_workFlowData%f_NAME)
        jtemp36 => jtemp37%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp35 => jtemp36%jm_append_1(jtemp41%f_NAME)
        jtemp34 => jtemp35%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp33 => jtemp34%jm_append_1(DynamicObjectData_jstatic_NAME())
        jtemp32 => jtemp33%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp42 => EntryData_jm_getInstance_0()
        jtemp31 => jtemp32%jm_append_1(j_workFlowData%f_DATA)
        jtemp30 => jtemp31%jm_append_1(this%f_sqlTypeStrings%f_BLOB_NOT_NULL)
        jtemp43 => EntryData_jm_getInstance_0()
        jtemp29 => jtemp30%jm_append_1(jtemp42%f_TIMECREATED)
        jtemp28 => jtemp29%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp27 => jtemp28%jm_append_1(jtemp43%f_LASTMODIFIED)
        jtemp26 => jtemp27%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jtemp25 => jtemp26%jm_append_1(this%f_sqlStrings%f_PRIMARY_KEY)
        jtemp24 => jtemp25%jm_append_1(j_workFlowData%f_NAME)
        jdiscardRef => jtemp24%jm_append_1(this%f_sqlStrings%f_END)
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive function WorkFlowEntity_jm_createTable_0(this) result(jresult)
    class(WorkFlowEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_createTable_1(this%jm_createTableStatement_0())
        return
  end function

  recursive function WorkFlowEntity_jm_dropTable_0(this) result(jresult)
    class(WorkFlowEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_dropTable_0()
        return
  end function
end module WorkFlowEntity_m

function WorkFlowEntity_jnew_0_jext() result(this)
  use WorkFlowEntity_m, only: JObject, WorkFlowEntity_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => WorkFlowEntity_jnew_0()
end function

