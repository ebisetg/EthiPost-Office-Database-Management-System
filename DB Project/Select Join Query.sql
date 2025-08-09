SELECT p.Package_id, p.Weight, p.Package_type, p.Delivery_status, c.Cus_name, po.Post_office_name 
FROM Package p
JOIN Customer c ON p.Cus_id = c.Cus_id
JOIN Post_Office po ON p.Post_office_id = po.Post_office_id;

SELECT ds.Staff_id, ds.Staff_name, d.Delivery_date, d.Delivery_status
FROM Delivery_Staff ds
JOIN Delivery d ON ds.Staff_id = d.Staff_id;


