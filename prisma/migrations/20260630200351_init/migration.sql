-- CreateTable
CREATE TABLE "Videojuego" (
    "id" TEXT NOT NULL PRIMARY KEY,
    "nombre" TEXT NOT NULL,
    "fecha" DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "estado" TEXT NOT NULL,
    "categoria_id" TEXT,
    CONSTRAINT "Videojuego_categoria_id_fkey" FOREIGN KEY ("categoria_id") REFERENCES "Categoria" ("id") ON DELETE SET NULL ON UPDATE CASCADE
);

-- CreateTable
CREATE TABLE "Plataforma" (
    "id" TEXT NOT NULL PRIMARY KEY,
    "nombre" TEXT NOT NULL
);

-- CreateTable
CREATE TABLE "Categoria" (
    "id" TEXT NOT NULL PRIMARY KEY,
    "nombre" TEXT NOT NULL
);

-- CreateTable
CREATE TABLE "Usuario" (
    "id" TEXT NOT NULL PRIMARY KEY,
    "username" TEXT NOT NULL,
    "password" TEXT NOT NULL,
    "estado" TEXT NOT NULL
);

-- CreateTable
CREATE TABLE "Perfil" (
    "id" TEXT NOT NULL PRIMARY KEY,
    "nombre" TEXT NOT NULL,
    "apellido" TEXT NOT NULL,
    "usuario_id" TEXT NOT NULL,
    CONSTRAINT "Perfil_usuario_id_fkey" FOREIGN KEY ("usuario_id") REFERENCES "Usuario" ("id") ON DELETE RESTRICT ON UPDATE CASCADE
);

-- CreateTable
CREATE TABLE "_Videojuego_Plataforma" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,
    CONSTRAINT "_Videojuego_Plataforma_A_fkey" FOREIGN KEY ("A") REFERENCES "Plataforma" ("id") ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT "_Videojuego_Plataforma_B_fkey" FOREIGN KEY ("B") REFERENCES "Videojuego" ("id") ON DELETE CASCADE ON UPDATE CASCADE
);

-- CreateIndex
CREATE UNIQUE INDEX "Perfil_usuario_id_key" ON "Perfil"("usuario_id");

-- CreateIndex
CREATE UNIQUE INDEX "_Videojuego_Plataforma_AB_unique" ON "_Videojuego_Plataforma"("A", "B");

-- CreateIndex
CREATE INDEX "_Videojuego_Plataforma_B_index" ON "_Videojuego_Plataforma"("B");
