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
! package views.generic.user
module NewUserView_m
  use JR_m
  use NewUserFactory_m
  use LogUtil_m
  use ValidationComponentInterface_m
  use StringMaker_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  use UserView_m
  implicit none

  type, extends(UserView) :: NewUserView
  contains
    procedure :: jm_isValid_0 => NewUserView_jm_isValid_0
    procedure :: jm_validationInfo_0 => NewUserView_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => NewUserView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => NewUserView_jm_toValidationInfoNode_1
    procedure :: jm_getTransformInfoInterface_0 => NewUserView_jm_getTransformInfoInterface_0
  end type

  ! NewUserView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: NewUserView_jas_ValidationComponentInterface
    class(NewUserView), pointer :: jtarget => null()
  end type


contains

  function NewUserView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(NewUserView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (NewUserView)
      jresult => object
    class is (NewUserView_jas_ValidationComponentInterface)
      jresult => object%jtarget
    end select
  end function

  function NewUserView_jas_ValidationComponentInterface_jnew(object) result(jresult)
    class(NewUserView), target :: object
    class(NewUserView_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'NewUserView'
    jresult%jtarget => object
  end function

  recursive function NewUserView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(NewUserView), pointer :: this
    allocate(this)
    this%jclass = 'NewUserView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
        this%f_user => NewUserFactory_jm_getInstance_0()
  end function

  recursive function NewUserView_jm_isValid_0(this) result(jresult)
    class(NewUserView), target :: this
    logical :: jresult
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jresult = .true.
            return
  end function

  recursive function NewUserView_jm_validationInfo_0(this) result(jresult)
    class(NewUserView), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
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
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1('Please Contact Administrator')
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function NewUserView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(NewUserView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function NewUserView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(NewUserView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function NewUserView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(NewUserView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%UserView%jm_getTransformInfoInterface_0()
        return
  end function
end module NewUserView_m

