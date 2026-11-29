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
! package views.business.context.modules.storefront.customizer.bodies.generic
module InsertGenericBodyValidationView_m
  use JR_m
  use HashMap_m
  use DomNodeInterface_m
  use RequestParams_m
  use LogUtil_m
  use ValidationComponentInterface_m
  use StringMaker_m
  use TransformInfoInterface_m
  use GenericBodyValidation_m
  use Document_m
  use Node_m
  use CustomizerUtil_m
  use StoreCustomizerComponentUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  use GenericBodyCustomizerView_m
  implicit none

  type, extends(GenericBodyCustomizerView) :: InsertGenericBodyValidationView
  contains
    procedure :: jm_toXmlDoc_0 => InsertGenericBodyValidationView_jm_toXmlDoc_0
    procedure :: jm_isValid_0 => InsertGenericBodyValidationView_jm_isValid_0
    procedure :: jm_validationInfo_0 => InsertGenericBodyValidationView_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => InsertGenericBodyValidationView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => InsertGenericBodyValidationView_jm_toValidationInfoNode_1
    procedure :: jm_view_0 => InsertGenericBodyValidationView_jm_view_0
    procedure :: jm_getTransformInfoInterface_0 => InsertGenericBodyValidationView_jm_getTransformInfoInterface_0
  end type

  ! InsertGenericBodyValidationView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: InsertGenericBodyValidationView_jas_ValidationComponen_a77e2e39
    class(InsertGenericBodyValidationView), pointer :: jtarget => null()
  end type


contains

  function InsertGenericBodyValidationView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InsertGenericBodyValidationView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InsertGenericBodyValidationView)
      jresult => object
    class is (InsertGenericBodyValidationView_jas_ValidationComponen_a77e2e39)
      jresult => object%jtarget
    end select
  end function

  function InsertGenericBodyValidationView_jas_ValidationComponen_3cdf5f3c(object) result(jresult)
    class(InsertGenericBodyValidationView), target :: object
    class(InsertGenericBodyValidationView_jas_ValidationComponen_a77e2e39), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'InsertGenericBodyValidationView'
    jresult%jtarget => object
  end function

  recursive function InsertGenericBodyValidationView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(InsertGenericBodyValidationView), pointer :: this
    class(HashMap), pointer :: j_requestHashMap
    class(RequestParams), pointer :: jtemp1
    allocate(this)
    this%jclass = 'InsertGenericBodyValidationView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
        jtemp1 => RequestParams_jnew_1(this%jm_getPageContext_0())
        j_requestHashMap => jtemp1%jm_toHashMap_0()
        this%f_body = GenericBodyValidation_jnew_1(j_requestHashMap)
  end function

  recursive function InsertGenericBodyValidationView_jm_toXmlDoc_0(this) result(jresult)
    class(InsertGenericBodyValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function InsertGenericBodyValidationView_jm_isValid_0(this) result(jresult)
    class(InsertGenericBodyValidationView), target :: this
    logical :: jresult
    logical :: j_isValid
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(CustomizerUtil), pointer :: jtemp3
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            associate (jstatic_N70973 => LogConfigTypes_jstatic_LOGGING())
            jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N70973%jm_contains_1(jtemp2%f_VIEW)) then
                call this%f_logUtil%jm_putF_3('Started Validation', this, this%f_commonStrings%f_IS_VALID)
            end if
            end associate
            j_isValid = this%f_body%jm_isValid_0()
            if (JR_same(j_isValid, .true.)) then
                jtemp3 => CustomizerUtil_jm_getInstance_0()
                call jtemp3%jm_insert_2(this%jm_getTransformInfoInterface_0(), DomNodeInterface_jcast(this%f_body))
            end if
            jresult = j_isValid
            return
  end function

  recursive function InsertGenericBodyValidationView_jm_validationInfo_0(this) result(jresult)
    class(InsertGenericBodyValidationView), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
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
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_body%jm_validationInfo_0())
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function InsertGenericBodyValidationView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(InsertGenericBodyValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function InsertGenericBodyValidationView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(InsertGenericBodyValidationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function InsertGenericBodyValidationView_jm_view_0(this) result(jresult)
    class(InsertGenericBodyValidationView), target :: this
    character(len=:), allocatable :: jresult
    class(StoreCustomizerComponentUtil), pointer :: jtemp6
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
            jtemp6 => StoreCustomizerComponentUtil_jm_getInstance_0()
            jresult = jtemp6%jm_generate_2(this%f_abeClientInformation, this%jm_getTransformInfoInterface_0())
            return
  end function

  recursive function InsertGenericBodyValidationView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(InsertGenericBodyValidationView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%GenericBodyCustomizerView%jm_getTransformInfoInterface_0()
        return
  end function
end module InsertGenericBodyValidationView_m

