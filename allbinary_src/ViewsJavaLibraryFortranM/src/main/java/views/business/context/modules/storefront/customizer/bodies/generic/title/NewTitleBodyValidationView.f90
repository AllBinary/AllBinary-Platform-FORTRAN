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
! package views.business.context.modules.storefront.customizer.bodies.generic.title
module NewTitleBodyValidationView_m
  use JR_m
  use DomNodeInterface_m
  use LogUtil_m
  use ValidationComponentInterface_m
  use StringMaker_m
  use TransformInfoInterface_m
  use TitleBodyValidation_m
  use Document_m
  use Node_m
  use CustomizerUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use ValidationOnlyTempUtil_m
  use Boolean_m
  use TitleBodyCustomizerView_m
  implicit none

  type, extends(TitleBodyCustomizerView) :: NewTitleBodyValidationView
  contains
    procedure :: jm_toXmlDoc_0 => NewTitleBodyValidationView_jm_toXmlDoc_0
    procedure :: jm_isValid_0 => NewTitleBodyValidationView_jm_isValid_0
    procedure :: jm_validationInfo_0 => NewTitleBodyValidationView_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => NewTitleBodyValidationView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => NewTitleBodyValidationView_jm_toValidationInfoNode_1
    procedure :: jm_view_0 => NewTitleBodyValidationView_jm_view_0
    procedure :: jm_getTransformInfoInterface_0 => NewTitleBodyValidationView_jm_getTransformInfoInterface_0
  end type

  ! NewTitleBodyValidationView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: NewTitleBodyValidationView_jas_ValidationComponentInterface
    class(NewTitleBodyValidationView), pointer :: jtarget => null()
  end type


contains

  function NewTitleBodyValidationView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(NewTitleBodyValidationView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (NewTitleBodyValidationView)
      jresult => object
    class is (NewTitleBodyValidationView_jas_ValidationComponentInterface)
      jresult => object%jtarget
    end select
  end function

  function NewTitleBodyValidationView_jas_ValidationComponentInte_69b2dd36(object) result(jresult)
    class(NewTitleBodyValidationView), target :: object
    class(NewTitleBodyValidationView_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'NewTitleBodyValidationView'
    jresult%jtarget => object
  end function

  recursive function NewTitleBodyValidationView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(NewTitleBodyValidationView), pointer :: this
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
    this%jclass = 'NewTitleBodyValidationView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
        associate (jstatic_N70633 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N70633%jm_contains_1(jtemp1%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('View Name: ' // j_transformInfoInterface%jm_getName_0()), this, 'NewTitleBodyValidationView()')
        end if
        end associate
        this%f_titleBody => TitleBodyValidation_jnew_0()
  end function

  recursive function NewTitleBodyValidationView_jm_toXmlDoc_0(this) result(jresult)
    class(NewTitleBodyValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function NewTitleBodyValidationView_jm_isValid_0(this) result(jresult)
    class(NewTitleBodyValidationView), target :: this
    logical :: jresult
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(TransformInfoInterface), pointer :: jtemp3
    class(CustomizerUtil), pointer :: jtemp4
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
            associate (jstatic_N70894 => LogConfigTypes_jstatic_LOGGING())
            jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N70894%jm_contains_1(jtemp2%f_VIEW)) then
                jtemp3 => this%jm_getTransformInfoInterface_0()
                call this%f_logUtil%jm_putF_3(('View Name: ' // jtemp3%jm_getName_0()), this, this%f_commonStrings%f_IS_VALID)
            end if
            end associate
            block
                jtemp4 => CustomizerUtil_jm_getInstance_0()
                call jtemp4%jm_insert_2(this%jm_getTransformInfoInterface_0(), DomNodeInterface_jcast(this%f_titleBody))
            end block
            jresult = .true.
            return
  end function

  recursive function NewTitleBodyValidationView_jm_validationInfo_0(this) result(jresult)
    class(NewTitleBodyValidationView), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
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
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_titleBody%jm_validationInfo_0())
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function NewTitleBodyValidationView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(NewTitleBodyValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function NewTitleBodyValidationView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(NewTitleBodyValidationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function NewTitleBodyValidationView_jm_view_0(this) result(jresult)
    class(NewTitleBodyValidationView), target :: this
    character(len=:), allocatable :: jresult
    class(ValidationOnlyTempUtil), pointer :: jtemp7
        jtemp7 => ValidationOnlyTempUtil_jm_getInstance_0()
        jresult = jtemp7%jm_view_1(NewTitleBodyValidationView_jas_ValidationComponentInte_69b2dd36(this))
        return
  end function

  recursive function NewTitleBodyValidationView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(NewTitleBodyValidationView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%TitleBodyCustomizerView%jm_getTransformInfoInterface_0()
        return
  end function
end module NewTitleBodyValidationView_m

