# Linux
## Install Dependencies

```
sudo pacman -S gcc pkg-config make gtk3
```

## Compile and Install

```
wget https://github.com/wxWidgets/wxWidgets/releases/download/v3.0.3/wxWidgets-3.0.3.tar.bz2

cd wxWidgets-3.0.3
mkdir gtk-build
cd gtk-build

../configure --enable-unicode --with-gtk=3

make -j4 # use 4 cores
sudo make install
```

## Statically Compile
No need for `make install`

```
mkdir gtk-build-static
cd gtk-build-static
../configure --enable-unicode --with-gtk=3 --disable-shared --prefix=$(pwd)
make -j4
```

## Client Dependencies
```
sudo pacman -s gtk3 wxgtk3
```