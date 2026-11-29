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
! package tags.transform.info
module TransformInfoTag_m
  use JR_m
  use TagHelperFactoryInterface_m
  use StoreFrontData_m
  use AbResponseHandler_m
  use LogUtil_m
  use OutputTypeData_m
  use TransformInfoData_m
  use TransformInfoRequestHelperFactory_m
  use ModifyTag_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  implicit none

  type, extends(ModifyTag) :: TransformInfoTag
    character(len=:), allocatable :: f_name
    character(len=:), allocatable :: f_storeName
    character(len=:), allocatable :: f_objectFile
    character(len=:), allocatable :: f_anyType
    character(len=:), allocatable :: f_objectConfigFile
    character(len=:), allocatable :: f_objectConfig
    character(len=:), allocatable :: f_templateFile
    character(len=:), allocatable :: f_template
    character(len=:), allocatable :: f_dataFile
    character(len=:), allocatable :: f_data
    character(len=:), allocatable :: f_type
  contains
    procedure :: jm_setName_1 => TransformInfoTag_jm_setName_1
    procedure :: jm_setStoreName_1 => TransformInfoTag_jm_setStoreName_1
    procedure :: jm_setObjectFile_1 => TransformInfoTag_jm_setObjectFile_1
    procedure :: jm_setObject_1 => TransformInfoTag_jm_setObject_1
    procedure :: jm_setTemplateFile_1 => TransformInfoTag_jm_setTemplateFile_1
    procedure :: jm_setTemplate_1 => TransformInfoTag_jm_setTemplate_1
    procedure :: jm_setDataFile_1 => TransformInfoTag_jm_setDataFile_1
    procedure :: jm_setData_1 => TransformInfoTag_jm_setData_1
    procedure :: jm_setObjectConfigFile_1 => TransformInfoTag_jm_setObjectConfigFile_1
    procedure :: jm_setObjectConfig_1 => TransformInfoTag_jm_setObjectConfig_1
    procedure :: jm_setType_1 => TransformInfoTag_jm_setType_1
    procedure :: jm_getName_0 => TransformInfoTag_jm_getName_0
    procedure :: jm_getObjectFile_0 => TransformInfoTag_jm_getObjectFile_0
    procedure :: jm_doStartTag_0 => TransformInfoTag_jm_doStartTag_0
  end type


