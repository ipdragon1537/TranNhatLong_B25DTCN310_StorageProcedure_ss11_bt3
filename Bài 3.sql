-- Đầu vào :
-- p_patient_id
-- p_total_cost
-- Đầu ra :
-- p_final_amount
-- p_message
-- Các bước thực hiện :
-- Bước 1 : Kiểm tra tính hợp lệ của p_total_cost : Nếu < 0 --> cho mặc định là 0 và kết thúc 
-- Bước 2 : Nếu chi phí hợp lệ --> sử dụng cấu trúc case when dựa trên p_patient_type để áp dụng tỷ lệ giảm giá 
-- Bước 3 : Tính toán số tiền và gửi thông báo 
-- Câu lệnh :
DELIMITER $$ 

CREATE PROCEDURE CalculatePatientFee(
    IN p_patient_type VARCHAR(20),
    IN p_total_cost DECIMAL(15, 2),
    OUT p_final_amount DECIMAL(15, 2),
    OUT p_message VARCHAR(255)
)
BEGIN
    IF p_total_cost < 0 THEN
        SET p_final_amount = 0;
        SET p_message = 'Lỗi: Chi phí không hợp lệ';
    ELSE
        CASE p_patient_type
            WHEN 'BHYT' THEN 
                SET p_final_amount = p_total_cost * 0.20; 
            WHEN 'VIP' THEN 
                SET p_final_amount = p_total_cost * 0.90; 
            WHEN 'THUONG' THEN 
                SET p_final_amount = p_total_cost;      
            ELSE 
                SET p_final_amount = p_total_cost;  
        END CASE;
        
        SET p_message = 'Đã tính toán xong';
    END IF;
END $$ 
