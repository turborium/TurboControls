// =====================================================================================================================
// *** TurboControls LCL Library ***
//
// Copyright (c) 2025-2026 Turborium
// License: Turborium Modified MIT License or GPL v3.
// See LICENSE.txt for the full license text of the Turborium Modified MIT License.
// SPDX-License-Identifier: LicenseRef-Turborium-Modified-MIT OR GPL-3.0-or-later
//
// Note:
//   Users may obtain a commercial version of this software without the requirement
//   to display the "About" notice in their application. Such commercial license is
//   available directly from Turborium under separate terms and conditions.
//
// github.com/turborium/TurboControls
// Telegram: @turborium
// =====================================================================================================================

unit TurboCommonControls;

{$MODE DELPHIUNICODE}
{$ASSERTIONS ON}
{$RANGECHECKS ON}
{$OVERFLOWCHECKS ON}
{$OPTIMIZATION ON}
{$SCOPEDENUMS ON}

interface

uses
  Classes, SysUtils, Types, Math, Forms, LCLIntf, LMessages, StdCtrls, Menus, Controls, ComCtrls, ImgList, Themes,
  LCLType, Graphics, Buttons, IntfGraphics, WSReferences, TurboControls, FpImage, ExtendedNotebook;

type

  { TTurboScrollEvent }

  TTurboScrollEvent = procedure(Sender: TObject; ScrollPosition: TPoint) of object;

  { TTurboScrollBox }

  TTurboScrollBox = class(TScrollBox)
  private
    FImmediateRepaint: Boolean;
    FScrollEvent: TTurboScrollEvent;
  protected
    procedure WMHScroll(var Message: TLMHScroll); message LM_HSCROLL;
    procedure WMVScroll(var Message: TLMVScroll); message LM_VSCROLL;
  public
    constructor Create(Owner: TComponent); override;
    procedure ScrollBy(DeltaX, DeltaY: Integer); override;
  published
    property ImmediateRepaint: Boolean read FImmediateRepaint write FImmediateRepaint default True;
    property OnScroll: TTurboScrollEvent read FScrollEvent write FScrollEvent;
  end;

  { TTurboDropDownButton }

  TTurboDropDownButton = class(TButton)
  private
    FDropDownMenu: TPopupMenu;
    procedure SetDropDownMenu(Value: TPopupMenu);
  protected
    procedure Notification(Component: TComponent; Operation: TOperation); override;
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
  public
    procedure Click(); override;
  published
    property DropDownMenu: TPopupMenu read FDropDownMenu write SetDropDownMenu;
  end;

  { TTurboDropDownBitBtn }

  TTurboDropDownBitBtn = class(TBitBtn)
  private
    FDropDownMenu: TPopupMenu;
    procedure SetDropDownMenu(Value: TPopupMenu);
  protected
    procedure Notification(Component: TComponent; Operation: TOperation); override;
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
  public
    procedure Click(); override;
  published
    property DropDownMenu: TPopupMenu read FDropDownMenu write SetDropDownMenu;
  end;

  { TTurboTabSheet }

  TTurboTabSheet = class(TTabSheet)
  private
    FActiveContent: TControl;
    FContent: TControl;
    procedure AttachContent(Content: TControl);
    procedure DeattachContent();
    procedure AlignContent();
    procedure SetContent(Value: TControl);
  protected
    procedure DoShow(); override;
    procedure DoHide(); override;
    procedure Resize(); override;
  public
    property Content: TControl read FContent write SetContent;
    property ActiveContent: TControl read FActiveContent;
  end;

  { TTurboNotebookPrepareContentEvent }

  TTurboNotebookPrepareContentEvent = procedure(Sender: TObject; TabSheet: TTurboTabSheet; var Content: TControl) of object;

  { TTurboNotebookPageVisibleEvent }

  TTurboNotebookPageVisibleEvent = procedure(Sender: TObject; TabSheet: TTurboTabSheet; Content: TControl) of object;

  { TTurboNotebookPageChangeEvent }

  TTurboNotebookPageChangeEvent = procedure(Sender: TObject; TabSheet: TTabSheet; Content: TControl) of object;

  { TTurboNotebook }

  TTurboNotebook = class(TExtendedNotebook)
  private
    FAutoAlignContent: Boolean;
    FContent: TControl;
    FAddingPages: Boolean;
    FOnPrepareContent: TTurboNotebookPrepareContentEvent;
    FOnPageShow: TTurboNotebookPageVisibleEvent;
    FOnPageHide: TTurboNotebookPageVisibleEvent;
    FOnPageChange: TTurboNotebookPageChangeEvent;
    procedure SetAutoAlignContent(Value: Boolean);
    procedure SetContent(Value: TControl);
    function GetActiveContent(): TControl;
  protected
    function GetPageClass(): TCustomPageClass; override;
    procedure CNNotify(var Message: TLMNotify); message CN_NOTIFY;
    procedure CreateWnd(); override;
  public
    constructor Create(Owner: TComponent); override;
    property Content: TControl read FContent write SetContent;
    property ActiveContent: TControl read GetActiveContent;
  published
    property AutoAlignContent: Boolean read FAutoAlignContent write SetAutoAlignContent default True;
    property OnPrepareContent: TTurboNotebookPrepareContentEvent read FOnPrepareContent write FOnPrepareContent;
    property OnPageShow: TTurboNotebookPageVisibleEvent read FOnPageShow write FOnPageShow;
    property OnPageHide: TTurboNotebookPageVisibleEvent read FOnPageHide write FOnPageHide;
    property OnPageChange: TTurboNotebookPageChangeEvent read FOnPageChange write FOnPageChange;
  end;

  { TTurboToggleBox }

  TTurboToggleBox = class(TToggleBox)
  private
    FImageIndex: TImageIndex;
    FImages: TCustomImageList;
    FImageChangeLink: TChangeLink;
    FImageSpace: Integer;
    procedure ImageListChange(Sender: TObject);
    procedure SetImageIndex(Value: TImageIndex);
    procedure SetImages(Value: TCustomImageList);
    procedure SetImageSpace(Value: Integer);
  protected
    procedure CalculatePreferredSize(var PreferredWidth, PreferredHeight: Integer; WithThemeSpace: Boolean); override;
    procedure Notification(Component: TComponent; Operation: TOperation); override;
    procedure WMPaint(var Message: TLMPaint); message LM_PAINT;
  public
    constructor Create(Owner: TComponent); override;
    destructor Destroy(); override;
    procedure AutoAdjustLayout(Mode: TLayoutAdjustmentPolicy; const FromPPI, ToPPI, OldFormWidth, NewFormWidth: Integer); override;
  published
    property Images: TCustomImageList read FImages write SetImages;
    property ImageIndex: TImageIndex read FImageIndex write SetImageIndex default -1;
    property ImageSpace: Integer read FImageSpace write SetImageSpace default -1;
  end;

  { TTurboTintImageList }

  TTurboTintImageList = class;

  { TTurboTintImageListResolution }

  TTurboTintImageListResolution = class(TCustomImageListResolution)
  protected
    function WSCreateReference(Params: TCreateParams): PWSReference; override;
  public
    procedure RefreshTint();
  end;

  { TTurboTintImageList }

  TTurboTintImageList = class(TImageList)
  private
    FTintColor: TColor;
    FChangeLink: TChangeLink;
    procedure SetTintColor(Value: TColor);
    procedure ImageListChanged(Sender: TObject);
  protected
    function GetResolutionClass(): TCustomImageListResolutionClass; override;
  public
    constructor Create(Owner: TComponent); override;
    destructor Destroy(); override;
    procedure Refresh();
  published
    property TintColor: TColor read FTintColor write SetTintColor default clDefault;
  end;

