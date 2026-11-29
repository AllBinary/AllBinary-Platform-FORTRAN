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
! package org.allbinary.logic.visual.transform.info.objectConfig
module GenericStoreTransformInfoObjectConfig_m
  use JR_m
  use HashMap_m
  use StoreFrontData_m
  use DomDocumentHelper_m
  use XmlDocumentHelper_m
  use StdUtil_m
  use LogUtil_m
  use StringMaker_m
  use StringUtil_m
  use Replace_m
  use AbeClientInformationInterface_m
  use RootTransformInfoData_m
  use TransformInfoData_m
  use TransformInfoHttp_m
  use TransformInfoInterface_m
  use TransformTemplateFactory_m
  use TransformTemplateInterface_m
  use TransformTemplateCustomizerUtil_m
  use CommonSeps_m
  use Document_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use TransformInfoObjectConfig_m
  use TransformInfoObjectConfigData_m
  implicit none

  type, extends(TransformInfoObjectConfig) :: GenericStoreTransformInfoObjectConfig
    class(AbeClientInformationInterface), pointer :: f_abeClientInformation => null()
  contains
    procedure :: jm_generate_1 => GenericStoreTransformInfoObjectConfig_jm_generate_1
    procedure :: jm_createReplaceHashMap_2 => GenericStoreTransformInfoObjectConfig_jm_createReplaceHashMap_2
    procedure :: jm_createHashMap_2 => GenericStoreTransformInfoObjectConfig_jm_createHashMap_2
    procedure :: jm_generate_2 => GenericStoreTransformInfoObjectConfig_jm_generate_2
  end type


