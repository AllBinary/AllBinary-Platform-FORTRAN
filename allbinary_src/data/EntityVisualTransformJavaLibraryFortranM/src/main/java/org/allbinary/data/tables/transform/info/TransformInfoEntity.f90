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
! package org.allbinary.data.tables.transform.info
module TransformInfoEntity_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use StoreFrontData_m
  use EntryData_m
  use UserDbInitInfo_m
  use DomDocumentHelper_m
  use StdUtil_m
  use LogUtil_m
  use AbSqlBean_m
  use Encoder_m
  use StringMaker_m
  use AbeClientInformationInterface_m
  use ServiceClientInformationInterfaceFactory_m
  use TransformInfoData_m
  use TransformInfoFactoryInterface_m
  use TransformInfoInterface_m
  use TransformInfoObjectConfigAndManipulatorFactoryBase_m
  use TransformInfoObjectConfigGeneratorFactoryInterface_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use TransformInfoEntityInterface_m
  implicit none

  type, extends(AbSqlBean) :: TransformInfoEntity
    class(AbeClientInformationInterface), pointer :: f_abeClientInformation => null()
    class(TransformInfoFactoryInterface), pointer :: f_transformInfoFactoryInterface => null()
    class(TransformInfoObjectConfigAndManipulatorFactoryBase), pointer :: f_transformInfoObjectConfigAndManipulatorFactoryInterface => null()
    class(TransformInfoObjectConfigGeneratorFactoryInterface), pointer :: f_transformInfoObjectConfigGeneratorFactoryInterface => null()
  contains
    procedure :: jm_insert_1 => TransformInfoEntity_jm_insert_1
    procedure :: jm_delete_1 => TransformInfoEntity_jm_delete_1
    procedure :: jm_get_3 => TransformInfoEntity_jm_get_3
    procedure :: jm_getObjectConfigs_1 => TransformInfoEntity_jm_getObjectConfigs_1
    procedure :: jm_getNames_1 => TransformInfoEntity_jm_getNames_1
    procedure :: jm_createTableStatement_0 => TransformInfoEntity_jm_createTableStatement_0
    procedure :: jm_createTable_0 => TransformInfoEntity_jm_createTable_0
    procedure :: jm_update_1 => TransformInfoEntity_jm_update_1
    procedure :: jm_dropTable_0 => TransformInfoEntity_jm_dropTable_0
  end type

  ! TransformInfoEntity used as a TransformInfoEntityInterface
  type, extends(TransformInfoEntityInterface) :: TransformInfoEntity_jas_TransformInfoEntityInterface
    class(TransformInfoEntity), pointer :: jtarget => null()
  contains
    procedure :: jm_insert_1 => TransformInfoEntity_jas_TransformInfoEntityInterface_j_c9347429
    procedure :: jm_delete_1 => TransformInfoEntity_jas_TransformInfoEntityInterface_j_d9c5429b
    procedure :: jm_get_3 => TransformInfoEntity_jas_TransformInfoEntityInterface_jm_get_3
    procedure :: jm_getObjectConfigs_1 => TransformInfoEntity_jas_TransformInfoEntityInterface_j_e80ee8ac
    procedure :: jm_getNames_1 => TransformInfoEntity_jas_TransformInfoEntityInterface_j_b8bdd542
    procedure :: jm_update_1 => TransformInfoEntity_jas_TransformInfoEntityInterface_j_f7bea639
  end type


