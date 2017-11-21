## Dependencies

```
sudo pacman -S gcc pkg-config make gtk3
```

### Client Dependencies
```
sudo pacman -S gtk3 wxgtk3
```

## Compile and Install

```
wget https://github.com/wxWidgets/wxWidgets/releases/download/v3.0.3/wxWidgets-3.0.3.tar.bz2

cd wxWidgets-3.0.3
```
### Linux
#### Shared
```
mkdir gtk-build
cd gtk-build

../configure --enable-unicode --with-gtk=3

make -j4 # use 4 cores
sudo make install
```

#### Static
```
mkdir gtk-build-static
cd gtk-build-static

../configure --enable-unicode --with-gtk=3 --disable-shared --prefix=$(pwd)

make -j4
```

### Windows
#### Additional Dependencies
```
sudo pacman -s mingw-w64-gcc
```

#### Static
```
mkdir -p msw-static
cd msw-static
../configure --prefix=$(pwd) --host=i686-w64-mingw32 --enable-unicode --with-msw --without-subdirs --disable-shared
make -j4
```

- What does `--without-subdirs` do?
