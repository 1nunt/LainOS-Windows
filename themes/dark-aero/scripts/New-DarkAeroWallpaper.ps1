$ErrorActionPreference='Stop'
Add-Type -AssemblyName System.Drawing
Add-Type -AssemblyName System.Windows.Forms
$root=Join-Path $env:USERPROFILE 'Projects\LainOS-DarkAero'
$dest=Join-Path $env:USERPROFILE 'Pictures\Wallpapers'
New-Item -ItemType Directory -Force $dest | Out-Null
$screen=[Windows.Forms.Screen]::PrimaryScreen.Bounds
$W=[math]::Max(1920,$screen.Width); $H=[math]::Max(1080,$screen.Height)
$W=[int]$W; $H=[int]$H
$code=@'
using System;
using System.Drawing;
using System.Drawing.Drawing2D;
using System.Drawing.Imaging;
public static class LainDarkWallpaper {
 public static void Render(string file,int w,int h,int variant) {
  using(var bmp=new Bitmap(w,h,PixelFormat.Format24bppRgb))
  using(var g=Graphics.FromImage(bmp)) {
   g.SmoothingMode=SmoothingMode.AntiAlias;
   g.ScaleTransform(w/1920f,h/1080f);
   var bounds=new Rectangle(0,0,1920,1080);
   Color top=Color.FromArgb(4,7,15), bottom=variant==0?Color.FromArgb(14,35,53):Color.FromArgb(15,35,36);
   using(var bg=new LinearGradientBrush(bounds,top,bottom,90f)) g.FillRectangle(bg,bounds);
   var glow=new RectangleF(-420,100,2430,1460);
   using(var p=new GraphicsPath()) {
    p.AddEllipse(glow); using(var b=new PathGradientBrush(p)) {b.CenterPoint=new PointF(1160,790); b.CenterColor=variant==0?Color.FromArgb(140,24,84,129):Color.FromArgb(110,24,94,91); b.SurroundColors=new[]{Color.Transparent};g.FillPath(b,p);}
   }
   for(int i=0;i<6;i++) {
    using(var p=new GraphicsPath()) {
     float z=i*24;
     p.AddBezier(-160,850+z,500,170+z,960,1160-z,2080,300+z);
     p.AddBezier(2080,300+z,1050,1240-z,480,235+z,-160,920+z);
     p.CloseFigure();
     using(var b=new LinearGradientBrush(bounds,Color.Transparent,Color.Transparent,90f)) {
      var blend=new ColorBlend();blend.Positions=new[]{0f,.38f,.64f,.85f,1f};
      blend.Colors=new[]{Color.Transparent,Color.FromArgb(12,110,180,238),variant==0?Color.FromArgb(40,92,180,234):Color.FromArgb(38,62,203,169),Color.FromArgb(7,75,122,181),Color.Transparent}; b.InterpolationColors=blend;g.FillPath(b,p);
     }
     using(var pen=new Pen(Color.FromArgb(25,160,213,252),1.2f))g.DrawPath(pen,p);
    }
   }
   using(var p=new GraphicsPath()) {
    p.AddBezier(-180,820,430,475,1080,1030,2090,500);
    using(var pen=new Pen(Color.FromArgb(92,137,210,255),1.7f))g.DrawPath(pen,p);
   }
   Random r=new Random(120+variant);
   using(var brush=new SolidBrush(Color.FromArgb(24,170,220,255)))for(int i=0;i<95;i++){float x=r.Next(1920),y=r.Next(1080);g.FillEllipse(brush,x,y,1.2f,1.2f);}
   bmp.Save(file,ImageFormat.Png);
  }
 }
}
'@
Add-Type -TypeDefinition $code -ReferencedAssemblies System.Drawing
[LainDarkWallpaper]::Render((Join-Path $dest 'LainOS-DarkAero-Midnight.png'),$W,$H,0)
[LainDarkWallpaper]::Render((Join-Path $dest 'LainOS-DarkAero-DeepSea.png'),$W,$H,1)
$wall=(Get-ItemProperty 'HKCU:\Control Panel\Desktop').Wallpaper
Set-Content (Join-Path $root 'previous-wallpaper.txt') $wall -Encoding UTF8
Add-Type -TypeDefinition 'using System.Runtime.InteropServices; public static class LainApply { [DllImport("user32.dll", CharSet=CharSet.Unicode, SetLastError=true)] public static extern bool SystemParametersInfo(int action,int param,string path,int flags); }'
$new=Join-Path $dest 'LainOS-DarkAero-Midnight.png'
"APPLIED="+[LainApply]::SystemParametersInfo(20,0,$new,3)
"SCREEN=$W x $H"
Get-ChildItem $dest -Filter 'LainOS-DarkAero-*.png' | Select-Object Name,Length | Format-Table -AutoSize
