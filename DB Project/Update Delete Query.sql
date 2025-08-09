UPDATE Package
SET Package_type = 'Parcel Box'
WHERE Package_id = 2;

UPDATE Package
SET Package_type = 'Box'
WHERE Package_id = 4;

UPDATE Post_Office
SET Post_office_name = 'Addis Ababa PO'
WHERE Location = 'Addis Ababa'

DELETE FROM Delivery
WHERE Delivery_status = 'Completed';
