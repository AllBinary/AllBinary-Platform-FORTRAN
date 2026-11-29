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
module UsersView_m
  use JR_m
  use BasicArrayList_m
  use UserDomNode_m
  use UsersData_m
  use User_m
  use DomNodeInterface_m
  use LogUtil_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use HttpStoreComponentView_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  implicit none

  type, extends(HttpStoreComponentView) :: UsersView
    class(BasicArrayList), pointer :: f_userVector => null()
  contains
    procedure :: jm_toXmlNode_1 => UsersView_jm_toXmlNode_1
    procedure :: jm_addDomNodeInterfaces_0 => UsersView_jm_addDomNodeInterfaces_0
    procedure :: jm_view_0 => UsersView_jm_view_0
  end type

  ! UsersView used as a DomNodeInterface
  type, extends(DomNodeInterface) :: UsersView_jas_DomNodeInterface
    class(UsersView), pointer :: jtarget => null()
  contains
    procedure :: jm_toXmlNode_1 => UsersView_jas_DomNodeInterface_jm_toXmlNode_1
  end type


contains

  function UsersView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UsersView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UsersView)
      jresult => object
    class is (UsersView_jas_DomNodeInterface)
      jresult => object%jtarget
    end select
  end function

  function UsersView_jas_DomNodeInterface_jnew(object) result(jresult)
    class(UsersView), target :: object
    class(UsersView_jas_DomNodeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'UsersView'
    jresult%jtarget => object
  end function

  recursive function UsersView_jas_DomNodeInterface_jm_toXmlNode_1(this, j_document) result(jresult)
    class(UsersView_jas_DomNodeInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    jresult => this%jtarget%jm_toXmlNode_1(j_document)
  end function

  recursive function UsersView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(UsersView), pointer :: this
    allocate(this)
    this%jclass = 'UsersView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        continue ! super()
  end function

  recursive function UsersView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(UsersView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_usersNode
    integer(4) :: j_size
    class(User), pointer :: j_userInterface
    class(Node), pointer :: j_node
    integer(4) :: j_index
    class(UserDomNode), pointer :: jtemp1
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
            j_usersNode => j_document%jm_createElement_1(UsersData_jstatic_NAME())
            j_size = this%f_userVector%jm_size_0()
            j_index = 0
            do while ((j_index < j_size))
                j_userInterface => User_jcast(this%f_userVector%jm_get_1(j_index))
                if (associated(j_userInterface)) then
                    jtemp1 => UserDomNode_jnew_1(j_userInterface)
                    j_node => jtemp1%jm_toXmlNode_1(j_document)
                    call j_usersNode%jm_appendChild_1(j_node)
                else
                    call this%f_logUtil%jm_putF_3('UserHelper', this, 'toXmlNode')
                end if
                j_index = j_index + 1
            end do
            jresult => j_usersNode
            return
  end function

  recursive subroutine UsersView_jm_addDomNodeInterfaces_0(this)
    class(UsersView), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_addDomNodeInterface_1(DomNodeInterface_jcast(this))
  end subroutine

  recursive function UsersView_jm_view_0(this) result(jresult)
    class(UsersView), target :: this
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
            call this%jm_addDomNodeInterfaces_0()
            jresult = this%HttpStoreComponentView%jm_view_0()
            return
  end function
end module UsersView_m

