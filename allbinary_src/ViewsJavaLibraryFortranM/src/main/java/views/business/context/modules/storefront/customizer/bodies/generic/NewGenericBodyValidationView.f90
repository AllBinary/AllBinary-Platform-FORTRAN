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
module NewGenericBodyValidationView_m
  use JR_m
  use DomNodeInterface_m
  use LogUtil_m
  use ValidationComponentInterface_m
  use StringMaker_m
  use TransformInfoInterface_m
  use GenericBodyValidation_m
  use Document_m
  use Node_m
  use CustomizerUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use ValidationOnlyTempUtil_m
  use Boolean_m
  use GenericBodyCustomizerView_m
  implicit none

  type, extends(GenericBodyCustomizerView) :: NewGenericBodyValidationView
  contains
    procedure :: jm_toXmlDoc_0 => NewGenericBodyValidationView_jm_toXmlDoc_0
    procedure :: jm_isValid_0 => NewGenericBodyValidationView_jm_isValid_0
    procedure :: jm_validationInfo_0 => NewGenericBodyValidationView_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => NewGenericBodyValidationView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => NewGenericBodyValidationView_jm_toValidationInfoNode_1
    procedure :: jm_view_0 => NewGenericBodyValidationView_jm_view_0
    procedure :: jm_getTransformInfoInterface_0 => NewGenericBodyValidationView_jm_getTransformInfoInterface_0
  end type

  ! NewGenericBodyValidationView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: NewGenericBodyValidationView_jas_ValidationComponentInterface
    class(NewGenericBodyValidationView), pointer :: jtarget => null()
  end type


contains

  function NewGenericBodyValidationView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(NewGenericBodyValidationView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (NewGenericBodyValidationView)
      jresult => object
    class is (NewGenericBodyValidationView_jas_ValidationComponentInterface)
      jresult => object%jtarget
    end select
  end function

  function NewGenericBodyValidationView_jas_ValidationComponentIn_7b9523b5(object) result(jresult)
    class(NewGenericBodyValidationView), target :: object
    class(NewGenericBodyValidationView_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'NewGenericBodyValidationView'
    jresult%jtarget => object
  end function

  recursive function NewGenericBodyValidationView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(NewGenericBodyValidationView), pointer :: this
    allocate(this)
    this%jclass = 'NewGenericBodyValidationView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
        this%f_body = GenericBodyValidation_jnew_0()
  end function

  recursive function NewGenericBodyValidationView_jm_toXmlDoc_0(this) result(jresult)
    class(NewGenericBodyValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function NewGenericBodyValidationView_jm_isValid_0(this) result(jresult)
    class(NewGenericBodyValidationView), target :: this
    logical :: jresult
    class(CustomizerUtil), pointer :: jtemp1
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
            block
                jtemp1 => CustomizerUtil_jm_getInstance_0()
                call jtemp1%jm_insert_2(this%jm_getTransformInfoInterface_0(), DomNodeInterface_jcast(this%f_body))
            end block
            jresult = .true.
            return
  end function

  recursive function NewGenericBodyValidationView_jm_validationInfo_0(this) result(jresult)
    class(NewGenericBodyValidationView), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(LogConfigTypeFactory), pointer :: jtemp3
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

  recursive function NewGenericBodyValidationView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(NewGenericBodyValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function NewGenericBodyValidationView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(NewGenericBodyValidationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function NewGenericBodyValidationView_jm_view_0(this) result(jresult)
    class(NewGenericBodyValidationView), target :: this
    character(len=:), allocatable :: jresult
    class(ValidationOnlyTempUtil), pointer :: jtemp4
        jtemp4 => ValidationOnlyTempUtil_jm_getInstance_0()
        jresult = jtemp4%jm_view_1(NewGenericBodyValidationView_jas_ValidationComponentIn_7b9523b5(this))
        return
  end function

  recursive function NewGenericBodyValidationView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(NewGenericBodyValidationView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%GenericBodyCustomizerView%jm_getTransformInfoInterface_0()
        return
  end function
end module NewGenericBodyValidationView_m