procedure RecolorImageList(List: TCustomImageList; Color: TColor);

implementation

uses
  WSImgList;

procedure RecolorImageList(List: TCustomImageList; Color: TColor);
var
  FPColor: TFPColor;
  ResolutionIndex, ImageIndex: Integer;
  X, Y: Integer;
  Resolution: TCustomImageListResolution;
  Bitmap: TBitmap;
  IntfImage: TLazIntfImage;
  Pixel: TFPColor;
begin
  FPColor := TColorToFPColor(Color);

  List.BeginUpdate();
  try
    for ResolutionIndex := 0 to List.ResolutionCount - 1 do
    begin
      Resolution := List.ResolutionByIndex[ResolutionIndex];

      for ImageIndex := 0 to Resolution.Count - 1 do
      begin
        Bitmap := TBitmap.Create();
        try
          Resolution.GetBitmap(ImageIndex, Bitmap);

          IntfImage := Bitmap.CreateIntfImage();
          try
            for Y := 0 to IntfImage.Height - 1 do
              for X := 0 to IntfImage.Width - 1 do
              begin
                IntfImage.GetInternalColorProc(X, Y, Pixel);
                Pixel.Red := FPColor.Red;
                Pixel.Green := FPColor.Green;
                Pixel.Blue := FPColor.Blue;
                IntfImage.SetInternalColorProc(X, Y, Pixel);
              end;
            Bitmap.LoadFromIntfImage(IntfImage);
          finally
            IntfImage.Free();
          end;
          List.Replace(ImageIndex, Bitmap, nil, False);
        finally
          Bitmap.Free();
        end;
      end;
    end;
  finally
    List.EndUpdate();
  end;
