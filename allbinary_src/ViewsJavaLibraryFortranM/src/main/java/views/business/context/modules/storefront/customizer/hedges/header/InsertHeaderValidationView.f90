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
! package views.business.context.modules.storefront.customizer.hedges.header
module InsertHeaderValidationView_m
  use JR_m
  use HashMap_m
  use StoreFrontFactory_m
  use StoreFrontInterface_m
  use DomNodeInterface_m
  use URLGLOBALS_m
  use MultipartRequestParams_m
  use LogUtil_m
  use ValidationComponentInterface_m
  use StringMaker_m
  use TransformInfoInterface_m
  use HeadingValidation_m
  use LogoData_m
  use Document_m
  use Node_m
  use CustomizerUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  use TopBarView_m
  use WeblisketSession_m
  implicit none

  type, extends(TopBarView) :: InsertHeaderValidationView
    character(len=:), allocatable :: f_LOGOPATH
  contains
    procedure :: jm_toXmlDoc_0 => InsertHeaderValidationView_jm_toXmlDoc_0
    procedure :: jm_isValid_0 => InsertHeaderValidationView_jm_isValid_0
    procedure :: jm_validationInfo_0 => InsertHeaderValidationView_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => InsertHeaderValidationView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => InsertHeaderValidationView_jm_toValidationInfoNode_1
    procedure :: jm_getTransformInfoInterface_0 => InsertHeaderValidationView_jm_getTransformInfoInterface_0
  end type

  ! InsertHeaderValidationView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: InsertHeaderValidationView_jas_ValidationComponentInterface
    class(InsertHeaderValidationView), pointer :: jtarget => null()
  end type


contains

  function InsertHeaderValidationView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InsertHeaderValidationView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InsertHeaderValidationView)
      jresult => object
    class is (InsertHeaderValidationView_jas_ValidationComponentInterface)
      jresult => object%jtarget
    end select
  end function

  function InsertHeaderValidationView_jas_ValidationComponentInte_93ef4382(object) result(jresult)
    class(InsertHeaderValidationView), target :: object
    class(InsertHeaderValidationView_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'InsertHeaderValidationView'
    jresult%jtarget => object
  end function

  recursive function InsertHeaderValidationView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(InsertHeaderValidationView), pointer :: this
    class(HashMap), pointer :: j_multipartRequestHashMap
    class(StoreFrontInterface), pointer :: j_storeFrontInterface
    character(len=:), allocatable :: j_fullPath
    class(MultipartRequestParams), pointer :: jtemp1
    class(WeblisketSession), pointer :: jtemp2
    class(LogoData), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'InsertHeaderValidationView'
    this%f_LOGOPATH = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_LOGOPATH = 'logo/'
        continue ! super()
        jtemp1 => MultipartRequestParams_jnew_1(this%jm_getPageContext_0())
        j_multipartRequestHashMap => jtemp1%jm_toHashMap_0()
        jtemp2 => this%jm_getWeblisketSession_0()
        j_storeFrontInterface => StoreFrontFactory_jm_getInstance_1(jtemp2%jm_getStoreName_0())
        j_fullPath = ((URLGLOBALS_jm_getWebappPath_0() // j_storeFrontInterface%jm_getCurrentHostNamePath_0()) // this%f_LOGOPATH)
        jtemp3 => LogoData_jm_getInstance_0()
        jdiscardRef => j_multipartRequestHashMap%jm_put_2(jtemp3%f_IMAGEPATH, j_fullPath)
        this%f_heading => HeadingValidation_jnew_1(j_multipartRequestHashMap)
  end function

  recursive function InsertHeaderValidationView_jm_toXmlDoc_0(this) result(jresult)
    class(InsertHeaderValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function InsertHeaderValidationView_jm_isValid_0(this) result(jresult)
    class(InsertHeaderValidationView), target :: this
    logical :: jresult
    logical :: j_isValid
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(CustomizerUtil), pointer :: jtemp5
    class(LogConfigTypeFactory), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            associate (jstatic_N72759 => LogConfigTypes_jstatic_LOGGING())
            jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N72759%jm_contains_1(jtemp4%f_VIEW)) then
                call this%f_logUtil%jm_putF_3('topbarValidation', this, this%f_commonStrings%f_IS_VALID)
            end if
            end associate
            j_isValid = this%f_heading%jm_isValid_0()
            if (JR_same(j_isValid, .true.)) then
                jtemp5 => CustomizerUtil_jm_getInstance_0()
                call jtemp5%jm_insert_2(this%jm_getTransformInfoInterface_0(), DomNodeInterface_jcast(this))
            end if
            jresult = j_isValid
            return
  end function

  recursive function InsertHeaderValidationView_jm_validationInfo_0(this) result(jresult)
    class(InsertHeaderValidationView), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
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
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_heading%jm_validationInfo_0())
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function InsertHeaderValidationView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(InsertHeaderValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function InsertHeaderValidationView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(InsertHeaderValidationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function InsertHeaderValidationView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(InsertHeaderValidationView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%TopBarView%jm_getTransformInfoInterface_0()
        return
  end function
end module InsertHeaderValidationView_m

