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
! package org.allbinary.logic.visual.transform.info
module TransformInfoHttp_m
  use JR_m
  use HashMap_m
  use AbContext_m
  use StoreFrontData_m
  use FREEBLISKET_PATH_GLOBALS_m
  use URLGLOBALS_m
  use RequestParams_m
  use WeblisketSessionInterface_m
  use LogUtil_m
  use AbSqlData_m
  use AbPath_m
  use StringValidationUtil_m
  use TransformInfoObjectConfig_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use TransformInfo_m
  use TransformInfoHttpInterface_m
  use TransformInfoData_m
  implicit none

  type, extends(TransformInfo) :: TransformInfoHttp
    class(AbContext), pointer :: f_abContext => null()
  contains
    procedure :: jm_set_1 => TransformInfoHttp_jm_set_1
    procedure :: jm_getWeblisketSession_0 => TransformInfoHttp_jm_getWeblisketSession_0
    procedure :: jm_getPageContext_0 => TransformInfoHttp_jm_getPageContext_0
    procedure :: jm_getPropertiesHashMap_0 => TransformInfoHttp_jm_getPropertiesHashMap_0
    procedure :: jm_getTemplateFilePath_0 => TransformInfoHttp_jm_getTemplateFilePath_0
    procedure :: jm_getObjectConfigFilePath_0 => TransformInfoHttp_jm_getObjectConfigFilePath_0
    procedure :: jm_getDataFilePath_0 => TransformInfoHttp_jm_getDataFilePath_0
  end type

  ! TransformInfoHttp used as a TransformInfoHttpInterface
  type, extends(TransformInfoHttpInterface) :: TransformInfoHttp_jas_TransformInfoHttpInterface
    class(TransformInfoHttp), pointer :: jtarget => null()
  contains
    procedure :: jm_getWeblisketSession_0 => TransformInfoHttp_jas_TransformInfoHttpInterface_jm_ge_197696d1
    procedure :: jm_getPageContext_0 => TransformInfoHttp_jas_TransformInfoHttpInterface_jm_ge_279fdb0f
    procedure :: jm_getPropertiesHashMap_0 => TransformInfoHttp_jas_TransformInfoHttpInterface_jm_ge_fab2826a
  end type


