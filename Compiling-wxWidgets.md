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
Error loading shared librarise: libwx_gtk3u_xrc-3.0.so.0
```
To register the libraries run:
```
ldconfig /usr/local/lib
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
mkdir gtk-build
cd gtk-build

../configure --disable-unicode --with-gtk=2

make -j4 # use 4 cores
sudo make install

ldconfig /usr/local/lib
```

### Windows
#### Additional Dependencies
```
sudo pacman -S mingw-w64-gcc
```

#### Static
```
mkdir -p msw-static
cd msw-static
../configure --prefix=$(pwd) --host=i686-w64-mingw32 --disable-unicode --with-msw --without-subdirs --disable-shared
make -j4
```

- What does `--without-subdirs` do?
