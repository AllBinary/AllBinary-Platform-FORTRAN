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
! package org.allbinary.gui.swing.workers
module JListSwingWorker_m
  use JR_m
  use SwingWorker_m
  use JList_m
  use ListModel_m
  implicit none

  type, extends(SwingWorker) :: JListSwingWorker
    class(JList), pointer :: f_jList => null()
    class(ListModel), pointer :: f_listModel => null()
  contains
    procedure :: jm_doInBackground_0 => JListSwingWorker_jm_doInBackground_0
    procedure :: jm_done_0 => JListSwingWorker_jm_done_0
    procedure :: jm_getJList_0 => JListSwingWorker_jm_getJList_0
    procedure :: jm_setJList_1 => JListSwingWorker_jm_setJList_1
    procedure :: jm_getListModel_0 => JListSwingWorker_jm_getListModel_0
    procedure :: jm_setListModel_1 => JListSwingWorker_jm_setListModel_1
  end type


contains

  function JListSwingWorker_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(JListSwingWorker), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (JListSwingWorker)
      jresult => object
    end select
  end function

  recursive function JListSwingWorker_jnew_2(j_jList, j_listModel) result(this)
    class(JList), target, optional :: j_jList
    class(ListModel), target, optional :: j_listModel
    class(JListSwingWorker), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'JListSwingWorker'
    
    
        call this%jm_setJList_1(j_jList)
        call this%jm_setListModel_1(j_listModel)
  end function

  recursive function JListSwingWorker_jm_doInBackground_0(this) result(jresult)
    class(JListSwingWorker), target :: this
    class(JObject), pointer :: jresult
        jresult => null()
        return
  end function

  recursive subroutine JListSwingWorker_jm_done_0(this)
    class(JListSwingWorker), target :: this
    class(JList), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => this%jm_getJList_0()
        call jtemp1%jm_setModel_1(this%jm_getListModel_0())
  end subroutine

  recursive function JListSwingWorker_jm_getJList_0(this) result(jresult)
    class(JListSwingWorker), target :: this
    class(JList), pointer :: jresult
        jresult => this%f_jList
        return
  end function

  recursive subroutine JListSwingWorker_jm_setJList_1(this, j_jList)
    class(JListSwingWorker), target :: this
    class(JList), target, optional :: j_jList
        this%f_jList => j_jList
  end subroutine

  recursive function JListSwingWorker_jm_getListModel_0(this) result(jresult)
    class(JListSwingWorker), target :: this
    class(ListModel), pointer :: jresult
        jresult => this%f_listModel
        return
  end function

  recursive subroutine JListSwingWorker_jm_setListModel_1(this, j_listModel)
    class(JListSwingWorker), target :: this
    class(ListModel), target, optional :: j_listModel
        this%f_listModel => j_listModel
  end subroutine
end module JListSwingWorker_m

