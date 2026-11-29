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
! package org.allbinary.game.displayable.canvas
module GameCanvasRunnableInterface_m
  use JR_m
  use CommandListener_m
  use ItemStateListener_m
  use GameStateCompositeInterface_m
  use PaintableInterface_m
  use RunnableInterface_m
  use ABHashtable_m
  use Graphics_m
  use Item_m
  use GameState_m
  implicit none

  type, extends(RunnableInterface) :: GameCanvasRunnableInterface
  contains
    procedure :: jm_getTitle_0 => GameCanvasRunnableInterface_jm_getTitle_0
    procedure :: jm_isInitialized_0 => GameCanvasRunnableInterface_jm_isInitialized_0
    procedure :: jm_isPaused_0 => GameCanvasRunnableInterface_jm_isPaused_0
    procedure :: jm_unPause_0 => GameCanvasRunnableInterface_jm_unPause_0
    procedure :: jm_pause_0 => GameCanvasRunnableInterface_jm_pause_0
    procedure :: jm_isHighScoreSubmitted_0 => GameCanvasRunnableInterface_jm_isHighScoreSubmitted_0
    procedure :: jm_setHighScoreSubmitted_1 => GameCanvasRunnableInterface_jm_setHighScoreSubmitted_1
    procedure :: jm_processGameOver_0 => GameCanvasRunnableInterface_jm_processGameOver_0
    procedure :: jm_isGameOver_0 => GameCanvasRunnableInterface_jm_isGameOver_0
    procedure :: jm_initCommands_1 => GameCanvasRunnableInterface_jm_initCommands_1
    procedure :: jm_getCurrentStateHashtable_0 => GameCanvasRunnableInterface_jm_getCurrentStateHashtable_0
    procedure :: jm_getLoadStateHashtable_0 => GameCanvasRunnableInterface_jm_getLoadStateHashtable_0
    procedure :: jm_setLoadStateHashtable_1 => GameCanvasRunnableInterface_jm_setLoadStateHashtable_1
    procedure :: jm_getType_0 => GameCanvasRunnableInterface_jm_getType_0
    procedure :: jm_paint_1 => GameCanvasRunnableInterface_jm_paint_1
    procedure :: jm_paintThreed_1 => GameCanvasRunnableInterface_jm_paintThreed_1
    procedure :: jm_itemStateChanged_1 => GameCanvasRunnableInterface_jm_itemStateChanged_1
    procedure :: jm_getGameState_0 => GameCanvasRunnableInterface_jm_getGameState_0
    procedure :: jm_setGameState_1 => GameCanvasRunnableInterface_jm_setGameState_1
  end type

  ! GameCanvasRunnableInterface used as a PaintableInterface
  type, extends(PaintableInterface) :: GameCanvasRunnableInterface_jas_PaintableInterface
    class(GameCanvasRunnableInterface), pointer :: jtarget => null()
  contains
    procedure :: jm_paint_1 => GameCanvasRunnableInterface_jas_PaintableInterface_jm_paint_1
    procedure :: jm_paintThreed_1 => GameCanvasRunnableInterface_jas_PaintableInterface_jm__4d9b0c08
  end type

  ! GameCanvasRunnableInterface used as a ItemStateListener
  type, extends(ItemStateListener) :: GameCanvasRunnableInterface_jas_ItemStateListener
    class(GameCanvasRunnableInterface), pointer :: jtarget => null()
  contains
    procedure :: jm_itemStateChanged_1 => GameCanvasRunnableInterface_jas_ItemStateListener_jm_i_8711d187
  end type

  ! GameCanvasRunnableInterface used as a GameStateCompositeInterface
  type, extends(GameStateCompositeInterface) :: GameCanvasRunnableInterface_jas_GameStateCompositeInterface
    class(GameCanvasRunnableInterface), pointer :: jtarget => null()
  contains
    procedure :: jm_getGameState_0 => GameCanvasRunnableInterface_jas_GameStateCompositeInte_85291478
    procedure :: jm_setGameState_1 => GameCanvasRunnableInterface_jas_GameStateCompositeInte_1b8e87ed
  end type


