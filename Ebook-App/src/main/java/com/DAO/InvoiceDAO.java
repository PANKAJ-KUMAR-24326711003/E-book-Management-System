package com.DAO;

import java.util.List;
import com.entity.Invoice;

public interface InvoiceDAO {

    public boolean saveInvoice(Invoice i);

    public List<Invoice> getInvoicesByEmail(String email);

}