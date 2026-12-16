SELECT SUM(n.norm*m.price+k.hours*o.rate_hour) wrong_unit_cost
FROM material_norms n
JOIN materials m ON m.id=n.material_id
JOIN operation_norms k ON k.product_id=n.product_id
JOIN operations o ON o.id=k.operation_id
WHERE n.product_id=1;