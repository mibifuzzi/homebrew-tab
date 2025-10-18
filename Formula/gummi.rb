# Documentation: https://docs.brew.sh/Formula-Cookbook
#                https://rubydoc.brew.sh/Formula
# PLEASE REMOVE ALL GENERATED COMMENTS BEFORE SUBMITTING YOUR PULL REQUEST!
class Gummi < Formula
  desc "Simple LaTeX editor"
  homepage "https://gummi.app"
  url "https://github.com/alexandervdm/gummi/archive/refs/tags/0.8.3.tar.gz"
  sha256 "8a8671a0966ea5211cb403ac7b2bae6a39f71703046a78d17b1293811476b14d"
  license "MIT"

  depends_on "adwaita-icon-theme"
  depends_on "cairo"
  depends_on "gdk-pixbuf"
  depends_on "glib"
  depends_on "gobject-introspection"
  depends_on "intltool"
  depends_on "gtk+3"
  depends_on "gtksourceview3"
  depends_on "poppler"
  depends_on "zegervdv/zathura/synctex" # see https://github.com/alexandervdm/gummi/issues/161
  depends_on "gtkspell3"
  depends_on "autoconf" => :build
  depends_on "automake" => :build
  depends_on "hicolor-icon-theme"
  depends_on "gsettings-desktop-schemas"
  depends_on "gettext"
  depends_on "gtk-mac-integration"

  patch :DATA
  # Additional dependency
  # resource "" do
  #   url ""
  #   sha256 ""
  # end

  def install
    system "./autogen.sh", "--prefix=#{prefix}"
    system "./configure", "--prefix=#{prefix}"
    system "make"
    system "make", "install"
  end

  def post_install
    system Formula["glib"].opt_bin/"glib-compile-schemas", HOMEBREW_PREFIX/"share/glib-2.0/schemas"
    system Formula["gtk+3"].opt_bin/"gtk3-update-icon-cache", "-qtf", HOMEBREW_PREFIX/"share/icons/hicolor"
  end

  test do
    # `test do` will create, run in and delete a temporary directory.
    #
    # This test will fail and we won't accept that! For Homebrew/homebrew-core
    # this will need to be a test that verifies the functionality of the
    # software. Run the test with `brew test gummi`. Options passed
    # to `brew install` such as `--HEAD` also need to be provided to `brew test`.
    #
    # The installed folder is not in the path, so use the entire path to any
    # executables being tested: `system bin/"program", "do", "something"`.
    system "false"
  end
end

__END__
diff -u a/src/gui/gui-preview.c b/src/gui/gui-preview.c
--- a/src/gui/gui-preview.c	2022-04-29 11:41:24
+++ b/src/gui/gui-preview.c	2025-10-18 20:30:21
@@ -58,10 +58,10 @@
 
 // compatibility fixes for libsynctex (>=1.16 && <=2.00):
 #ifdef USE_SYNCTEX1
-  typedef synctex_scanner_t synctex_scanner_p;
-  typedef synctex_node_t synctex_node_p;
-  #define synctex_display_query(scanner, file, line, column, page) synctex_display_query(scanner, file, line, column)
-  #define synctex_scanner_next_result(scanner) synctex_next_result(scanner)
+//typedef synctex_scanner_t synctex_scanner_p;
+//typedef synctex_node_t synctex_node_p;
+//#define synctex_display_query(scanner, file, line, column, page) synctex_display_query(scanner, file, line, column)
+//#define synctex_scanner_next_result(scanner) synctex_next_result(scanner)
 #endif
 
 #define page_inner(pc,i) (((pc)->pages + (i))->inner)

--- a/src/Makefile.am	2022-04-29 11:41:24
+++ b/src/Makefile.am	2025-10-18 20:37:51
@@ -2,7 +2,7 @@
 
 bin_PROGRAMS = gummi
 AM_CFLAGS = $(GUI_CFLAGS) \
-	    -Wl,-export-dynamic -Wall -O2 \
+	    -Wl,-O2 \
 	    -DGUMMI_LIBS=\"$(libdir)/$(PACKAGE)\" \
 	    -DGUMMI_DATA=\"$(datadir)/$(PACKAGE)\" \
 	    -DGUMMI_LOCALES=\"$(datadir)/locale\"

