## Dependencies

```
sudo pacman -S gcc pkg-config make gtk2
```

### Client Dependencies
```
sudo pacman -S gtk2 wxgtk2
```

After installing wxgtk2 you might have to register the libraries if you get an error such as:
```
Error loading shared librarise: libwx_gtk2_xrc-3.0.so.0:
```
To register the libraries run:
```
sudo ldconfig /usr/local/lib
```

## Compile and Install

```
wget https://github.com/wxWidgets/wxWidgets/releases/download/v3.0.3/wxWidgets-3.0.3.tar.bz2
tar -xvf wxWidgets-3.0.3.tar.bz2
cd wxWidgets-3.0.3
```
### Linux
#### Shared
```
mkdir gtk2-build
cd gtk2-build

../configure --disable-unicode --with-gtk=2

make -j4 # use 4 cores
sudo make install
```

### Windows
#### Additional Dependencies
```
sudo pacman -S mingw-w64-gcc
```

#### Static
```
mkdir -p msw-static-build
cd msw-static-build
../configure --prefix=$(pwd) --host=i686-w64-mingw32 --disable-unicode --with-msw --without-subdirs --disable-shared
make -j4
```
#### Fix
```
wxWidgets-3.0.3/include/wx/filefn.h:220:74: error: extra ‘;’
```