end;

{ TTurboTintImageListResolution }

function TTurboTintImageListResolution.WSCreateReference(Params: TCreateParams): PWSReference;
var
  OriginalData: array of TRGBAQuad;
  PixelCount: Integer;
  Tint: TColor;
  I: Integer;
begin
  Tint := TTurboTintImageList(ImageList).FTintColor;

  if (Tint = clNone) or (Count = 0) then
  begin
    exit(inherited WSCreateReference(Params));
  end;

  if Tint = clDefault then
  begin
    Tint := ColorToRGB(clBtnText);
  end;

  Tint := ColorToRGB(Tint);

  // make array
  PixelCount := Count * Width * Height;
  SetLength(OriginalData, PixelCount);
  Move(FData[0], OriginalData[0], PixelCount * SizeOf(TRGBAQuad));

  try
    for I := 0 to PixelCount - 1 do
    begin
      FData[I].Red := Byte(Tint and $FF);
      FData[I].Green := Byte((Tint shr 8) and $FF);
      FData[I].Blue := Byte((Tint shr 16) and $FF);
    end;
    Result := inherited WSCreateReference(Params);
  finally
    Move(OriginalData[0], FData[0], PixelCount * SizeOf(TRGBAQuad));
  end;
end;

procedure TTurboTintImageListResolution.RefreshTint();
begin
  UpdateReference();
end;

{ TTurboTintImageList }

constructor TTurboTintImageList.Create(Owner: TComponent);
begin
  inherited Create(Owner);

  FTintColor := clDefault;

  FChangeLink := TChangeLink.Create();
  FChangeLink.OnChange := ImageListChanged;
  RegisterChanges(FChangeLink);
end;

destructor TTurboTintImageList.Destroy();
begin
  if FChangeLink <> nil then
  begin
    UnRegisterChanges(FChangeLink);
    FChangeLink.Free();
    FChangeLink := nil;
  end;
  inherited Destroy();
end;

procedure TTurboTintImageList.SetTintColor(Value: TColor);
begin
  if FTintColor = Value then
  begin
    exit;
  end;

  FTintColor := Value;
  MarkAsChanged();
  Change();
end;

procedure TTurboTintImageList.ImageListChanged(Sender: TObject);
var
  Resolution: TCustomImageListResolution;
begin
  for Resolution in Resolutions do
  begin
    if Resolution is TTurboTintImageListResolution then
    begin
      TTurboTintImageListResolution(Resolution).RefreshTint();
    end;
  end;
end;

function TTurboTintImageList.GetResolutionClass(): TCustomImageListResolutionClass;
begin
  Result := TTurboTintImageListResolution;
end;

procedure TTurboTintImageList.Refresh();
begin
  Change();
end;


{ TTurboScrollBox }

constructor TTurboScrollBox.Create(Owner: TComponent);
begin
  inherited Create(Owner);

  FImmediateRepaint := True;
end;

