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
! package views.generic.address
module StatesView_m
  use JR_m
  use StreetAddressData_m
  use DomNodeInterface_m
  use ModDomHelper_m
  use FREEBLISKET_PATH_GLOBALS_m
  use URLGLOBALS_m
  use LogUtil_m
  use LineReader_m
  use CommonStrings_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  implicit none

  type, extends(DomNodeInterface) :: StatesView
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
  contains
    procedure :: jm_toXmlNode_1 => StatesView_jm_toXmlNode_1
  end type


contains

  function StatesView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StatesView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StatesView)
      jresult => object
    end select
  end function

  recursive function StatesView_jnew_0() result(this)
    class(StatesView), pointer :: this
    allocate(this)
    this%jclass = 'StatesView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
        continue
  end function

  recursive function StatesView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(StatesView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
    character(len=:), allocatable :: j_statesFile
    class(LineReader), pointer :: j_lineReader
    character(len=:), allocatable :: j_option
    class(FREEBLISKET_PATH_GLOBALS), pointer :: jtemp1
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
            j_node => j_document%jm_createElement_1(StreetAddressData_jstatic_STATES())
            jtemp1 => FREEBLISKET_PATH_GLOBALS_jm_getInstance_0()
            j_statesFile = ((URLGLOBALS_jm_getMainPath_0() // jtemp1%f_LINEDATAPATH) // 'states.txt')
            j_lineReader => LineReader_jnew_1(j_statesFile)
            do while (j_lineReader%jm_hasNext_0())
                j_option = j_lineReader%jm_next_0()
                call j_node%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_3(j_document, StreetAddressData_jstatic_STATE(), j_option))
            end do
            jresult => j_node
            return
  end function
end module StatesView_m

