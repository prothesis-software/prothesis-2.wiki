# Compiling wxWidgets (Linux)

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