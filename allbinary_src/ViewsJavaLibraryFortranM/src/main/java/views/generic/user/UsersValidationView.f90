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
module UsersValidationView_m
  use JR_m
  use UserEntityFactory_m
  use LogUtil_m
  use ValidationComponentInterface_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  use UsersView_m
  use UserEntity_m
  implicit none

  type, extends(UsersView) :: UsersValidationView
  contains
    procedure :: jm_isValid_0 => UsersValidationView_jm_isValid_0
    procedure :: jm_validationInfo_0 => UsersValidationView_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => UsersValidationView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => UsersValidationView_jm_toValidationInfoNode_1
    procedure :: jm_getTransformInfoInterface_0 => UsersValidationView_jm_getTransformInfoInterface_0
  end type

  ! UsersValidationView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: UsersValidationView_jas_ValidationComponentInterface
    class(UsersValidationView), pointer :: jtarget => null()
  end type


contains

  function UsersValidationView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UsersValidationView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UsersValidationView)
      jresult => object
    class is (UsersValidationView_jas_ValidationComponentInterface)
      jresult => object%jtarget
    end select
  end function

  function UsersValidationView_jas_ValidationComponentInterface_jnew(object) result(jresult)
    class(UsersValidationView), target :: object
    class(UsersValidationView_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'UsersValidationView'
    jresult%jtarget => object
  end function

  recursive function UsersValidationView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(UsersValidationView), pointer :: this
    class(UserEntity), pointer :: jtemp1
    allocate(this)
    this%jclass = 'UsersValidationView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
        jtemp1 => UserEntityFactory_jm_getInstance_0()
        this%f_userVector => jtemp1%jm_getCustomers_0()
  end function

  recursive function UsersValidationView_jm_isValid_0(this) result(jresult)
    class(UsersValidationView), target :: this
    logical :: jresult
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
            if ((this%f_userVector%jm_size_0() > 0)) then
                jresult = .true.
                return
            else
                jresult = .false.
                return
            end if
  end function

  recursive function UsersValidationView_jm_validationInfo_0(this) result(jresult)
    class(UsersValidationView), target :: this
    character(len=:), allocatable :: jresult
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
            jresult = 'No Users'
            return
  end function

  recursive function UsersValidationView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(UsersValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function UsersValidationView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(UsersValidationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function UsersValidationView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(UsersValidationView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%UsersView%jm_getTransformInfoInterface_0()
        return
  end function
end module UsersValidationView_m

