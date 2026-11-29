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
! package views.business.context.modules.storefront.customizer.includes.globals
module InsertGlobalsValidationView_m
  use JR_m
  use DomNodeInterface_m
  use LogUtil_m
  use ValidationComponentInterface_m
  use StringMaker_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use CustomizerUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  use GlobalsView_m
  implicit none

  type, extends(GlobalsView) :: InsertGlobalsValidationView
  contains
    procedure :: jm_toXmlDoc_0 => InsertGlobalsValidationView_jm_toXmlDoc_0
    procedure :: jm_isValid_0 => InsertGlobalsValidationView_jm_isValid_0
    procedure :: jm_validationInfo_0 => InsertGlobalsValidationView_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => InsertGlobalsValidationView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => InsertGlobalsValidationView_jm_toValidationInfoNode_1
    procedure :: jm_getTransformInfoInterface_0 => InsertGlobalsValidationView_jm_getTransformInfoInterface_0
  end type

  ! InsertGlobalsValidationView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: InsertGlobalsValidationView_jas_ValidationComponentInterface
    class(InsertGlobalsValidationView), pointer :: jtarget => null()
  end type


contains

  function InsertGlobalsValidationView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InsertGlobalsValidationView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InsertGlobalsValidationView)
      jresult => object
    class is (InsertGlobalsValidationView_jas_ValidationComponentInterface)
      jresult => object%jtarget
    end select
  end function

  function InsertGlobalsValidationView_jas_ValidationComponentInt_50515a53(object) result(jresult)
    class(InsertGlobalsValidationView), target :: object
    class(InsertGlobalsValidationView_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'InsertGlobalsValidationView'
    jresult%jtarget => object
  end function

  recursive function InsertGlobalsValidationView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(InsertGlobalsValidationView), pointer :: this
    allocate(this)
    this%jclass = 'InsertGlobalsValidationView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
  end function

  recursive function InsertGlobalsValidationView_jm_toXmlDoc_0(this) result(jresult)
    class(InsertGlobalsValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function InsertGlobalsValidationView_jm_isValid_0(this) result(jresult)
    class(InsertGlobalsValidationView), target :: this
    logical :: jresult
    logical :: j_isValid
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
            j_isValid = .true.
            jtemp1 => CustomizerUtil_jm_getInstance_0()
            call jtemp1%jm_insert_2(this%jm_getTransformInfoInterface_0(), DomNodeInterface_jcast(this))
            jresult = j_isValid
            return
  end function

  recursive function InsertGlobalsValidationView_jm_validationInfo_0(this) result(jresult)
    class(InsertGlobalsValidationView), target :: this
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
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function InsertGlobalsValidationView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(InsertGlobalsValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function InsertGlobalsValidationView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(InsertGlobalsValidationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function InsertGlobalsValidationView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(InsertGlobalsValidationView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%GlobalsView%jm_getTransformInfoInterface_0()
        return
  end function
end module InsertGlobalsValidationView_m

