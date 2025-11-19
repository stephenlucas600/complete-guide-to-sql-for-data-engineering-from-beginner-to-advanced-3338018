SELECT p.product_id, p.name, c.name  FROM products p JOIN categories c ON p.category_id = c.category_id
WHERE c.name = 'Electronics';