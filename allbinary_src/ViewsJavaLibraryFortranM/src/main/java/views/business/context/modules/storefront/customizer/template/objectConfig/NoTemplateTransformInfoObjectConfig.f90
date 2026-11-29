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
! package views.business.context.modules.storefront.customizer.template.objectConfig
module NoTemplateTransformInfoObjectConfig_m
  use JR_m
  use HashMap_m
  use StoreFrontData_m
  use DomDocumentHelper_m
  use XmlDocumentHelper_m
  use StdUtil_m
  use LogUtil_m
  use Replace_m
  use TransformInfoData_m
  use TransformInfoInterface_m
  use TransformInfoObjectConfig_m
  use TransformInfoObjectConfigData_m
  use TransformTemplateCustomizerUtil_m
  use Document_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  implicit none

  type, extends(TransformInfoObjectConfig) :: NoTemplateTransformInfoObjectConfig
  contains
    procedure :: jm_generate_1 => NoTemplateTransformInfoObjectConfig_jm_generate_1
  end type


contains

  function NoTemplateTransformInfoObjectConfig_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(NoTemplateTransformInfoObjectConfig), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (NoTemplateTransformInfoObjectConfig)
      jresult => object
    end select
  end function

  recursive function NoTemplateTransformInfoObjectConfig_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(NoTemplateTransformInfoObjectConfig), pointer :: this
    allocate(this)
    this%jclass = 'NoTemplateTransformInfoObjectConfig'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
  end function

  recursive function NoTemplateTransformInfoObjectConfig_jnew_2(j_transformInfoInterface, j_document) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(Document), target, optional :: j_document
    class(NoTemplateTransformInfoObjectConfig), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'NoTemplateTransformInfoObjectConfig'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
        call this%jm_setDocument_1(this%jm_generate_1(this%jm_toXmlDoc_0()))
  end function

  recursive function NoTemplateTransformInfoObjectConfig_jnew_3(j_transformInfoInterface, j_name, j_type) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    character(len=*), intent(in) :: j_name
    character(len=*), intent(in) :: j_type
    class(NoTemplateTransformInfoObjectConfig), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'NoTemplateTransformInfoObjectConfig'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
        call this%jm_setDocument_1(this%jm_generate_1(this%jm_toXmlDoc_0()))
  end function

  recursive function NoTemplateTransformInfoObjectConfig_jm_generate_1(this, j_objectConfigDocument) result(jresult)
    class(NoTemplateTransformInfoObjectConfig), target :: this
    class(Document), target, optional :: j_objectConfigDocument
    class(Document), pointer :: jresult
    character(len=:), allocatable :: j_docString
    character(len=:), allocatable :: j_storeName
    character(len=:), allocatable :: j_viewName
    class(HashMap), pointer :: j_hashMap
    character(len=:), allocatable :: j_VARKEY
    character(len=:), allocatable :: j_pageName
    class(Replace), pointer :: j_replace
    class(Document), pointer :: j_newObjectConfigDocument
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(TransformInfoInterface), pointer :: jtemp2
    class(TransformInfoInterface), pointer :: jtemp3
    class(StdUtil), pointer :: jtemp4
    class(TransformInfoObjectConfigData), pointer :: jtemp5
    class(StoreFrontData), pointer :: jtemp6
    class(TransformInfoData), pointer :: jtemp7
    class(TransformTemplateCustomizerUtil), pointer :: jtemp8
    class(TransformInfoInterface), pointer :: jtemp9
    class(TransformInfoInterface), pointer :: jtemp10
    class(TransformInfoData), pointer :: jtemp11
    class(LogConfigTypeFactory), pointer :: jtemp12
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_docString = XmlDocumentHelper_jm_toString_1(j_objectConfigDocument)
        associate (jstatic_N71667 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N71667%jm_contains_1(jtemp1%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('Initial ObjectConfig: ' // j_docString), this, 'generate()')
        end if
        end associate
        jtemp2 => this%jm_getTransformInfoInterface_0()
        j_storeName = jtemp2%jm_getStoreName_0()
        jtemp3 => this%jm_getTransformInfoInterface_0()
        j_viewName = jtemp3%jm_getName_0()
        jtemp4 => StdUtil_jm_getInstance_0()
        j_hashMap => jtemp4%jm_createHashMap_0()
        jtemp5 => TransformInfoObjectConfigData_jm_getInstance_0()
        j_VARKEY = jtemp5%f_VARKEY
        jtemp6 => StoreFrontData_jm_getInstance_0()
        jdiscardRef => j_hashMap%jm_put_2((j_VARKEY // jtemp6%f_NAME), j_storeName)
        jtemp7 => TransformInfoData_jm_getInstance_0()
        jdiscardRef => j_hashMap%jm_put_2((j_VARKEY // jtemp7%f_OWNER), j_viewName)
        jtemp9 => this%jm_getTransformInfoInterface_0()
        jtemp10 => this%jm_getTransformInfoInterface_0()
        jtemp8 => TransformTemplateCustomizerUtil_jm_getInstance_0()
        j_pageName = jtemp8%jm_getPageNameHack_2(jtemp9%jm_getName_0(), jtemp10%jm_getStoreName_0())
        jtemp11 => TransformInfoData_jm_getInstance_0()
        jdiscardRef => j_hashMap%jm_put_2((j_VARKEY // jtemp11%f_PARTIAL), j_pageName)
        j_replace => Replace_jnew_1(j_hashMap)
        j_newObjectConfigDocument => DomDocumentHelper_jm_create_1(j_replace%jm_all_1(j_docString))
        associate (jstatic_N72403 => LogConfigTypes_jstatic_LOGGING())
        jtemp12 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N72403%jm_contains_1(jtemp12%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('Final ObjectConfig: ' // XmlDocumentHelper_jm_toString_1(j_newObjectConfigDocument)), this, 'generate()')
        end if
        end associate
        jresult => j_newObjectConfigDocument
        return
  end function
end module NoTemplateTransformInfoObjectConfig_m