contains

  function TransformInfoTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformInfoTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformInfoTag)
      jresult => object
    end select
  end function

  recursive function TransformInfoTag_jnew_0() result(this)
    class(TransformInfoTag), pointer :: this
    allocate(this)
    this%jclass = 'TransformInfoTag'
    this%f_name = ''
    this%f_storeName = ''
    this%f_objectFile = ''
    this%f_anyType = ''
    this%f_objectConfigFile = ''
    this%f_objectConfig = ''
    this%f_templateFile = ''
    this%f_template = ''
    this%f_dataFile = ''
    this%f_data = ''
    this%f_type = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
    
    
    
    
    
    
    
    
        continue ! super()
  end function

  recursive function TransformInfoTag_jnew_1(j_tagHelperFactoryInterface) result(this)
    class(TagHelperFactoryInterface), target, optional :: j_tagHelperFactoryInterface
    class(TransformInfoTag), pointer :: this
    allocate(this)
    this%jclass = 'TransformInfoTag'
    this%f_name = ''
    this%f_storeName = ''
    this%f_objectFile = ''
    this%f_anyType = ''
    this%f_objectConfigFile = ''
    this%f_objectConfig = ''
    this%f_templateFile = ''
    this%f_template = ''
    this%f_dataFile = ''
    this%f_data = ''
    this%f_type = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
    
    
    
    
    
    
    
    
        continue ! super()
  end function

  recursive subroutine TransformInfoTag_jm_setName_1(this, j_value)
    class(TransformInfoTag), target :: this
    character(len=*), intent(in) :: j_value
    class(HashMap), pointer :: jtemp1
    class(TransformInfoData), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_name = j_value
        jtemp2 => TransformInfoData_jm_getInstance_0()
        jtemp1 => this%jm_getPropertiesHashMap_0()
        jdiscardRef => jtemp1%jm_put_2(jtemp2%f_NAME, this%f_name)
  end subroutine

  recursive subroutine TransformInfoTag_jm_setStoreName_1(this, j_value)
    class(TransformInfoTag), target :: this
    character(len=*), intent(in) :: j_value
    class(HashMap), pointer :: jtemp3
    class(StoreFrontData), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_storeName = j_value
        jtemp4 => StoreFrontData_jm_getInstance_0()
        jtemp3 => this%jm_getPropertiesHashMap_0()
        jdiscardRef => jtemp3%jm_put_2(jtemp4%f_NAME, this%f_storeName)
  end subroutine

  recursive subroutine TransformInfoTag_jm_setObjectFile_1(this, j_value)
    class(TransformInfoTag), target :: this
    character(len=*), intent(in) :: j_value
    class(HashMap), pointer :: jtemp5
    class(TransformInfoData), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_objectFile = j_value
        jtemp6 => TransformInfoData_jm_getInstance_0()
        jtemp5 => this%jm_getPropertiesHashMap_0()
        jdiscardRef => jtemp5%jm_put_2(jtemp6%f_OBJECTFILENAME, this%f_objectFile)
  end subroutine

  recursive subroutine TransformInfoTag_jm_setObject_1(this, j_value)
    class(TransformInfoTag), target :: this
    character(len=*), intent(in) :: j_value
    class(HashMap), pointer :: jtemp7
    class(TransformInfoData), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_anyType = j_value
        jtemp8 => TransformInfoData_jm_getInstance_0()
        jtemp7 => this%jm_getPropertiesHashMap_0()
        jdiscardRef => jtemp7%jm_put_2(jtemp8%f_OBJECT, this%f_anyType)
  end subroutine

  recursive subroutine TransformInfoTag_jm_setTemplateFile_1(this, j_value)
    class(TransformInfoTag), target :: this
    character(len=*), intent(in) :: j_value
    class(HashMap), pointer :: jtemp9
    class(TransformInfoData), pointer :: jtemp10
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_templateFile = j_value
        jtemp10 => TransformInfoData_jm_getInstance_0()
        jtemp9 => this%jm_getPropertiesHashMap_0()
        jdiscardRef => jtemp9%jm_put_2(jtemp10%f_TEMPLATEFILENAME, this%f_templateFile)
  end subroutine

  recursive subroutine TransformInfoTag_jm_setTemplate_1(this, j_value)
    class(TransformInfoTag), target :: this
    character(len=*), intent(in) :: j_value
    class(HashMap), pointer :: jtemp11
    class(TransformInfoData), pointer :: jtemp12
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_template = j_value
        jtemp12 => TransformInfoData_jm_getInstance_0()
        jtemp11 => this%jm_getPropertiesHashMap_0()
        jdiscardRef => jtemp11%jm_put_2(jtemp12%f_TEMPLATE, this%f_template)
  end subroutine

  recursive subroutine TransformInfoTag_jm_setDataFile_1(this, j_value)
    class(TransformInfoTag), target :: this
    character(len=*), intent(in) :: j_value
    class(HashMap), pointer :: jtemp13
    class(TransformInfoData), pointer :: jtemp14
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_dataFile = j_value
        jtemp14 => TransformInfoData_jm_getInstance_0()
        jtemp13 => this%jm_getPropertiesHashMap_0()
        jdiscardRef => jtemp13%jm_put_2(jtemp14%f_DATAFILENAME, this%f_dataFile)
  end subroutine

  recursive subroutine TransformInfoTag_jm_setData_1(this, j_value)
    class(TransformInfoTag), target :: this
    character(len=*), intent(in) :: j_value
    class(HashMap), pointer :: jtemp15
    class(TransformInfoData), pointer :: jtemp16
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_data = j_value
        jtemp16 => TransformInfoData_jm_getInstance_0()
        jtemp15 => this%jm_getPropertiesHashMap_0()
        jdiscardRef => jtemp15%jm_put_2(jtemp16%f_DATA, this%f_data)
  end subroutine

  recursive subroutine TransformInfoTag_jm_setObjectConfigFile_1(this, j_value)
    class(TransformInfoTag), target :: this
    character(len=*), intent(in) :: j_value
    class(HashMap), pointer :: jtemp17
    class(TransformInfoData), pointer :: jtemp18
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_objectConfigFile = j_value
        jtemp18 => TransformInfoData_jm_getInstance_0()
        jtemp17 => this%jm_getPropertiesHashMap_0()
        jdiscardRef => jtemp17%jm_put_2(jtemp18%f_OBJECTCONFIGFILENAME, this%f_objectConfigFile)
  end subroutine

  recursive subroutine TransformInfoTag_jm_setObjectConfig_1(this, j_value)
    class(TransformInfoTag), target :: this
    character(len=*), intent(in) :: j_value
    class(HashMap), pointer :: jtemp19
    class(TransformInfoData), pointer :: jtemp20
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_objectConfig = j_value
        jtemp20 => TransformInfoData_jm_getInstance_0()
        jtemp19 => this%jm_getPropertiesHashMap_0()
        jdiscardRef => jtemp19%jm_put_2(jtemp20%f_OBJECTCONFIG, this%f_objectConfig)
  end subroutine

  recursive subroutine TransformInfoTag_jm_setType_1(this, j_value)
    class(TransformInfoTag), target :: this
    character(len=*), intent(in) :: j_value
    class(HashMap), pointer :: jtemp21
    class(OutputTypeData), pointer :: jtemp22
    class(LogConfigTypeFactory), pointer :: jtemp23
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_type = j_value
        jtemp22 => OutputTypeData_jm_getInstance_0()
        jtemp21 => this%jm_getPropertiesHashMap_0()
        jdiscardRef => jtemp21%jm_put_2(jtemp22%f_NAME, this%f_type)
        associate (jstatic_N71071 => LogConfigTypes_jstatic_LOGGING())
        jtemp23 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N71071%jm_contains_1(jtemp23%f_JSPTAG)) then
            call this%f_logUtil%jm_putF_3(('TransformInfoTag type set: ' // this%f_type), this, 'setType')
        end if
        end associate
  end subroutine

  recursive function TransformInfoTag_jm_getName_0(this) result(jresult)
    class(TransformInfoTag), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_name
        return
  end function

  recursive function TransformInfoTag_jm_getObjectFile_0(this) result(jresult)
    class(TransformInfoTag), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_objectFile
        return
  end function

  recursive function TransformInfoTag_jm_doStartTag_0(this) result(jresult)
    class(TransformInfoTag), target :: this
    integer(4) :: jresult
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jresult = this%ModifyTag%jm_doStartTag_0()
            return
  end function
end module TransformInfoTag_m

function TransformInfoTag_jnew_0_jext() result(this)
  use TransformInfoTag_m, only: JObject, TransformInfoTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => TransformInfoTag_jnew_0()
end function

