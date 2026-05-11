-- Triển khai mã nguồn:
drop procedure if exists DispenseMedicine;

delimiter //

create procedure DispenseMedicine(
    in p_patient_id int,
    in p_medicine_id int,
    in p_quantity int,
    out p_message varchar(255)
)
begin
    declare v_stock int;
    declare v_price decimal(18,2);

    declare exit handler for sqlexception
    begin
        rollback;
        set p_message = 'Lỗi: Hệ thống gặp sự cố trong quá trình giao dịch!';
    end;

    select stock, price into v_stock, v_price
    from medicines
    where medicine_id = p_medicine_id;

    start transaction;

        if p_quantity > v_stock then
            set p_message = 'Lỗi: Số lượng tồn kho không đủ';
            rollback;
            
        else
            update medicines
            set stock = stock - p_quantity
            where medicine_id = p_medicine_id;

            update patient_invoices
            set total_due = total_due + (v_price * p_quantity)
            where patient_id = p_patient_id;

            set p_message = 'Đã cấp phát thành công';
            commit;
        end if;

end //

delimiter ;

-- Kiểm thử:
call DispenseMedicine(1, 1, 10, @status_msg1);
select @status_msg1 as result_message;

call DispenseMedicine(2, 2, 10, @status_msg2);
select @status_msg2 as result_message;