procedure TTurboScrollBox.WMHScroll(var Message: TLMHScroll);
begin
  inherited;

  if Assigned(FScrollEvent) then
  begin
    FScrollEvent(Self, TPoint.Create(HorzScrollBar.Position, VertScrollBar.Position));
  end;
end;

procedure TTurboScrollBox.WMVScroll(var Message: TLMVScroll);
begin
  inherited;

  if Assigned(FScrollEvent) then
  begin
    FScrollEvent(Self, TPoint.Create(HorzScrollBar.Position, VertScrollBar.Position));
  end;
end;

procedure TTurboScrollBox.ScrollBy(DeltaX, DeltaY: Integer);
begin
  inherited ScrollBy(DeltaX, DeltaY);

  {$IFDEF WINDOWS}
  if FImmediateRepaint then
  begin
    UpdateWindow(Handle);
  end;
  {$ENDIF}
end;

{ TTurboDropDownButton }

procedure TTurboDropDownButton.SetDropDownMenu(Value: TPopupMenu);
begin
  if FDropDownMenu <> Value then
  begin
    if FDropDownMenu <> nil then
    begin
      FDropDownMenu.RemoveFreeNotification(Self);
    end;

    FDropDownMenu := Value;

    if FDropDownMenu <> nil then
    begin
      FDropDownMenu.FreeNotification(Self);
    end;
  end;
end;

procedure TTurboDropDownButton.Notification(Component: TComponent; Operation: TOperation);
begin
  inherited Notification(Component, Operation);

  if Operation = opRemove then
  begin
    if Component = FDropDownMenu then
    begin
      FDropDownMenu := nil
    end;
  end;
end;

procedure TTurboDropDownButton.KeyDown(var Key: Word; Shift: TShiftState);
begin
  PrepareDropDownPopup(Self, FDropDownMenu);

  inherited KeyDown(Key, Shift);
end;

procedure TTurboDropDownButton.MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  PrepareDropDownPopup(Self, FDropDownMenu);

  inherited MouseDown(Button, Shift, X, Y);
end;

procedure TTurboDropDownButton.Click();
begin
  inherited Click();

  ShowDropDownPopup(Self, FDropDownMenu);
end;

{ TTurboDropDownBitBtn }

procedure TTurboDropDownBitBtn.SetDropDownMenu(Value: TPopupMenu);
begin
  if FDropDownMenu <> Value then
  begin
    if FDropDownMenu <> nil then
    begin
      FDropDownMenu.RemoveFreeNotification(Self);
    end;

    FDropDownMenu := Value;

    if FDropDownMenu <> nil then
    begin
      FDropDownMenu.FreeNotification(Self);
    end;
  end;
end;

procedure TTurboDropDownBitBtn.Notification(Component: TComponent; Operation: TOperation);
begin
  inherited Notification(Component, Operation);

  if Operation = opRemove then
  begin
    if Component = FDropDownMenu then
    begin
      FDropDownMenu := nil
    end;
  end;
end;

procedure TTurboDropDownBitBtn.KeyDown(var Key: Word; Shift: TShiftState);
begin
  PrepareDropDownPopup(Self, FDropDownMenu);

  inherited KeyDown(Key, Shift);
end;

procedure TTurboDropDownBitBtn.MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  PrepareDropDownPopup(Self, FDropDownMenu);

  inherited MouseDown(Button, Shift, X, Y);
end;

procedure TTurboDropDownBitBtn.Click();
begin
  inherited Click();

  ShowDropDownPopup(Self, FDropDownMenu);
end;

{ TTurboTabSheet }

procedure TTurboTabSheet.AttachContent(Content: TControl);
begin
  DeattachContent();

  if Content <> nil then
  begin
    FActiveContent := Content;
    FActiveContent.Parent := Self;
  end;

  AlignContent();
end;

procedure TTurboTabSheet.DeattachContent();
begin
  if (FActiveContent <> nil) then
  begin
    FActiveContent.Parent := nil;
    FActiveContent := nil;
  end;
end;

