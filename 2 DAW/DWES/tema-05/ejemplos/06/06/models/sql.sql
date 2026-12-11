SELECT 
                        productos.id, 
                        productos.nombre, 
                        productos.descripcion, 
                        categorias.nombre AS categoria, 
                        productos.stock, 
                        productos.precio 
                    FROM productos 
                    INNER JOIN categorias ON productos.categoria_id = categorias.id 
                    ORDER BY productos.id