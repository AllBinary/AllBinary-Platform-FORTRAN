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
! package views.business.context.modules.storefront.customizer.generic.page
module PageValidationView_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use TransformInfoEntity_m
  use TransformInfoEntityBuilder_m
  use DomDocumentHelper_m
  use XmlDocumentHelper_m
  use StdUtil_m
  use LogUtil_m
  use ValidationComponentInterface_m
  use StringMaker_m
  use TransformInfo_m
  use TransformInfoHttpInterface_m
  use TransformInfoInterface_m
  use TransformInfoObjectConfigInterface_m
  use PageValidation_m
  use TitleData_m
  use Document_m
  use Node_m
  use CustomizerUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  use PageView_m
  use String_m
  use AbPath_m
  implicit none

  type, extends(PageView) :: PageValidationView
  contains
    procedure :: jm_isValid_0 => PageValidationView_jm_isValid_0
    procedure :: jm_validationInfo_0 => PageValidationView_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => PageValidationView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => PageValidationView_jm_toValidationInfoNode_1
    procedure :: jm_getTransformInfoInterface_0 => PageValidationView_jm_getTransformInfoInterface_0
  end type

  ! PageValidationView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: PageValidationView_jas_ValidationComponentInterface
    class(PageValidationView), pointer :: jtarget => null()
  end type