procedure TTurboTabSheet.AlignContent();
begin
  if (FActiveContent <> nil) and (FActiveContent.Align = alNone) and (PageControl is TTurboNotebook) and (TTurboNotebook(PageControl).FAutoAlignContent) then
  begin
    FActiveContent.SetBounds(
      FActiveContent.BorderSpacing.AroundLeft,
      FActiveContent.BorderSpacing.AroundTop,
      ClientWidth - FActiveContent.BorderSpacing.AroundLeft - FActiveContent.BorderSpacing.AroundRight,
      ClientHeight - FActiveContent.BorderSpacing.AroundTop - FActiveContent.BorderSpacing.AroundBottom
    );
  end;
end;

procedure TTurboTabSheet.SetContent(Value: TControl);
begin
  if FContent <> Value then
  begin
    FContent := Value;

    if Self.Visible then
    begin
      AttachContent(FContent);
    end;
  end;
end;

procedure TTurboTabSheet.DoShow();
var
  NewContent: TControl;
begin
  if PageControl is TTurboNotebook then
  begin
    NewContent := nil;
    if Assigned(TTurboNotebook(PageControl).FOnPrepareContent) then
    begin
      TTurboNotebook(PageControl).FOnPrepareContent(TTurboNotebook(PageControl), Self, NewContent);
    end;

    if NewContent <> nil then
    begin
      AttachContent(NewContent);
    end else
    if (FContent <> nil) then
    begin
      AttachContent(FContent);
    end else
    begin
      AttachContent(TTurboNotebook(PageControl).FContent);
    end;

    if Assigned(TTurboNotebook(PageControl).FOnPageShow) then
    begin
      TTurboNotebook(PageControl).FOnPageShow(TTurboNotebook(PageControl), Self, FActiveContent);
    end;
  end;

  inherited DoShow();
end;

procedure TTurboTabSheet.DoHide();
begin
  inherited DoHide();

  if PageControl is TTurboNotebook then
  begin
    try
      if Assigned(TTurboNotebook(PageControl).FOnPageHide) then
      begin
        TTurboNotebook(PageControl).FOnPageHide(TTurboNotebook(PageControl), Self, FActiveContent);
      end;
    finally
      DeattachContent();
    end;
  end;
end;

procedure TTurboTabSheet.Resize();
begin
  if PageControl is TTurboNotebook then
  begin
    AlignContent();
  end;

  inherited Resize();
end;

{ TTurboNotebook }

constructor TTurboNotebook.Create(Owner: TComponent);
begin
  inherited Create(Owner);

  FAutoAlignContent := True;
end;

function TTurboNotebook.GetPageClass(): TCustomPageClass;
begin
  Result := TTurboTabSheet;
end;

procedure TTurboNotebook.CNNotify(var Message: TLMNotify);
begin
  inherited;

  if (Message.NMHdr.Code = TCN_SELCHANGE) and (not FAddingPages) and ([csLoading, csDestroying] * ComponentState = []) then
  begin
    if Assigned(FOnPageChange) then
    begin
      FOnPageChange(Self, ActivePage, GetActiveContent());
    end;
  end;
end;

procedure TTurboNotebook.CreateWnd();
begin
  FAddingPages := True;
  try
    inherited CreateWnd();
  finally
    FAddingPages := False;
  end;
end;

procedure TTurboNotebook.SetContent(Value: TControl);
begin
  if FContent <> Value then
  begin
    FContent := Value;

    if (ActivePage is TTurboTabSheet) and (TTurboTabSheet(ActivePage).FContent = nil) then
    begin
      TTurboTabSheet(ActivePage).AttachContent(FContent);
    end;
  end;
end;

procedure TTurboNotebook.SetAutoAlignContent(Value: Boolean);
begin
  if FAutoAlignContent <> Value then
  begin
    FAutoAlignContent := Value;
    if ActivePage is TTurboTabSheet then
    begin
      TTurboTabSheet(ActivePage).AlignContent();
    end;
  end;
end;

function TTurboNotebook.GetActiveContent(): TControl;
begin
  if ActivePage is TTurboTabSheet then
  begin
    Result := TTurboTabSheet(ActivePage).FActiveContent;
  end;
end;

{ TTurboToggleBox }

