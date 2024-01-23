SELECT
  o_orderkey,
  o_custkey,
  o_totalprice,
  l_linenumber,
  l_quantity,
  l_partkey,
  l_suppkey,
  l_extendedprice,
  l_discount,
  l_tax,
  c_name,
  c_address,
  c_phone,
  s_name,
  s_address,
  s_phone,
  n_name,
  n_regionkey
FROM
  orders o
JOIN
  lineitem l ON o_orderkey = l_orderkey
JOIN
  customer c ON o_custkey = c_custkey
JOIN
  supplier s ON l_suppkey = s_suppkey
JOIN
  nation n ON c_nationkey = n_nationkey;