contains

  function PageValidationView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PageValidationView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PageValidationView)
      jresult => object
    class is (PageValidationView_jas_ValidationComponentInterface)
      jresult => object%jtarget
    end select
  end function

  function PageValidationView_jas_ValidationComponentInterface_jnew(object) result(jresult)
    class(PageValidationView), target :: object
    class(PageValidationView_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'PageValidationView'
    jresult%jtarget => object
  end function

  recursive function PageValidationView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(PageValidationView), pointer :: this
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
    this%jclass = 'PageValidationView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
        associate (jstatic_N75132 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N75132%jm_contains_1(jtemp1%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('View Name: ' // j_transformInfoInterface%jm_getName_0()), this, 'PageViewValidation()')
        end if
        end associate
  end function

  recursive function PageValidationView_jm_isValid_0(this) result(jresult)
    class(PageValidationView), target :: this
    logical :: jresult
    logical :: j_isValid
    class(TransformInfoEntity), pointer :: j_transformInfoEntityInterface
    class(TransformInfoObjectConfigInterface), pointer :: j_pageObjectConfigInterface
    class(BasicArrayList), pointer :: j_allViewsToBeModifiedVector
    integer(4) :: j_size
    class(TransformInfo), pointer :: j_transformInfoInterface
    character(len=:), allocatable :: j_viewNameOfViewToBeModified
    class(StringMaker), pointer :: j_stringBuffer
    class(TransformInfoHttpInterface), pointer :: j_httpTransformInfoInterface
    class(TransformInfoInterface), pointer :: j_specifiedTransformInfoInterface
    class(HashMap), pointer :: j_hashMap
    character(len=:), allocatable :: j_title
    class(PageValidation), pointer :: j_pageValidation
    class(Document), pointer :: j_document
    character(len=:), allocatable :: j_documentString
    integer(4) :: j_index
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(TransformInfoInterface), pointer :: jtemp3
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(TransformInfoInterface), pointer :: jtemp6
    class(LogConfigTypeFactory), pointer :: jtemp7
    class(TransformInfoInterface), pointer :: jtemp8
    class(StdUtil), pointer :: jtemp9
    character(len=:), allocatable :: jtemp10
    character(len=:), allocatable :: jtemp11
    class(TransformInfoInterface), pointer :: jtemp12
    class(TitleData), pointer :: jtemp13
    class(TransformInfoInterface), pointer :: jtemp14
    class(TitleData), pointer :: jtemp15
    class(TransformInfoInterface), pointer :: jtemp16
    class(LogConfigTypeFactory), pointer :: jtemp17
    class(AbPath), pointer :: jtemp18
    class(CustomizerUtil), pointer :: jtemp19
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
            j_isValid = .true.
            associate (jstatic_N75356 => LogConfigTypes_jstatic_LOGGING())
            jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N75356%jm_contains_1(jtemp2%f_VIEW)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_IS_VALID)
            end if
            end associate
            j_transformInfoEntityInterface => TransformInfoEntityBuilder_jm_getInstance_0()
            jtemp3 => this%jm_getTransformInfoInterface_0()
            j_pageObjectConfigInterface => jtemp3%jm_getObjectConfigInterface_0()
            j_allViewsToBeModifiedVector => j_pageObjectConfigInterface%jm_getGroupTransforms_0()
            associate (jstatic_N75629 => LogConfigTypes_jstatic_LOGGING())
            jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N75629%jm_contains_1(jtemp4%f_VIEW)) then
                call this%f_logUtil%jm_putF_3(('Views To Be Modified: ' // JR_intString(j_allViewsToBeModifiedVector%jm_size_0())), this, 'get(transformInfoInterface)')
            end if
            end associate
            j_size = j_allViewsToBeModifiedVector%jm_size_0()
            j_index = 0
            do while ((j_index < j_size))
                j_transformInfoInterface => TransformInfo_jcast(j_allViewsToBeModifiedVector%jm_get_1(j_index))
                j_viewNameOfViewToBeModified = j_transformInfoInterface%jm_getName_0()
                associate (jstatic_N75912 => LogConfigTypes_jstatic_LOGGING())
                jtemp5 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N75912%jm_contains_1(jtemp5%f_VIEW)) then
                    j_stringBuffer => StringMaker_jnew_0()
                    jtemp6 => this%jm_getTransformInfoInterface_0()
                    jdiscardRef => j_stringBuffer%jm_append_1(jtemp6%jm_getName_0())
                    jdiscardRef => j_stringBuffer%jm_append_1(' is modifying view: ')
                    jdiscardRef => j_stringBuffer%jm_append_1(j_viewNameOfViewToBeModified)
                    call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'insert()')
                end if
                end associate
                j_httpTransformInfoInterface => TransformInfoHttpInterface_jcast(this%jm_getTransformInfoInterface_0())
                j_specifiedTransformInfoInterface => j_transformInfoEntityInterface%jm_get_3(j_viewNameOfViewToBeModified, j_httpTransformInfoInterface%jm_getPropertiesHashMap_0(), j_httpTransformInfoInterface%jm_getPageContext_0())
                associate (jstatic_N76298 => LogConfigTypes_jstatic_LOGGING())
                jtemp7 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N76298%jm_contains_1(jtemp7%f_VIEW)) then
                    j_stringBuffer => StringMaker_jnew_0()
                    jtemp8 => this%jm_getTransformInfoInterface_0()
                    jdiscardRef => j_stringBuffer%jm_append_1(jtemp8%jm_getName_0())
                    jdiscardRef => j_stringBuffer%jm_append_1(' is adding data to view: ')
                    jdiscardRef => j_stringBuffer%jm_append_1(j_viewNameOfViewToBeModified)
                    call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'insert()')
                end if
                end associate
                jtemp9 => StdUtil_jm_getInstance_0()
                j_hashMap => jtemp9%jm_createHashMap_0()
                jtemp12 => this%jm_getTransformInfoInterface_0()
                jtemp11 = jtemp12%jm_getStoreName_0()
                jtemp10 = j_specifiedTransformInfoInterface%jm_getName_0()
                j_title = JR_substring(jtemp10, len(jtemp11))
                if ((JR_compareTo(j_title, 'index') == 0)) then
                    jtemp16 => this%jm_getTransformInfoInterface_0()
                    jtemp15 => TitleData_jm_getInstance_0()
                    jdiscardRef => j_hashMap%jm_put_2(jtemp15%f_TEXT, (jtemp16%jm_getStoreName_0() // ' - Home Page'))
                else
                    jtemp14 => this%jm_getTransformInfoInterface_0()
                    jtemp13 => TitleData_jm_getInstance_0()
                    jdiscardRef => j_hashMap%jm_put_2(jtemp13%f_TEXT, ((jtemp14%jm_getStoreName_0() // ' -') // j_title))
                end if
                j_pageValidation => PageValidation_jnew_1(j_hashMap)
                if (JR_same(j_pageValidation%jm_isValid_0(), .false.)) then
                    j_isValid = .false.
                end if
                if (JR_same(j_isValid, .true.)) then
                    j_document => DomDocumentHelper_jm_create_0()
                    call j_document%jm_appendChild_1(j_pageValidation%jm_toXmlNode_1(j_document))
                    j_documentString = XmlDocumentHelper_jm_toString_1(j_document)
                    associate (jstatic_N77212 => LogConfigTypes_jstatic_LOGGING())
                    jtemp17 => LogConfigTypeFactory_jm_getInstance_0()
                    if (jstatic_N77212%jm_contains_1(jtemp17%f_VIEW)) then
                        j_stringBuffer => StringMaker_jnew_0()
                        jdiscardRef => j_stringBuffer%jm_append_1(j_viewNameOfViewToBeModified)
                        jdiscardRef => j_stringBuffer%jm_append_1(' is changing data in ')
                        jtemp18 => j_specifiedTransformInfoInterface%jm_getDataFilePath_0()
                        jdiscardRef => j_stringBuffer%jm_append_1(jtemp18%jm_toString_0())
                        jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape(' to the following data:\n'))
                        jdiscardRef => j_stringBuffer%jm_append_1(j_documentString)
                        call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, this%f_commonStrings%f_IS_VALID)
                    end if
                    end associate
                    jtemp19 => CustomizerUtil_jm_getInstance_0()
                    call jtemp19%jm_write_2(j_specifiedTransformInfoInterface, j_documentString)
                end if
                j_index = j_index + 1
            end do
            jresult = j_isValid
            return
  end function

  recursive function PageValidationView_jm_validationInfo_0(this) result(jresult)
    class(PageValidationView), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(TransformInfoEntity), pointer :: j_transformInfoEntityInterface
    class(TransformInfoObjectConfigInterface), pointer :: j_objectConfig
    class(TransformInfoHttpInterface), pointer :: j_httpTransformInfoInterface
    class(BasicArrayList), pointer :: j_allViewsToBeModifiedVector
    integer(4) :: j_size
    class(TransformInfo), pointer :: j_transformInfoInterface
    character(len=:), allocatable :: j_viewNameOfViewToBeModified
    class(TransformInfoInterface), pointer :: j_specifiedTransformInfoInterface
    class(HashMap), pointer :: j_hashMap
    character(len=:), allocatable :: j_title
    class(PageValidation), pointer :: j_pageValidation
    integer(4) :: j_index
    class(TransformInfoInterface), pointer :: jtemp21
    class(StdUtil), pointer :: jtemp22
    character(len=:), allocatable :: jtemp23
    character(len=:), allocatable :: jtemp24
    class(TransformInfoInterface), pointer :: jtemp25
    class(TitleData), pointer :: jtemp26
    class(TransformInfoInterface), pointer :: jtemp27
    class(TitleData), pointer :: jtemp28
    class(TransformInfoInterface), pointer :: jtemp29
    class(LogConfigTypeFactory), pointer :: jtemp30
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
            j_transformInfoEntityInterface => TransformInfoEntityBuilder_jm_getInstance_0()
            jtemp21 => this%jm_getTransformInfoInterface_0()
            j_objectConfig => jtemp21%jm_getObjectConfigInterface_0()
            j_httpTransformInfoInterface => TransformInfoHttpInterface_jcast(this%jm_getTransformInfoInterface_0())
            j_allViewsToBeModifiedVector => j_objectConfig%jm_getGroupTransforms_0()
            j_size = j_allViewsToBeModifiedVector%jm_size_0()
            j_index = 0
            do while ((j_index < j_size))
                j_transformInfoInterface => TransformInfo_jcast(j_allViewsToBeModifiedVector%jm_get_1(j_index))
                j_viewNameOfViewToBeModified = j_transformInfoInterface%jm_getName_0()
                j_specifiedTransformInfoInterface => j_transformInfoEntityInterface%jm_get_3(j_viewNameOfViewToBeModified, j_httpTransformInfoInterface%jm_getPropertiesHashMap_0(), j_httpTransformInfoInterface%jm_getPageContext_0())
                jtemp22 => StdUtil_jm_getInstance_0()
                j_hashMap => jtemp22%jm_createHashMap_0()
                jtemp25 => this%jm_getTransformInfoInterface_0()
                jtemp24 = jtemp25%jm_getStoreName_0()
                jtemp23 = j_specifiedTransformInfoInterface%jm_getName_0()
                j_title = JR_substring(jtemp23, len(jtemp24))
                if ((JR_compareTo(j_title, 'index') == 0)) then
                    jtemp29 => this%jm_getTransformInfoInterface_0()
                    jtemp28 => TitleData_jm_getInstance_0()
                    jdiscardRef => j_hashMap%jm_put_2(jtemp28%f_TEXT, (jtemp29%jm_getStoreName_0() // ' - Home Page'))
                else
                    jtemp27 => this%jm_getTransformInfoInterface_0()
                    jtemp26 => TitleData_jm_getInstance_0()
                    jdiscardRef => j_hashMap%jm_put_2(jtemp26%f_TEXT, ((jtemp27%jm_getStoreName_0() // ' -') // j_title))
                end if
                j_pageValidation => PageValidation_jnew_1(j_hashMap)
                if (JR_same(j_pageValidation%jm_isValid_0(), .false.)) then
                    jdiscardRef => j_stringBuffer%jm_append_1(('TransformInfo Name for PageValidation:' // j_specifiedTransformInfoInterface%jm_getName_0()))
                    jdiscardRef => j_stringBuffer%jm_append_1(('PageValidation:' // JR_toString(j_hashMap)))
                    jdiscardRef => j_stringBuffer%jm_append_1(('PageValidation Info:' // j_pageValidation%jm_validationInfo_0()))
                end if
                j_index = j_index + 1
            end do
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function PageValidationView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(PageValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function PageValidationView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(PageValidationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function PageValidationView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(PageValidationView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%PageView%jm_getTransformInfoInterface_0()
        return
  end function
end module PageValidationView_m

