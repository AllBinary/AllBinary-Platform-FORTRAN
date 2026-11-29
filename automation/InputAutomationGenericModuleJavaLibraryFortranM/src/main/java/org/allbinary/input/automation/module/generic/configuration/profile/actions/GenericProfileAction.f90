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
! package org.allbinary.input.automation.module.generic.configuration.profile.actions
module GenericProfileAction_m
  use JR_m
  use HashMap_m
  use DomNodeHelper_m
  use DomNodeInterface_m
  use DomSearchHelper_m
  use ModDomHelper_m
  use GenericProfileActionScript_m
  use StdUtil_m
  use LogUtil_m
  use Document_m
  use Node_m
  use GenericProfileActionJPanel_m
  use GenericProfileActionData_m
  implicit none

  type, extends(DomNodeInterface) :: GenericProfileAction
    class(LogUtil), pointer :: f_logUtil => null()
    character(len=:), allocatable :: f_name
    class(GenericProfileActionScript), pointer :: f_genericProfileActionScript => null()
    class(GenericProfileActionJPanel), pointer :: f_genericProfileActionJPanel => null()
  contains
    procedure :: jm_getName_0 => GenericProfileAction_jm_getName_0
    procedure :: jm_setName_1 => GenericProfileAction_jm_setName_1
    procedure :: jm_toHashMap_0 => GenericProfileAction_jm_toHashMap_0
    procedure :: jm_toXmlNode_1 => GenericProfileAction_jm_toXmlNode_1
    procedure :: jm_getGenericProfileActionScript_0 => GenericProfileAction_jm_getGenericProfileActionScript_0
    procedure :: jm_setGenericProfileActionScript_1 => GenericProfileAction_jm_setGenericProfileActionScript_1
  end type


contains

  function GenericProfileAction_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GenericProfileAction), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GenericProfileAction)
      jresult => object
    end select
  end function

  recursive function GenericProfileAction_jnew_2(j_genericProfileActionJPanel, j_node) result(this)
    class(GenericProfileActionJPanel), target, optional :: j_genericProfileActionJPanel
    class(Node), target, optional :: j_node
    class(GenericProfileAction), pointer :: this
    class(Node), pointer :: j_actionNameNode
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'GenericProfileAction'
    this%f_name = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
        j_actionNameNode => DomSearchHelper_jm_getNode_2(GenericProfileActionData_jstatic_NAME(), j_node%jm_getChildNodes_0())
        if (associated(j_actionNameNode)) then
            this%f_name = DomNodeHelper_jm_getTextNodeValue_1(j_actionNameNode)
        else
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        call this%jm_setGenericProfileActionScript_1(GenericProfileActionScript_jnew_2(this%f_genericProfileActionJPanel, j_node))
  end function

  recursive function GenericProfileAction_jnew_1(j_name) result(this)
    character(len=*), intent(in) :: j_name
    class(GenericProfileAction), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'GenericProfileAction'
    this%f_name = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
        this%f_name = j_name
        call this%jm_setGenericProfileActionScript_1(GenericProfileActionScript_jnew_1(this%f_genericProfileActionJPanel))
  end function

  recursive function GenericProfileAction_jm_getName_0(this) result(jresult)
    class(GenericProfileAction), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_name
        return
  end function

  recursive subroutine GenericProfileAction_jm_setName_1(this, j_name)
    class(GenericProfileAction), target :: this
    character(len=*), intent(in) :: j_name
        this%f_name = j_name
  end subroutine

  recursive function GenericProfileAction_jm_toHashMap_0(this) result(jresult)
    class(GenericProfileAction), target :: this
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(StdUtil), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => StdUtil_jm_getInstance_0()
        j_hashMap => jtemp1%jm_createHashMap_0()
        jdiscardRef => j_hashMap%jm_put_2(GenericProfileActionData_jstatic_NAME(), this%f_name)
        call this%f_logUtil%jm_putF_3(('HashMap: ' // j_hashMap%jm_toString_0()), this, 'toHashMap()')
        jresult => j_hashMap
        return
  end function

  recursive function GenericProfileAction_jm_toXmlNode_1(this, j_document) result(jresult)
    class(GenericProfileAction), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
    class(GenericProfileActionScript), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_node => ModDomHelper_jm_createNodeWithValueNodes_3(j_document, GenericProfileActionData_jstatic_NAME(), this%jm_toHashMap_0())
        jtemp2 => this%jm_getGenericProfileActionScript_0()
        call j_node%jm_appendChild_1(jtemp2%jm_toXmlNode_1(j_document))
        jresult => j_node
        return
  end function

  recursive function GenericProfileAction_jm_getGenericProfileActionScript_0(this) result(jresult)
    class(GenericProfileAction), target :: this
    class(GenericProfileActionScript), pointer :: jresult
        jresult => this%f_genericProfileActionScript
        return
  end function

  recursive subroutine GenericProfileAction_jm_setGenericProfileActionScript_1(this, j_genericProfileActionScript)
    class(GenericProfileAction), target :: this
    class(GenericProfileActionScript), target, optional :: j_genericProfileActionScript
        this%f_genericProfileActionScript => j_genericProfileActionScript
  end subroutine
end module GenericProfileAction_m