contains

  function TransformInfoHttp_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformInfoHttp), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformInfoHttp)
      jresult => object
    class is (TransformInfoHttp_jas_TransformInfoHttpInterface)
      jresult => object%jtarget
    end select
  end function

  function TransformInfoHttp_jas_TransformInfoHttpInterface_jnew(object) result(jresult)
    class(TransformInfoHttp), target :: object
    class(TransformInfoHttp_jas_TransformInfoHttpInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'TransformInfoHttp'
    jresult%jtarget => object
  end function

  recursive function TransformInfoHttp_jas_TransformInfoHttpInterface_jm_ge_197696d1(this) result(jresult)
    class(TransformInfoHttp_jas_TransformInfoHttpInterface), target :: this
    class(WeblisketSessionInterface), pointer :: jresult
    jresult => this%jtarget%jm_getWeblisketSession_0()
  end function

  recursive function TransformInfoHttp_jas_TransformInfoHttpInterface_jm_ge_279fdb0f(this) result(jresult)
    class(TransformInfoHttp_jas_TransformInfoHttpInterface), target :: this
    class(PageContext), pointer :: jresult
    jresult => this%jtarget%jm_getPageContext_0()
  end function

  recursive function TransformInfoHttp_jas_TransformInfoHttpInterface_jm_ge_fab2826a(this) result(jresult)
    class(TransformInfoHttp_jas_TransformInfoHttpInterface), target :: this
    class(HashMap), pointer :: jresult
    jresult => this%jtarget%jm_getPropertiesHashMap_0()
  end function

  recursive function TransformInfoHttp_jnew_3(j_propertiesHashMap, j_pageContext, j_crud) result(this)
    class(HashMap), target, optional :: j_propertiesHashMap
    class(PageContext), target, optional :: j_pageContext
    logical, value :: j_crud
    class(TransformInfoHttp), pointer :: this
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'TransformInfoHttp'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        continue ! super()
        this%f_abContext => AbContext_jnew_2(j_propertiesHashMap, j_pageContext)
        associate (jstatic_N71521 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N71521%jm_contains_1(jtemp1%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('Properties HashMap: ' // j_propertiesHashMap%jm_toString_0()), this, 'Constructor(HashMap, PageContext, boolean)')
        end if
        end associate
        call this%jm_override_1(j_propertiesHashMap)
  end function

  recursive function TransformInfoHttp_jnew_3b(j_request, j_propertiesHashMap, j_pageContext) result(this)
    class(HttpServletRequest), target, optional :: j_request
    class(HashMap), target, optional :: j_propertiesHashMap
    class(PageContext), target, optional :: j_pageContext
    class(TransformInfoHttp), pointer :: this
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(RequestParams), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'TransformInfoHttp'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        continue ! super()
        this%f_abContext => AbContext_jnew_2(j_propertiesHashMap, j_pageContext)
        associate (jstatic_N71809 => LogConfigTypes_jstatic_LOGGING())
        jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N71809%jm_contains_1(jtemp2%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('Properties HashMap: ' // j_propertiesHashMap%jm_toString_0()), this, 'Constructor(HttpServletRequest, HashMap, PageContext)')
        end if
        end associate
        jtemp3 => RequestParams_jnew_1(HttpServletRequest_jcast(j_request))
        call this%jm_set_1(jtemp3%jm_toHashMap_0())
        call this%jm_override_1(j_propertiesHashMap)
  end function

  recursive function TransformInfoHttp_jnew_3c(j_databaseHashMap, j_propertiesHashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_databaseHashMap
    class(HashMap), target, optional :: j_propertiesHashMap
    class(PageContext), target, optional :: j_pageContext
    class(TransformInfoHttp), pointer :: this
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'TransformInfoHttp'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        continue ! super()
        this%f_abContext => AbContext_jnew_2(j_propertiesHashMap, j_pageContext)
        associate (jstatic_N72158 => LogConfigTypes_jstatic_LOGGING())
        jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N72158%jm_contains_1(jtemp4%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('Properties HashMap: ' // j_propertiesHashMap%jm_toString_0()), this, 'Constructor(HashMap, HashMap, PageContext)')
        end if
        end associate
        call this%jm_set_1(j_databaseHashMap)
  end function

  recursive function TransformInfoHttp_jnew_2(j_propertiesHashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_propertiesHashMap
    class(PageContext), target, optional :: j_pageContext
    class(TransformInfoHttp), pointer :: this
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'TransformInfoHttp'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        continue ! super()
        this%f_abContext => AbContext_jnew_2(j_propertiesHashMap, j_pageContext)
        associate (jstatic_N72450 => LogConfigTypes_jstatic_LOGGING())
        jtemp5 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N72450%jm_contains_1(jtemp5%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('Properties HashMap: ' // j_propertiesHashMap%jm_toString_0()), this, 'Constructor(HashMap, PageContext)')
        end if
        end associate
        call this%jm_set_1(j_propertiesHashMap)
  end function

  recursive function TransformInfoHttp_jnew_1(j_parentViewOfThisTransformInfoInterface) result(this)
    class(TransformInfoHttp), target, optional :: j_parentViewOfThisTransformInfoInterface
    class(TransformInfoHttp), pointer :: this
    allocate(this)
    this%jclass = 'TransformInfoHttp'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        continue ! super()
        this%f_abContext => AbContext_jnew_2(j_parentViewOfThisTransformInfoInterface%jm_getPropertiesHashMap_0(), j_parentViewOfThisTransformInfoInterface%jm_getPageContext_0())
  end function

  recursive subroutine TransformInfoHttp_jm_set_1(this, j_hashMap)
    class(TransformInfoHttp), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(TransformInfoData), pointer :: j_transformInfoData
    class(StringValidationUtil), pointer :: j_stringValidationUtil
    character(len=:), allocatable :: j_objectConfigString
    class(LogConfigTypeFactory), pointer :: jtemp6
    class(StoreFrontData), pointer :: jtemp7
    class(TransformInfoObjectConfig), pointer :: jtemp8
    class(LogConfigTypeFactory), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N72794 => LogConfigTypes_jstatic_LOGGING())
        jtemp6 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N72794%jm_contains_1(jtemp6%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('Properties HashMap: ' // j_hashMap%jm_toString_0()), this, 'set()')
        end if
        end associate
        j_transformInfoData => TransformInfoData_jm_getInstance_0()
        call this%jm_setName_1(JR_toString(j_hashMap%jm_get_1(j_transformInfoData%f_NAME)))
        jtemp7 => StoreFrontData_jm_getInstance_0()
        call this%jm_setStoreName_1(JR_toString(j_hashMap%jm_get_1(jtemp7%f_NAME)))
        call this%jm_setObjectFile_1(JR_toString(j_hashMap%jm_get_1(j_transformInfoData%f_OBJECTFILENAME)))
        call this%jm_setObject_1(JR_toString(j_hashMap%jm_get_1(j_transformInfoData%f_OBJECT)))
        j_stringValidationUtil => StringValidationUtil_jm_getInstance_0()
        j_objectConfigString = JR_toString(j_hashMap%jm_get_1(j_transformInfoData%f_OBJECTCONFIG))
        if (j_stringValidationUtil%jm_isValidRequired_3(j_objectConfigString, 10, AbSqlData_jstatic_MAXBLOB())) then
            call this%jm_setObjectConfig_1(j_objectConfigString)
        else
            jtemp8 => TransformInfoObjectConfig_jnew_1(this)
            call this%jm_setObjectConfig_1(jtemp8%jm_toString_0())
        end if
        if ((.not. j_stringValidationUtil%jm_isEmpty_1(JR_toString(j_hashMap%jm_get_1(j_transformInfoData%f_OBJECTCONFIGFILENAME))))) then
            call this%jm_setObjectConfigFile_1(JR_toString(j_hashMap%jm_get_1(j_transformInfoData%f_OBJECTCONFIGFILENAME)))
        end if
        call this%jm_setTemplateFile_1(JR_toString(j_hashMap%jm_get_1(j_transformInfoData%f_TEMPLATEFILENAME)))
        call this%jm_setTemplate_1(JR_toString(j_hashMap%jm_get_1(j_transformInfoData%f_TEMPLATE)))
        call this%jm_setDataFile_1(JR_toString(j_hashMap%jm_get_1(j_transformInfoData%f_DATAFILENAME)))
        call this%jm_setData_1(JR_toString(j_hashMap%jm_get_1(j_transformInfoData%f_DATA)))
        associate (jstatic_N73884 => LogConfigTypes_jstatic_LOGGING())
        jtemp9 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N73884%jm_contains_1(jtemp9%f_TAGHELPERFACTORY)) then
            call this%f_logUtil%jm_putF_3(this%jm_log_0(), this, 'set()')
        end if
        end associate
  end subroutine

  recursive function TransformInfoHttp_jm_getWeblisketSession_0(this) result(jresult)
    class(TransformInfoHttp), target :: this
    class(WeblisketSessionInterface), pointer :: jresult
        jresult => this%f_abContext%jm_getWeblisketSession_0()
        return
  end function

  recursive function TransformInfoHttp_jm_getPageContext_0(this) result(jresult)
    class(TransformInfoHttp), target :: this
    class(PageContext), pointer :: jresult
        jresult => this%f_abContext%jm_getPageContext_0()
        return
  end function

  recursive function TransformInfoHttp_jm_getPropertiesHashMap_0(this) result(jresult)
    class(TransformInfoHttp), target :: this
    class(HashMap), pointer :: jresult
        jresult => this%f_abContext%jm_getPropertiesHashMap_0()
        return
  end function

  recursive function TransformInfoHttp_jm_getTemplateFilePath_0(this) result(jresult)
    class(TransformInfoHttp), target :: this
    class(AbPath), pointer :: jresult
    class(FREEBLISKET_PATH_GLOBALS), pointer :: jtemp10
        jtemp10 => FREEBLISKET_PATH_GLOBALS_jm_getInstance_0()
        jresult => AbPath_jnew_2((URLGLOBALS_jm_getMainPath_0() // jtemp10%f_XSLPATH), this%jm_getTemplateFile_0())
        return
  end function

  recursive function TransformInfoHttp_jm_getObjectConfigFilePath_0(this) result(jresult)
    class(TransformInfoHttp), target :: this
    class(AbPath), pointer :: jresult
    class(FREEBLISKET_PATH_GLOBALS), pointer :: jtemp11
        jtemp11 => FREEBLISKET_PATH_GLOBALS_jm_getInstance_0()
        jresult => AbPath_jnew_2((URLGLOBALS_jm_getMainPath_0() // jtemp11%f_XSLPATH), this%jm_getObjectConfigFile_0())
        return
  end function

  recursive function TransformInfoHttp_jm_getDataFilePath_0(this) result(jresult)
    class(TransformInfoHttp), target :: this
    class(AbPath), pointer :: jresult
    class(FREEBLISKET_PATH_GLOBALS), pointer :: jtemp12
        jtemp12 => FREEBLISKET_PATH_GLOBALS_jm_getInstance_0()
        jresult => AbPath_jnew_2((URLGLOBALS_jm_getMainPath_0() // jtemp12%f_XSLPATH), this%jm_getDataFile_0())
        return
  end function
end module TransformInfoHttp_m