contains

  function GenericStoreTransformInfoObjectConfig_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GenericStoreTransformInfoObjectConfig), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GenericStoreTransformInfoObjectConfig)
      jresult => object
    end select
  end function

  recursive function GenericStoreTransformInfoObjectConfig_jnew_2(j_abeClientInformation, j_transformInfoInterface) result(this)
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(GenericStoreTransformInfoObjectConfig), pointer :: this
    allocate(this)
    this%jclass = 'GenericStoreTransformInfoObjectConfig'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        continue ! super()
        this%f_abeClientInformation => j_abeClientInformation
  end function

  recursive function GenericStoreTransformInfoObjectConfig_jnew_3(j_abeClientInformation, j_transformInfoInterface, j_document) result(this)
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(Document), target, optional :: j_document
    class(GenericStoreTransformInfoObjectConfig), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'GenericStoreTransformInfoObjectConfig'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        continue ! super()
        this%f_abeClientInformation => j_abeClientInformation
        call this%jm_setDocument_1(this%jm_generate_1(this%jm_toXmlDoc_0()))
  end function

  recursive function GenericStoreTransformInfoObjectConfig_jnew_4(j_abeClientInformation, j_transformInfoInterface, j_name, j_type) result(this)
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    character(len=*), intent(in) :: j_name
    character(len=*), intent(in) :: j_type
    class(GenericStoreTransformInfoObjectConfig), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'GenericStoreTransformInfoObjectConfig'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        continue ! super()
        this%f_abeClientInformation => j_abeClientInformation
        call this%jm_setDocument_1(this%jm_generate_1(this%jm_toXmlDoc_0()))
  end function

  recursive function GenericStoreTransformInfoObjectConfig_jm_generate_1(this, j_objectConfigDocument) result(jresult)
    class(GenericStoreTransformInfoObjectConfig), target :: this
    class(Document), target, optional :: j_objectConfigDocument
    class(Document), pointer :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(TransformInfoHttp), pointer :: j_transformInfoHttpStoreInterface
    character(len=:), allocatable :: j_objectConfigDocumentString
    class(HashMap), pointer :: j_replaceHashMap
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(TransformInfoInterface), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N72948 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N72948%jm_contains_1(jtemp1%f_VIEW)) then
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1('TransformInfo: ')
            if (associated(this%jm_getTransformInfoInterface_0())) then
                jtemp2 => this%jm_getTransformInfoInterface_0()
                jdiscardRef => j_stringBuffer%jm_append_1(jtemp2%jm_getName_0())
            else
                jdiscardRef => j_stringBuffer%jm_append_1('No Owner!?#@')
            end if
            call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'generate()')
        end if
        end associate
        j_transformInfoHttpStoreInterface => TransformInfoHttp_jcast(this%jm_getTransformInfoInterface_0())
        j_objectConfigDocumentString = XmlDocumentHelper_jm_toString_1(j_objectConfigDocument)
        j_replaceHashMap => this%jm_createReplaceHashMap_2(j_transformInfoHttpStoreInterface, j_objectConfigDocumentString)
        jresult => this%jm_generate_2(j_objectConfigDocumentString, j_replaceHashMap)
        return
  end function

  recursive function GenericStoreTransformInfoObjectConfig_jm_createReplaceHashMap_2(this, j_transformInfoHttpStoreInterface, j_objectConfigDocumentString) result(jresult)
    class(GenericStoreTransformInfoObjectConfig), target :: this
    class(TransformInfoHttp), target, optional :: j_transformInfoHttpStoreInterface
    character(len=*), intent(in) :: j_objectConfigDocumentString
    class(HashMap), pointer :: jresult
    character(len=:), allocatable :: j_storeName
    class(HashMap), pointer :: j_hashMap
    class(TransformInfoObjectConfigData), pointer :: j_transformInfoObjectConfigData
    character(len=:), allocatable :: j_pageName
    class(StoreFrontData), pointer :: jtemp3
    class(TransformTemplateCustomizerUtil), pointer :: jtemp4
    class(TransformInfoInterface), pointer :: jtemp5
    class(TransformInfoData), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_storeName = j_transformInfoHttpStoreInterface%jm_getStoreName_0()
        j_hashMap => this%jm_createHashMap_2(j_transformInfoHttpStoreInterface, j_objectConfigDocumentString)
        j_transformInfoObjectConfigData => TransformInfoObjectConfigData_jm_getInstance_0()
        jtemp3 => StoreFrontData_jm_getInstance_0()
        jdiscardRef => j_hashMap%jm_put_2((j_transformInfoObjectConfigData%f_VARKEY // jtemp3%f_NAME), j_storeName)
        jtemp5 => this%jm_getTransformInfoInterface_0()
        jtemp4 => TransformTemplateCustomizerUtil_jm_getInstance_0()
        j_pageName = jtemp4%jm_getPageNameHack_2(jtemp5%jm_getName_0(), j_storeName)
        jtemp6 => TransformInfoData_jm_getInstance_0()
        jdiscardRef => j_hashMap%jm_put_2((j_transformInfoObjectConfigData%f_VARKEY // jtemp6%f_PARTIAL), j_pageName)
        jresult => j_hashMap
        return
  end function

  recursive function GenericStoreTransformInfoObjectConfig_jm_createHashMap_2(this, j_transformInfoHttpStoreInterface, j_objectConfigDocumentString) result(jresult)
    class(GenericStoreTransformInfoObjectConfig), target :: this
    class(TransformInfoHttp), target, optional :: j_transformInfoHttpStoreInterface
    character(len=*), intent(in) :: j_objectConfigDocumentString
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    character(len=:), allocatable :: j_storeName
    class(HashMap), pointer :: j_propertiesHashMap
    character(len=:), allocatable :: j_templateNameOverride
    class(StringMaker), pointer :: j_templateNameStringBuffer
    character(len=:), allocatable :: j_templateNameKey
    class(TransformTemplateInterface), pointer :: j_templateInterface
    character(len=:), allocatable :: j_selectedTemplate
    class(StdUtil), pointer :: jtemp7
    class(StringUtil), pointer :: jtemp8
    class(TransformInfoData), pointer :: jtemp9
    class(LogConfigTypeFactory), pointer :: jtemp10
    class(CommonSeps), pointer :: jtemp11
    class(TransformInfoObjectConfigData), pointer :: jtemp12
    class(TransformInfoData), pointer :: jtemp13
    class(TransformTemplateFactory), pointer :: jtemp14
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp7 => StdUtil_jm_getInstance_0()
        j_hashMap => jtemp7%jm_createHashMap_0()
        j_storeName = j_transformInfoHttpStoreInterface%jm_getStoreName_0()
        j_propertiesHashMap => j_transformInfoHttpStoreInterface%jm_getPropertiesHashMap_0()
        jtemp9 => TransformInfoData_jm_getInstance_0()
        jtemp8 => StringUtil_jm_getInstance_0()
        j_templateNameOverride = jtemp8%jm_getNonNull_1(JR_toString(j_propertiesHashMap%jm_get_1(jtemp9%f_PARTIAL)))
        associate (jstatic_N74290 => LogConfigTypes_jstatic_LOGGING())
        jtemp10 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N74290%jm_contains_1(jtemp10%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('TemplateNameOverride: ' // j_templateNameOverride), this, 'generate()')
        end if
        end associate
        j_templateNameStringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_templateNameStringBuffer%jm_append_1(j_storeName)
        jdiscardRef => j_templateNameStringBuffer%jm_append_1(j_templateNameOverride)
        jtemp11 => CommonSeps_jm_getInstance_0()
        jdiscardRef => j_templateNameStringBuffer%jm_append_1(jtemp11%f_SPACE)
        jdiscardRef => j_templateNameStringBuffer%jm_append_1(RootTransformInfoData_jstatic_NAME())
        jtemp12 => TransformInfoObjectConfigData_jm_getInstance_0()
        jtemp13 => TransformInfoData_jm_getInstance_0()
        j_templateNameKey = (jtemp12%f_VARKEY // jtemp13%f_OWNER)
        if ((JR_indexOf(j_objectConfigDocumentString, j_templateNameKey) /= (-1))) then
            jtemp14 => TransformTemplateFactory_jm_getInstance_0()
            j_templateInterface => jtemp14%jm_getInstance_4(this%f_abeClientInformation, j_templateNameStringBuffer%jm_toString_0(), j_transformInfoHttpStoreInterface%jm_getPropertiesHashMap_0(), j_transformInfoHttpStoreInterface%jm_getPageContext_0())
            j_selectedTemplate = j_templateInterface%jm_getName_0()
            jdiscardRef => j_hashMap%jm_put_2(j_templateNameKey, j_selectedTemplate)
        end if
        jresult => j_hashMap
        return
  end function

  recursive function GenericStoreTransformInfoObjectConfig_jm_generate_2(this, j_objectConfigDocumentString, j_hashMap) result(jresult)
    class(GenericStoreTransformInfoObjectConfig), target :: this
    character(len=*), intent(in) :: j_objectConfigDocumentString
    class(HashMap), target, optional :: j_hashMap
    class(Document), pointer :: jresult
    class(Replace), pointer :: j_replace
    class(Document), pointer :: j_newObjectConfigDocument
    class(LogConfigTypeFactory), pointer :: jtemp15
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_replace => Replace_jnew_1(j_hashMap)
        j_newObjectConfigDocument => DomDocumentHelper_jm_create_1(j_replace%jm_all_1(j_objectConfigDocumentString))
        associate (jstatic_N75147 => LogConfigTypes_jstatic_LOGGING())
        jtemp15 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N75147%jm_contains_1(jtemp15%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('Final ObjectConfig: ' // XmlDocumentHelper_jm_toString_1(j_newObjectConfigDocument)), this, 'generate()')
        end if
        end associate
        jresult => j_newObjectConfigDocument
        return
  end function
end module GenericStoreTransformInfoObjectConfig_m

