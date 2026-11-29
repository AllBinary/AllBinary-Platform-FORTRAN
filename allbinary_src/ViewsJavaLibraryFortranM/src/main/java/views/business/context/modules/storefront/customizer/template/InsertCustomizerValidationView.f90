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
! package views.business.context.modules.storefront.customizer.template
module InsertCustomizerValidationView_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use TransformInfoEntityBuilder_m
  use RequestParams_m
  use LogUtil_m
  use ValidationComponentInterface_m
  use StringMaker_m
  use StringValidationUtil_m
  use TransformFactory_m
  use TransformInterface_m
  use GeneratorTransformInfoData_m
  use TransformInfo_m
  use TransformInfoData_m
  use TransformInfoInterface_m
  use TransformInfosData_m
  use CommonSeps_m
  use Document_m
  use Node_m
  use HttpStoreComponentView_m
  use InsertTemplateCustomizerTransformInfoObjectConfig_m
  use NoTemplateTransformInfoObjectConfig_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use ValidationOnlyTempUtil_m
  use Boolean_m
  use TransformInfoObjectConfigInterface_m
  use TransformInfoEntity_m
  implicit none

  type, extends(HttpStoreComponentView) :: InsertCustomizerValidationView
    character(len=:), allocatable :: f_viewName
  contains
    procedure :: jm_isValid_0 => InsertCustomizerValidationView_jm_isValid_0
    procedure :: jm_validationInfo_0 => InsertCustomizerValidationView_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => InsertCustomizerValidationView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => InsertCustomizerValidationView_jm_toValidationInfoNode_1
    procedure :: jm_view_0 => InsertCustomizerValidationView_jm_view_0
    procedure :: jm_getTransformInfoInterface_0 => InsertCustomizerValidationView_jm_getTransformInfoInterface_0
  end type

  ! InsertCustomizerValidationView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: InsertCustomizerValidationView_jas_ValidationComponentInterface
    class(InsertCustomizerValidationView), pointer :: jtarget => null()
  end type


