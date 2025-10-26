object MainForm: TMainForm
  Left = 500
  Top = 115
  Caption = 'MainForm'
  ClientHeight = 816
  ClientWidth = 759
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -20
  Font.Name = 'Arial Narrow'
  Font.Style = []
  Position = poDesigned
  OnCreate = FormCreate
  DesignSize = (
    759
    816)
  TextHeight = 24
  object lblMoveCounter: TLabel
    Left = 151
    Top = 777
    Width = 69
    Height = 28
    Anchors = [akLeft, akBottom]
    Caption = 'Mosse'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -20
    Font.Name = 'Arial Black'
    Font.Style = []
    ParentFont = False
  end
  object MasterPan: TPanel
    Left = -8
    Top = 8
    Width = 760
    Height = 760
    BorderStyle = bsSingle
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -20
    Font.Name = 'Arial Narrow'
    Font.Style = []
    ParentBackground = False
    ParentFont = False
    TabOrder = 0
  end
  object btnNewGame: TButton
    Left = 8
    Top = 774
    Width = 113
    Height = 34
    Anchors = [akLeft, akBottom]
    Caption = 'New Game'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -20
    Font.Name = 'Arial Narrow'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    OnClick = btnNewGameClick
    ExplicitTop = 766
  end
  object btnExit: TButton
    Left = 639
    Top = 774
    Width = 113
    Height = 34
    Anchors = [akRight, akBottom]
    Caption = 'Exit'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -20
    Font.Name = 'Arial Narrow'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    OnClick = btnExitClick
    ExplicitLeft = 637
    ExplicitTop = 766
  end
  object txtMoveCounter: TEdit
    Left = 226
    Top = 774
    Width = 121
    Height = 36
    Anchors = [akLeft, akBottom]
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -20
    Font.Name = 'Arial Black'
    Font.Style = []
    NumbersOnly = True
    ParentFont = False
    ReadOnly = True
    TabOrder = 3
    Text = '0'
    ExplicitTop = 766
  end
end