constructor TTurboToggleBox.Create(Owner: TComponent);
begin
  inherited Create(Owner);

  FImageIndex := -1;
  FImageChangeLink := TChangeLink.Create();
  FImageChangeLink.OnChange := ImageListChange;
  FImageSpace := -1;
end;

destructor TTurboToggleBox.Destroy();
begin
  FImageChangeLink.Free();

  inherited Destroy();
end;

procedure TTurboToggleBox.SetImages(Value: TCustomImageList);
begin
  if FImages <> Value then
  begin
    if FImages <> nil then
    begin
      FImages.UnRegisterChanges(FImageChangeLink);
      FImages.RemoveFreeNotification(Self);
    end;
    FImages := Value;
    if FImages <> nil then
    begin
      FImages.FreeNotification(Self);
      FImages.RegisterChanges(FImageChangeLink);
    end;
    InvalidatePreferredSize();
    AdjustSize();
  end;
end;

procedure TTurboToggleBox.SetImageSpace(Value: Integer);
begin
  if Value < -1 then
  begin
    Value := -1;
  end;

  if FImageSpace <> Value then
  begin
    FImageSpace := Value;
    InvalidatePreferredSize();
    AdjustSize();
  end;
end;

procedure TTurboToggleBox.CalculatePreferredSize(var PreferredWidth, PreferredHeight: Integer; WithThemeSpace: Boolean);
var
  ImagesSize: TSize;
  Space: Integer;
begin
  if (FImages = nil) or (FImageIndex = -1) then
  begin
    inherited CalculatePreferredSize(PreferredWidth, PreferredHeight, WithThemeSpace);
  end else
  begin
    if FImageSpace = -1 then
    begin
      Space := Scale96ToFont(4);
    end else
    begin
      Space := FImageSpace;
    end;
    ImagesSize := FImages.SizeForPPI[0, Font.PixelsPerInch];
    PreferredWidth := ImagesSize.Width + Space * 2;
    PreferredHeight := ImagesSize.Height + Space * 2;
  end;
end;

procedure TTurboToggleBox.ImageListChange(Sender: TObject);
begin
  InvalidatePreferredSize();
  AdjustSize();
  Invalidate();
end;

procedure TTurboToggleBox.SetImageIndex(Value: TImageIndex);
begin
  if Value < -1 then
  begin
    Value := -1;
  end;

  if FImageIndex <> Value then
  begin
    FImageIndex := Value;

    InvalidatePreferredSize();
    AdjustSize();
  end;
end;

procedure TTurboToggleBox.Notification(Component: TComponent; Operation: TOperation);
begin
  inherited Notification(Component, Operation);

  if (Component = FImages) and (Operation = opRemove) then
  begin
    FImages := nil;
  end;
end;

procedure TTurboToggleBox.AutoAdjustLayout(Mode: TLayoutAdjustmentPolicy; const FromPPI, ToPPI, OldFormWidth, NewFormWidth: Integer);
begin
  inherited AutoAdjustLayout(Mode, FromPPI, ToPPI, OldFormWidth, NewFormWidth);

  if FImageSpace <> -1 then
  begin
    FImageSpace := MulDiv(FImageSpace, ToPPI, FromPPI);
  end;
end;

procedure TTurboToggleBox.WMPaint(var Message: TLMPaint);
var
  Canvas: TCanvas;
  ImagesSize: TSize;
begin
  if (csDestroying in ComponentState) or (not HandleAllocated) then
  begin
    exit;
  end;

  Include(FControlState, csCustomPaint);
  try
    inherited;

    Canvas := TCanvas.Create();
    try
      Canvas.Handle := Message.DC;
      if (FImages <> nil) and (FImageIndex <> -1) and (FImageIndex < FImages.Count) then
      begin
        ImagesSize := FImages.SizeForPPI[0, Font.PixelsPerInch];
        FImages.DrawForPPI(Canvas, Width div 2 - ImagesSize.Width div 2, Height div 2 - ImagesSize.Height div 2, FImageIndex, 0, Font.PixelsPerInch, GetCanvasScaleFactor(), Enabled);
      end;
    finally
      Canvas.Free();
    end;
  finally
    Exclude(FControlState, csCustomPaint);
  end;
end;

end.