contains

  function GameCanvasRunnableInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GameCanvasRunnableInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GameCanvasRunnableInterface)
      jresult => object
    class is (GameCanvasRunnableInterface_jas_PaintableInterface)
      jresult => object%jtarget
    class is (GameCanvasRunnableInterface_jas_ItemStateListener)
      jresult => object%jtarget
    class is (GameCanvasRunnableInterface_jas_GameStateCompositeInterface)
      jresult => object%jtarget
    end select
  end function

  function GameCanvasRunnableInterface_jas_PaintableInterface_jnew(object) result(jresult)
    class(GameCanvasRunnableInterface), target :: object
    class(GameCanvasRunnableInterface_jas_PaintableInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'GameCanvasRunnableInterface'
    jresult%jtarget => object
  end function

  recursive subroutine GameCanvasRunnableInterface_jas_PaintableInterface_jm_paint_1(this, j_graphics)
    class(GameCanvasRunnableInterface_jas_PaintableInterface), target :: this
    class(Graphics), target, optional :: j_graphics
    call this%jtarget%jm_paint_1(j_graphics)
  end subroutine

  recursive subroutine GameCanvasRunnableInterface_jas_PaintableInterface_jm__4d9b0c08(this, j_graphics)
    class(GameCanvasRunnableInterface_jas_PaintableInterface), target :: this
    class(Graphics), target, optional :: j_graphics
    call this%jtarget%jm_paintThreed_1(j_graphics)
  end subroutine

  function GameCanvasRunnableInterface_jas_ItemStateListener_jnew(object) result(jresult)
    class(GameCanvasRunnableInterface), target :: object
    class(GameCanvasRunnableInterface_jas_ItemStateListener), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'GameCanvasRunnableInterface'
    jresult%jtarget => object
  end function

  recursive subroutine GameCanvasRunnableInterface_jas_ItemStateListener_jm_i_8711d187(this, j_item)
    class(GameCanvasRunnableInterface_jas_ItemStateListener), target :: this
    class(Item), target, optional :: j_item
    call this%jtarget%jm_itemStateChanged_1(j_item)
  end subroutine

  function GameCanvasRunnableInterface_jas_GameStateCompositeInte_370b9a34(object) result(jresult)
    class(GameCanvasRunnableInterface), target :: object
    class(GameCanvasRunnableInterface_jas_GameStateCompositeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'GameCanvasRunnableInterface'
    jresult%jtarget => object
  end function

  recursive function GameCanvasRunnableInterface_jas_GameStateCompositeInte_85291478(this) result(jresult)
    class(GameCanvasRunnableInterface_jas_GameStateCompositeInterface), target :: this
    class(GameState), pointer :: jresult
    jresult => this%jtarget%jm_getGameState_0()
  end function

  recursive subroutine GameCanvasRunnableInterface_jas_GameStateCompositeInte_1b8e87ed(this, j_gameState)
    class(GameCanvasRunnableInterface_jas_GameStateCompositeInterface), target :: this
    class(GameState), target, optional :: j_gameState
    call this%jtarget%jm_setGameState_1(j_gameState)
  end subroutine

  function GameCanvasRunnableInterface_jnew_0() result(this)
    class(GameCanvasRunnableInterface), pointer :: this
    allocate(this)
    this%jclass = 'GameCanvasRunnableInterface'
  end function

  recursive function GameCanvasRunnableInterface_jm_getTitle_0(this) result(jresult)
    class(GameCanvasRunnableInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: GameCanvasRunnableInterface.getTitle'
  end function

  recursive function GameCanvasRunnableInterface_jm_isInitialized_0(this) result(jresult)
    class(GameCanvasRunnableInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: GameCanvasRunnableInterface.isInitialized'
  end function

  recursive function GameCanvasRunnableInterface_jm_isPaused_0(this) result(jresult)
    class(GameCanvasRunnableInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: GameCanvasRunnableInterface.isPaused'
  end function

  recursive subroutine GameCanvasRunnableInterface_jm_unPause_0(this)
    class(GameCanvasRunnableInterface), target :: this
    error stop 'AbstractMethodError: GameCanvasRunnableInterface.unPause'
  end subroutine

  recursive subroutine GameCanvasRunnableInterface_jm_pause_0(this)
    class(GameCanvasRunnableInterface), target :: this
    error stop 'AbstractMethodError: GameCanvasRunnableInterface.pause'
  end subroutine

  recursive function GameCanvasRunnableInterface_jm_isHighScoreSubmitted_0(this) result(jresult)
    class(GameCanvasRunnableInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: GameCanvasRunnableInterface.isHighScoreSubmitted'
  end function

  recursive subroutine GameCanvasRunnableInterface_jm_setHighScoreSubmitted_1(this, j_highScoreSubmitted)
    class(GameCanvasRunnableInterface), target :: this
    logical, value :: j_highScoreSubmitted
    error stop 'AbstractMethodError: GameCanvasRunnableInterface.setHighScoreSubmitted'
  end subroutine

  recursive subroutine GameCanvasRunnableInterface_jm_processGameOver_0(this)
    class(GameCanvasRunnableInterface), target :: this
    error stop 'AbstractMethodError: GameCanvasRunnableInterface.processGameOver'
  end subroutine

  recursive function GameCanvasRunnableInterface_jm_isGameOver_0(this) result(jresult)
    class(GameCanvasRunnableInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: GameCanvasRunnableInterface.isGameOver'
  end function

  recursive subroutine GameCanvasRunnableInterface_jm_initCommands_1(this, j_cmdListener)
    class(GameCanvasRunnableInterface), target :: this
    class(CommandListener), target, optional :: j_cmdListener
    error stop 'AbstractMethodError: GameCanvasRunnableInterface.initCommands'
  end subroutine

  recursive function GameCanvasRunnableInterface_jm_getCurrentStateHashtable_0(this) result(jresult)
    class(GameCanvasRunnableInterface), target :: this
    class(ABHashtable), pointer :: jresult
    error stop 'AbstractMethodError: GameCanvasRunnableInterface.getCurrentStateHashtable'
  end function

  recursive function GameCanvasRunnableInterface_jm_getLoadStateHashtable_0(this) result(jresult)
    class(GameCanvasRunnableInterface), target :: this
    class(ABHashtable), pointer :: jresult
    error stop 'AbstractMethodError: GameCanvasRunnableInterface.getLoadStateHashtable'
  end function

  recursive subroutine GameCanvasRunnableInterface_jm_setLoadStateHashtable_1(this, j_hashtable)
    class(GameCanvasRunnableInterface), target :: this
    class(ABHashtable), target, optional :: j_hashtable
    error stop 'AbstractMethodError: GameCanvasRunnableInterface.setLoadStateHashtable'
  end subroutine

  recursive function GameCanvasRunnableInterface_jm_getType_0(this) result(jresult)
    class(GameCanvasRunnableInterface), target :: this
    integer(4) :: jresult
    error stop 'AbstractMethodError: GameCanvasRunnableInterface.getType'
  end function

  recursive subroutine GameCanvasRunnableInterface_jm_paint_1(this, j_graphics)
    class(GameCanvasRunnableInterface), target :: this
    class(Graphics), target, optional :: j_graphics
    error stop 'AbstractMethodError: GameCanvasRunnableInterface.paint'
  end subroutine

  recursive subroutine GameCanvasRunnableInterface_jm_paintThreed_1(this, j_graphics)
    class(GameCanvasRunnableInterface), target :: this
    class(Graphics), target, optional :: j_graphics
    error stop 'AbstractMethodError: GameCanvasRunnableInterface.paintThreed'
  end subroutine

  recursive subroutine GameCanvasRunnableInterface_jm_itemStateChanged_1(this, j_item)
    class(GameCanvasRunnableInterface), target :: this
    class(Item), target, optional :: j_item
    error stop 'AbstractMethodError: GameCanvasRunnableInterface.itemStateChanged'
  end subroutine

  recursive function GameCanvasRunnableInterface_jm_getGameState_0(this) result(jresult)
    class(GameCanvasRunnableInterface), target :: this
    class(GameState), pointer :: jresult
    error stop 'AbstractMethodError: GameCanvasRunnableInterface.getGameState'
  end function

  recursive subroutine GameCanvasRunnableInterface_jm_setGameState_1(this, j_gameState)
    class(GameCanvasRunnableInterface), target :: this
    class(GameState), target, optional :: j_gameState
    error stop 'AbstractMethodError: GameCanvasRunnableInterface.setGameState'
  end subroutine
end module GameCanvasRunnableInterface_m