contains

  function TransformInfoEntity_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformInfoEntity), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformInfoEntity)
      jresult => object
    class is (TransformInfoEntity_jas_TransformInfoEntityInterface)
      jresult => object%jtarget
    end select
  end function

  function TransformInfoEntity_jas_TransformInfoEntityInterface_jnew(object) result(jresult)
    class(TransformInfoEntity), target :: object
    class(TransformInfoEntity_jas_TransformInfoEntityInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'TransformInfoEntity'
    jresult%jtarget => object
  end function

  recursive subroutine TransformInfoEntity_jas_TransformInfoEntityInterface_j_c9347429(this, j_values)
    class(TransformInfoEntity_jas_TransformInfoEntityInterface), target :: this
    class(BasicArrayList), target, optional :: j_values
    call this%jtarget%jm_insert_1(j_values)
  end subroutine

  recursive subroutine TransformInfoEntity_jas_TransformInfoEntityInterface_j_d9c5429b(this, j_name)
    class(TransformInfoEntity_jas_TransformInfoEntityInterface), target :: this
    character(len=*), intent(in) :: j_name
    call this%jtarget%jm_delete_1(j_name)
  end subroutine

  recursive function TransformInfoEntity_jas_TransformInfoEntityInterface_jm_get_3(this, j_name, j_propertiesHashMap, j_pageContext) result(jresult)
    class(TransformInfoEntity_jas_TransformInfoEntityInterface), target :: this
    character(len=*), intent(in) :: j_name
    class(HashMap), target, optional :: j_propertiesHashMap
    class(PageContext), target, optional :: j_pageContext
    class(TransformInfoInterface), pointer :: jresult
    jresult => this%jtarget%jm_get_3(j_name, j_propertiesHashMap, j_pageContext)
  end function

  recursive function TransformInfoEntity_jas_TransformInfoEntityInterface_j_e80ee8ac(this, j_storeName) result(jresult)
    class(TransformInfoEntity_jas_TransformInfoEntityInterface), target :: this
    character(len=*), intent(in) :: j_storeName
    class(BasicArrayList), pointer :: jresult
    jresult => this%jtarget%jm_getObjectConfigs_1(j_storeName)
  end function

  recursive function TransformInfoEntity_jas_TransformInfoEntityInterface_j_b8bdd542(this, j_storeName) result(jresult)
    class(TransformInfoEntity_jas_TransformInfoEntityInterface), target :: this
    character(len=*), intent(in) :: j_storeName
    class(BasicArrayList), pointer :: jresult
    jresult => this%jtarget%jm_getNames_1(j_storeName)
  end function

  recursive subroutine TransformInfoEntity_jas_TransformInfoEntityInterface_j_f7bea639(this, j_updatedValues)
    class(TransformInfoEntity_jas_TransformInfoEntityInterface), target :: this
    class(HashMap), target, optional :: j_updatedValues
    call this%jtarget%jm_update_1(j_updatedValues)
  end subroutine

  recursive function TransformInfoEntity_jnew_3(j_transformInfoObjectConfigGeneratorFactoryInterface, j_transformInfoObjectConfigAndManipulatorFactoryInterface, j_transformInfoFactoryInterface) result(this)
    class(TransformInfoObjectConfigGeneratorFactoryInterface), target, optional :: j_transformInfoObjectConfigGeneratorFactoryInterface
    class(TransformInfoObjectConfigAndManipulatorFactoryBase), target, optional :: j_transformInfoObjectConfigAndManipulatorFactoryInterface
    class(TransformInfoFactoryInterface), target, optional :: j_transformInfoFactoryInterface
    class(TransformInfoEntity), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'TransformInfoEntity'
    this%f_tableName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_tableName = 'transforminfo'
    this%f_abeClientInformation => ServiceClientInformationInterfaceFactory_jm_getInstance_0()
    
    
    
        continue ! super()
        call this%jm_setTableName_1(this%f_tableName)
        this%f_transformInfoObjectConfigGeneratorFactoryInterface => j_transformInfoObjectConfigGeneratorFactoryInterface
        this%f_transformInfoObjectConfigAndManipulatorFactoryInterface => j_transformInfoObjectConfigAndManipulatorFactoryInterface
        this%f_transformInfoFactoryInterface => j_transformInfoFactoryInterface
  end function

  recursive subroutine TransformInfoEntity_jm_insert_1(this, j_values)
    class(TransformInfoEntity), target :: this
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
            associate (jstatic_N75128 => LogConfigTypes_jstatic_LOGGING())
            jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N75128%jm_contains_1(jtemp1%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, this%f_INSERT)
            end if
            end associate
  end subroutine

  recursive subroutine TransformInfoEntity_jm_delete_1(this, j_value)
    class(TransformInfoEntity), target :: this
    character(len=*), intent(in) :: j_value
    class(TransformInfoData), pointer :: jtemp3
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp3 => TransformInfoData_jm_getInstance_0()
            call this%AbSqlBean%jm_deleteWhere_2(jtemp3%f_NAME, j_value)
            associate (jstatic_N75509 => LogConfigTypes_jstatic_LOGGING())
            jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N75509%jm_contains_1(jtemp4%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_SUCCESS, this, this%f_commonStrings%f_delete)
            end if
            end associate
  end subroutine

  recursive function TransformInfoEntity_jm_get_3(this, j_name, j_propertiesHashMap, j_pageContext) result(jresult)
    class(TransformInfoEntity), target :: this
    character(len=*), intent(in) :: j_name
    class(HashMap), target, optional :: j_propertiesHashMap
    class(PageContext), target, optional :: j_pageContext
    class(TransformInfoInterface), pointer :: jresult
    class(TransformInfoData), pointer :: j_transformInfoData
    class(HashMap), pointer :: j_keysAndValues
    class(HashMap), pointer :: j_hashMap
    class(JObject), pointer :: j_anyType
    character(len=:), allocatable :: j_string
    class(JObject), pointer :: j_objectData
    class(StdUtil), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_transformInfoData => TransformInfoData_jm_getInstance_0()
        jtemp6 => StdUtil_jm_getInstance_0()
        j_keysAndValues => jtemp6%jm_createHashMap_0()
        jdiscardRef => j_keysAndValues%jm_put_2(j_transformInfoData%f_NAME, j_name)
        j_hashMap => this%AbSqlBean%jm_getRow_1(j_keysAndValues)
        if (associated(j_hashMap)) then
            j_anyType => j_hashMap%jm_get_1(j_transformInfoData%f_OBJECTCONFIG)
            if (associated(j_anyType)) then
                j_string = j_anyType
                jdiscardRef => j_hashMap%jm_put_2(j_transformInfoData%f_OBJECTCONFIG, Encoder_jm_decode_1(j_string))
            end if
            j_objectData => j_hashMap%jm_get_1(j_transformInfoData%f_DATA)
            if (associated(j_objectData)) then
                j_string = j_objectData
                jdiscardRef => j_hashMap%jm_put_2(j_transformInfoData%f_DATA, Encoder_jm_decode_1(j_string))
            end if
            jresult => this%f_transformInfoFactoryInterface%jm_getInstance_3(j_hashMap, j_propertiesHashMap, j_pageContext)
            return
        else
            jresult => null()
            return
        end if
  end function

  recursive function TransformInfoEntity_jm_getObjectConfigs_1(this, j_storeName) result(jresult)
    class(TransformInfoEntity), target :: this
    character(len=*), intent(in) :: j_storeName
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_objectConfigVector
    class(BasicArrayList), pointer :: j_objectConfigColumnVector
    integer(4) :: j_size
    character(len=:), allocatable :: j_objectConfigString
    integer(4) :: j_i
    class(TransformInfoData), pointer :: jtemp7
    class(StoreFrontData), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_objectConfigVector => BasicArrayListD_jnew_0()
        jtemp7 => TransformInfoData_jm_getInstance_0()
        jtemp8 => StoreFrontData_jm_getInstance_0()
        j_objectConfigColumnVector => this%jm_getColumnWhere_3(jtemp7%f_OBJECTCONFIG, jtemp8%f_NAME, j_storeName)
        j_size = j_objectConfigColumnVector%jm_size_0()
        j_i = 0
        do while ((j_i < j_size))
            j_objectConfigString = JR_toString(j_objectConfigColumnVector%jm_get_1(j_i))
            j_objectConfigString = Encoder_jm_decode_1(j_objectConfigString)
            jdiscardBoolean = j_objectConfigVector%jm_add_1(this%f_transformInfoObjectConfigAndManipulatorFactoryInterface%jm_getInstance_3(this%f_abeClientInformation, TransformInfoInterface_jcast(this), DomDocumentHelper_jm_create_1(j_objectConfigString)))
            j_i = j_i + 1
        end do
        jresult => j_objectConfigVector
        return
  end function

  recursive function TransformInfoEntity_jm_getNames_1(this, j_storeName) result(jresult)
    class(TransformInfoEntity), target :: this
    character(len=*), intent(in) :: j_storeName
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_viewNameVector
    class(BasicArrayList), pointer :: j_columnVector
    integer(4) :: j_size
    character(len=:), allocatable :: j_viewNameString
    integer(4) :: j_i
    class(TransformInfoData), pointer :: jtemp9
    class(StoreFrontData), pointer :: jtemp10
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_viewNameVector => BasicArrayListD_jnew_0()
        jtemp9 => TransformInfoData_jm_getInstance_0()
        jtemp10 => StoreFrontData_jm_getInstance_0()
        j_columnVector => this%jm_getColumnWhere_3(jtemp9%f_NAME, jtemp10%f_NAME, j_storeName)
        j_size = j_columnVector%jm_size_0()
        j_i = 0
        do while ((j_i < j_size))
            j_viewNameString = JR_toString(j_columnVector%jm_get_1(j_i))
            jdiscardBoolean = j_viewNameVector%jm_add_1(JR_boxString(j_viewNameString))
            j_i = j_i + 1
        end do
        jresult => j_viewNameVector
        return
  end function

  recursive function TransformInfoEntity_jm_createTableStatement_0(this) result(jresult)
    class(TransformInfoEntity), target :: this
    character(len=:), allocatable :: jresult
    class(TransformInfoData), pointer :: j_transformInfoData
    class(StringMaker), pointer :: j_stringBuffer
    class(StoreFrontData), pointer :: jtemp11
    class(EntryData), pointer :: jtemp12
    class(EntryData), pointer :: jtemp13
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_transformInfoData => TransformInfoData_jm_getInstance_0()
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_CREATE_TABLE)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_tableName)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_START)
        jdiscardRef => j_stringBuffer%jm_append_1(j_transformInfoData%f_NAME)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jtemp11 => StoreFrontData_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp11%f_NAME)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(j_transformInfoData%f_OBJECTFILENAME)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(j_transformInfoData%f_OBJECT)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_BLOB_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(j_transformInfoData%f_OBJECTCONFIGFILENAME)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(j_transformInfoData%f_OBJECTCONFIG)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_BLOB_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(j_transformInfoData%f_TEMPLATEFILENAME)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(j_transformInfoData%f_TEMPLATE)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_BLOB_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(j_transformInfoData%f_DATAFILENAME)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_CHAR_COLUMN_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(j_transformInfoData%f_DATA)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_BLOB_NOT_NULL)
        jtemp12 => EntryData_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp12%f_LASTMODIFIED)
        jtemp13 => EntryData_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp13%f_TIMECREATED)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlTypeStrings%f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_PRIMARY_KEY)
        jdiscardRef => j_stringBuffer%jm_append_1(j_transformInfoData%f_NAME)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_sqlStrings%f_END)
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive function TransformInfoEntity_jm_createTable_0(this) result(jresult)
    class(TransformInfoEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_createTable_1(this%jm_createTableStatement_0())
        return
  end function

  recursive subroutine TransformInfoEntity_jm_update_1(this, j_updatedValues)
    class(TransformInfoEntity), target :: this
    class(HashMap), target, optional :: j_updatedValues
    class(TransformInfoData), pointer :: jtemp14
    class(TransformInfoData), pointer :: jtemp15
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp15 => TransformInfoData_jm_getInstance_0()
        jtemp14 => TransformInfoData_jm_getInstance_0()
        call this%AbSqlBean%jm_updateWhere_3(jtemp14%f_NAME, JR_toString(j_updatedValues%jm_get_1(jtemp15%f_NAME)), j_updatedValues)
  end subroutine

  recursive function TransformInfoEntity_jm_dropTable_0(this) result(jresult)
    class(TransformInfoEntity), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%AbSqlBean%jm_dropTable_0()
        return
  end function
end module TransformInfoEntity_m