contains

  function InsertCustomizerValidationView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InsertCustomizerValidationView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InsertCustomizerValidationView)
      jresult => object
    class is (InsertCustomizerValidationView_jas_ValidationComponentInterface)
      jresult => object%jtarget
    end select
  end function

  function InsertCustomizerValidationView_jas_ValidationComponent_0c943c04(object) result(jresult)
    class(InsertCustomizerValidationView), target :: object
    class(InsertCustomizerValidationView_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'InsertCustomizerValidationView'
    jresult%jtarget => object
  end function

  recursive function InsertCustomizerValidationView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(InsertCustomizerValidationView), pointer :: this
    class(HashMap), pointer :: j_requestHashMap
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(RequestParams), pointer :: jtemp2
    class(TransformInfoData), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'InsertCustomizerValidationView'
    this%f_viewName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        continue ! super()
        associate (jstatic_N72723 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N72723%jm_contains_1(jtemp1%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('View Name: ' // j_transformInfoInterface%jm_getName_0()), this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
        jtemp2 => RequestParams_jnew_1(this%jm_getPageContext_0())
        j_requestHashMap => jtemp2%jm_toHashMap_0()
        jtemp3 => TransformInfoData_jm_getInstance_0()
        this%f_viewName = JR_toString(j_requestHashMap%jm_get_1(jtemp3%f_NAME))
  end function

  recursive function InsertCustomizerValidationView_jm_isValid_0(this) result(jresult)
    class(InsertCustomizerValidationView), target :: this
    logical :: jresult
    logical :: j_isValid
    class(NoTemplateTransformInfoObjectConfig), pointer :: j_objectConfig
    class(BasicArrayList), pointer :: j_componentVector
    integer(4) :: j_size
    class(StringMaker), pointer :: j_stringBuffer
    class(TransformInfo), pointer :: j_transformInfo
    character(len=:), allocatable :: j_transformInfoName
    class(TransformInterface), pointer :: j_componentInterface
    class(InsertTemplateCustomizerTransformInfoObjectConfig), pointer :: j_templateViewObjectConfig
    character(len=:), allocatable :: j_storeName
    integer(4) :: j_endIndex
    character(len=:), allocatable :: j_storePrepend
    character(len=:), allocatable :: j_viewNamePostfix
    class(StringMaker), pointer :: j_newViewNameStringBuffer
    class(CommonSeps), pointer :: j_commonSeps
    class(TransformInfosData), pointer :: j_transformInfosData
    character(len=:), allocatable :: j_newViewName
    class(HashMap), pointer :: j_updatedTransformInfoHashMap
    integer(4) :: j_index
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(StringValidationUtil), pointer :: jtemp5
    class(TransformInfoObjectConfigInterface), pointer :: jtemp6
    class(TransformInfoInterface), pointer :: jtemp7
    class(LogConfigTypeFactory), pointer :: jtemp8
    class(LogConfigTypeFactory), pointer :: jtemp9
    class(TransformFactory), pointer :: jtemp10
    class(JObject), pointer :: jtemp11
    class(JObject), pointer :: jtemp12
    class(TransformInfoInterface), pointer :: jtemp13
    class(LogConfigTypeFactory), pointer :: jtemp14
    class(LogConfigTypeFactory), pointer :: jtemp15
    class(JObject), pointer :: jtemp16
    class(JObject), pointer :: jtemp17
    class(TransformInfoEntity), pointer :: jtemp18
    class(LogConfigTypeFactory), pointer :: jtemp19
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            associate (jstatic_N73059 => LogConfigTypes_jstatic_LOGGING())
            jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N73059%jm_contains_1(jtemp4%f_VIEW)) then
                call this%f_logUtil%jm_putF_3('Started Validation', this, this%f_commonStrings%f_IS_VALID)
            end if
            end associate
            j_isValid = .true.
            jtemp5 => StringValidationUtil_jm_getInstance_0()
            if (jtemp5%jm_isEmpty_1(this%f_viewName)) then
                j_isValid = .false.
            else
                jtemp7 => this%jm_getTransformInfoInterface_0()
                jtemp6 => jtemp7%jm_getObjectConfigInterface_0()
                j_objectConfig => NoTemplateTransformInfoObjectConfig_jnew_2(this%jm_getTransformInfoInterface_0(), jtemp6%jm_toXmlDoc_0())
                j_componentVector => j_objectConfig%jm_getGroupTransforms_0()
                j_size = j_componentVector%jm_size_0()
                associate (jstatic_N73446 => LogConfigTypes_jstatic_LOGGING())
                jtemp8 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N73446%jm_contains_1(jtemp8%f_VIEW)) then
                    j_stringBuffer => StringMaker_jnew_0()
                    jdiscardRef => j_stringBuffer%jm_append_1('Pointing ')
                    jdiscardRef => j_stringBuffer%jm_appendint_1(j_componentVector%jm_size_0())
                    jdiscardRef => j_stringBuffer%jm_append_1(' Components')
                    call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, this%f_commonStrings%f_IS_VALID)
                end if
                end associate
                j_index = 0
                do while ((j_index < j_size))
                    j_transformInfo => TransformInfo_jcast(j_componentVector%jm_get_1(j_index))
                    j_transformInfoName = j_transformInfo%jm_getName_0()
                    associate (jstatic_N73821 => LogConfigTypes_jstatic_LOGGING())
                    jtemp9 => LogConfigTypeFactory_jm_getInstance_0()
                    if (jstatic_N73821%jm_contains_1(jtemp9%f_VIEW)) then
                        call this%f_logUtil%jm_putF_3(('Setting Template Component with ViewName: ' // j_transformInfoName), this, this%f_commonStrings%f_IS_VALID)
                    end if
                    end associate
                    jtemp10 => TransformFactory_jm_getInstance_0()
                    j_componentInterface => jtemp10%jm_getInstance_3(this%f_abeClientInformation, j_transformInfoName, this%jm_getTransformInfoInterface_0())
                    jtemp12 => j_componentInterface%jm_getTransformInfoInterface_0()
                    jtemp11 => jtemp12%jm_getObjectConfigInterface_0()
                    j_templateViewObjectConfig => InsertTemplateCustomizerTransformInfoObjectConfig_jnew_2(j_componentInterface%jm_getTransformInfoInterface_0(), jtemp11%jm_toXmlDoc_0())
                    jtemp13 => this%jm_getTransformInfoInterface_0()
                    j_storeName = jtemp13%jm_getStoreName_0()
                    j_endIndex = (JR_indexOf(this%f_viewName, j_storeName) + len(j_storeName))
                    j_storePrepend = JR_substring(this%f_viewName, 0, j_endIndex)
                    j_viewNamePostfix = JR_substring(this%f_viewName, j_endIndex, len(this%f_viewName))
                    j_newViewNameStringBuffer => StringMaker_jnew_0()
                    jdiscardRef => j_newViewNameStringBuffer%jm_append_1(j_storePrepend)
                    j_commonSeps => CommonSeps_jm_getInstance_0()
                    j_transformInfosData => TransformInfosData_jm_getInstance_0()
                    if ((JR_indexOf(j_transformInfoName, j_transformInfosData%f_SMALL_PREVIEW) >= 0)) then
                        jdiscardRef => j_newViewNameStringBuffer%jm_append_1(j_commonSeps%f_SPACE)
                        jdiscardRef => j_newViewNameStringBuffer%jm_append_1(j_transformInfosData%f_SMALL_PREVIEW)
                    else if ((JR_indexOf(j_transformInfoName, j_transformInfosData%f_PREVIEW) >= 0)) then
                        jdiscardRef => j_newViewNameStringBuffer%jm_append_1(j_commonSeps%f_SPACE)
                        jdiscardRef => j_newViewNameStringBuffer%jm_append_1(j_transformInfosData%f_PREVIEW)
                    end if
                    jdiscardRef => j_newViewNameStringBuffer%jm_append_1(j_commonSeps%f_SPACE)
                    jdiscardRef => j_newViewNameStringBuffer%jm_append_1(j_viewNamePostfix)
                    if ((JR_indexOf(j_transformInfoName, GeneratorTransformInfoData_jstatic_NAME()) >= 0)) then
                        jdiscardRef => j_newViewNameStringBuffer%jm_append_1(j_commonSeps%f_SPACE)
                        jdiscardRef => j_newViewNameStringBuffer%jm_append_1(GeneratorTransformInfoData_jstatic_NAME())
                    end if
                    j_newViewName = j_newViewNameStringBuffer%jm_toString_0()
                    associate (jstatic_N75058 => LogConfigTypes_jstatic_LOGGING())
                    jtemp14 => LogConfigTypeFactory_jm_getInstance_0()
                    if (jstatic_N75058%jm_contains_1(jtemp14%f_VIEW)) then
                        j_stringBuffer => StringMaker_jnew_0()
                        jdiscardRef => j_stringBuffer%jm_append_1('Template Component: ')
                        jdiscardRef => j_stringBuffer%jm_append_1(j_transformInfoName)
                        jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\n Now Pointing To View Name: '))
                        jdiscardRef => j_stringBuffer%jm_append_1(j_newViewName)
                        call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, this%f_commonStrings%f_IS_VALID)
                    end if
                    end associate
                    call j_templateViewObjectConfig%jm_set_1(j_newViewName)
                    associate (jstatic_N75370 => LogConfigTypes_jstatic_LOGGING())
                    jtemp15 => LogConfigTypeFactory_jm_getInstance_0()
                    if (jstatic_N75370%jm_contains_1(jtemp15%f_VIEW)) then
                        j_stringBuffer => StringMaker_jnew_0()
                        jdiscardRef => j_stringBuffer%jm_append_1('Template Component: ')
                        jdiscardRef => j_stringBuffer%jm_append_1(j_transformInfoName)
                        jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\n with ObjectConfig: '))
                        jdiscardRef => j_stringBuffer%jm_append_1(j_templateViewObjectConfig%jm_toString_0())
                        call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, this%f_commonStrings%f_IS_VALID)
                    end if
                    end associate
                    jtemp16 => j_componentInterface%jm_getTransformInfoInterface_0()
                    call jtemp16%jm_setObjectConfigInterface_1(j_templateViewObjectConfig)
                    jtemp17 => j_componentInterface%jm_getTransformInfoInterface_0()
                    j_updatedTransformInfoHashMap => jtemp17%jm_toHashMap_0()
                    jtemp18 => TransformInfoEntityBuilder_jm_getInstance_0()
                    call jtemp18%jm_update_1(j_updatedTransformInfoHashMap)
                    j_index = j_index + 1
                end do
            end if
            jresult = j_isValid
            return
  end function

  recursive function InsertCustomizerValidationView_jm_validationInfo_0(this) result(jresult)
    class(InsertCustomizerValidationView), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(LogConfigTypeFactory), pointer :: jtemp20
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1('Error: Template Name Is Empty.')
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function InsertCustomizerValidationView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(InsertCustomizerValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function InsertCustomizerValidationView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(InsertCustomizerValidationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function InsertCustomizerValidationView_jm_view_0(this) result(jresult)
    class(InsertCustomizerValidationView), target :: this
    character(len=:), allocatable :: jresult
    class(ValidationOnlyTempUtil), pointer :: jtemp21
        jtemp21 => ValidationOnlyTempUtil_jm_getInstance_0()
        jresult = jtemp21%jm_view_1(InsertCustomizerValidationView_jas_ValidationComponent_0c943c04(this))
        return
  end function

  recursive function InsertCustomizerValidationView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(InsertCustomizerValidationView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%HttpStoreComponentView%jm_getTransformInfoInterface_0()
        return
  end function
end module InsertCustomizerValidationView_m

