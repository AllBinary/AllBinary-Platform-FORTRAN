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
! package views.compound.objectConfig
module CompoundContextTransformInfoObjectConfig_m
  use JR_m
  use ByteArrayInputStream_m
  use InputStream_m
  use BasicArrayList_m
  use DocumentToNode_m
  use LogUtil_m
  use StringMaker_m
  use StringUtil_m
  use Replace_m
  use AbeClientInformationInterface_m
  use TransformFactory_m
  use TransformInterface_m
  use RootTransformInfoData_m
  use TransformInfoData_m
  use TransformInfoDomNode_m
  use TransformInfoHttpInterface_m
  use TransformInfoInterface_m
  use GenericStoreTransformInfoObjectConfig_m
  use CommonSeps_m
  use Document_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use String_m
  implicit none

  type, extends(GenericStoreTransformInfoObjectConfig) :: CompoundContextTransformInfoObjectConfig
  contains
    procedure :: jm_get_0 => CompoundContextTransformInfoObjectConfig_jm_get_0
    procedure :: jm_createInputStream_0 => CompoundContextTransformInfoObjectConfig_jm_createInputStream_0
  end type


contains

  function CompoundContextTransformInfoObjectConfig_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CompoundContextTransformInfoObjectConfig), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CompoundContextTransformInfoObjectConfig)
      jresult => object
    end select
  end function

  recursive function CompoundContextTransformInfoObjectConfig_jnew_2(j_abeClientInformation, j_transformInfoInterface) result(this)
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(CompoundContextTransformInfoObjectConfig), pointer :: this
    allocate(this)
    this%jclass = 'CompoundContextTransformInfoObjectConfig'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
  end function

  recursive function CompoundContextTransformInfoObjectConfig_jnew_3(j_abeClientInformation, j_transformInfoInterface, j_document) result(this)
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(Document), target, optional :: j_document
    class(CompoundContextTransformInfoObjectConfig), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'CompoundContextTransformInfoObjectConfig'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
        call this%jm_setDocument_1(this%jm_generate_1(this%jm_toXmlDoc_0()))
  end function

  recursive function CompoundContextTransformInfoObjectConfig_jnew_4(j_abeClientInformation, j_transformInfoInterface, j_name, j_type) result(this)
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    character(len=*), intent(in) :: j_name
    character(len=*), intent(in) :: j_type
    class(CompoundContextTransformInfoObjectConfig), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'CompoundContextTransformInfoObjectConfig'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
        call this%jm_setDocument_1(this%jm_generate_1(this%jm_toXmlDoc_0()))
  end function

  recursive function CompoundContextTransformInfoObjectConfig_jm_get_0(this) result(jresult)
    class(CompoundContextTransformInfoObjectConfig), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_storeName
    class(TransformInfoHttpInterface), pointer :: j_httpTransformInfoInterface
    character(len=:), allocatable :: j_templateNameOverride
    class(StringMaker), pointer :: j_stringBuffer
    class(TransformInterface), pointer :: j_rootComponentInterface
    class(BasicArrayList), pointer :: j_viewVector
    character(len=:), allocatable :: j_rootView
    character(len=:), allocatable :: j_startXMLHeader
    character(len=:), allocatable :: j_endXMLHeader
    integer(4) :: j_size
    class(TransformInfoDomNode), pointer :: j_objectConfigTransformInfoDomNode
    character(len=:), allocatable :: j_templateKey
    class(TransformInterface), pointer :: j_componentInterface
    character(len=:), allocatable :: j_replacementViewString
    character(len=:), allocatable :: j_templateValue
    class(Replace), pointer :: j_replace
    integer(4) :: j_index
    class(TransformInfoInterface), pointer :: jtemp1
    class(StringUtil), pointer :: jtemp2
    class(HashMap), pointer :: jtemp3
    class(TransformInfoData), pointer :: jtemp4
    class(CommonSeps), pointer :: jtemp5
    class(TransformFactory), pointer :: jtemp6
    class(LogConfigTypeFactory), pointer :: jtemp7
    class(TransformFactory), pointer :: jtemp8
    class(TransformInfoInterface), pointer :: jtemp9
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
        jtemp1 => this%jm_getTransformInfoInterface_0()
        j_storeName = jtemp1%jm_getStoreName_0()
        j_httpTransformInfoInterface => TransformInfoHttpInterface_jcast(this%jm_getTransformInfoInterface_0())
        jtemp4 => TransformInfoData_jm_getInstance_0()
        jtemp3 => j_httpTransformInfoInterface%jm_getPropertiesHashMap_0()
        jtemp2 => StringUtil_jm_getInstance_0()
        j_templateNameOverride = jtemp2%jm_getNonNull_1(JR_toString(jtemp3%jm_get_1(jtemp4%f_PARTIAL)))
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(j_storeName)
        jdiscardRef => j_stringBuffer%jm_append_1(j_templateNameOverride)
        jtemp5 => CommonSeps_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp5%f_SPACE)
        jdiscardRef => j_stringBuffer%jm_append_1(RootTransformInfoData_jstatic_NAME())
        jtemp6 => TransformFactory_jm_getInstance_0()
        j_rootComponentInterface => jtemp6%jm_getInstance_3(this%f_abeClientInformation, j_stringBuffer%jm_toString_0(), this%jm_getTransformInfoInterface_0())
        j_viewVector => this%jm_getTransformDomNodes_0()
        associate (jstatic_N73715 => LogConfigTypes_jstatic_LOGGING())
        jtemp7 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N73715%jm_contains_1(jtemp7%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('Root View Called with: ' // JR_intString(j_viewVector%jm_size_0())), this, 'get(transformInfoInterface)')
        end if
        end associate
        j_rootView = j_rootComponentInterface%jm_view_0()
        j_startXMLHeader = JR_unescape('<xsl:text disable-output-escaping=\"yes\" ><![CDATA[')
        j_endXMLHeader = ']]></xsl:text>'
        j_size = j_viewVector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_objectConfigTransformInfoDomNode => TransformInfoDomNode_jcast(j_viewVector%jm_get_1(j_index))
            j_templateKey = j_objectConfigTransformInfoDomNode%jm_getReplaceKey_0()
            jtemp9 => j_objectConfigTransformInfoDomNode%jm_getTransformInfoInterface_0()
            jtemp8 => TransformFactory_jm_getInstance_0()
            j_componentInterface => jtemp8%jm_getInstance_3(this%f_abeClientInformation, jtemp9%jm_getName_0(), this%jm_getTransformInfoInterface_0())
            j_replacementViewString = j_componentInterface%jm_view_0()
            j_replacementViewString = DocumentToNode_jm_convertDocumentToNodeString_1(j_replacementViewString)
            jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
            jdiscardRef => j_stringBuffer%jm_append_1(j_startXMLHeader)
            jdiscardRef => j_stringBuffer%jm_append_1(j_replacementViewString)
            jdiscardRef => j_stringBuffer%jm_append_1(j_endXMLHeader)
            j_templateValue = j_stringBuffer%jm_toString_0()
            associate (jstatic_N74484 => LogConfigTypes_jstatic_LOGGING())
            jtemp10 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N74484%jm_contains_1(jtemp10%f_VIEW)) then
                jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
                jdiscardRef => j_stringBuffer%jm_append_1('Replacing: ')
                jdiscardRef => j_stringBuffer%jm_append_1(j_templateKey)
                jdiscardRef => j_stringBuffer%jm_append_1(' with ')
                jdiscardRef => j_stringBuffer%jm_append_1(j_templateValue)
                call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'get()')
            end if
            end associate
            j_replace => Replace_jnew_2(j_templateKey, j_templateValue)
            j_rootView = j_replace%jm_all_1(j_rootView)
            j_index = j_index + 1
        end do
        associate (jstatic_N74922 => LogConfigTypes_jstatic_LOGGING())
        jtemp11 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N74922%jm_contains_1(jtemp11%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('End: Result of a compound view: ' // j_rootView), this, 'get()')
        end if
        end associate
        jresult = j_rootView
        return
  end function

  recursive function CompoundContextTransformInfoObjectConfig_jm_createInputStream_0(this) result(jresult)
    class(CompoundContextTransformInfoObjectConfig), target :: this
    class(InputStream), pointer :: jresult
    integer(4), allocatable :: j_completeTemplateViewBytes(:)
    class(ByteArrayInputStream), pointer :: j_bais
    character(len=:), allocatable :: jtemp12
    class(LogConfigTypeFactory), pointer :: jtemp13
    character(len=:), allocatable :: jtemp14
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp12 = this%jm_get_0()
        j_completeTemplateViewBytes = JR_getBytes(jtemp12)
        j_bais => ByteArrayInputStream_jnew_1(j_completeTemplateViewBytes)
        associate (jstatic_N75188 => LogConfigTypes_jstatic_LOGGING())
        jtemp13 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N75188%jm_contains_1(jtemp13%f_VIEW)) then
            jtemp14 = JR_fromBytes(j_completeTemplateViewBytes)
            call this%f_logUtil%jm_putF_3(('Template: ' // jtemp14), this, 'createInputStream()')
        end if
        end associate
        jresult => j_bais
        return
  end function
end module CompoundContextTransformInfoObjectConfig_m

