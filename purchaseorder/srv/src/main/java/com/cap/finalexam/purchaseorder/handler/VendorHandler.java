package com.cap.finalexam.purchaseorder.handler;

import java.time.LocalDate;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import com.sap.cds.Result;
import com.sap.cds.ql.Select;
import com.sap.cds.ql.cqn.CqnSelect;
import com.sap.cds.services.ServiceException;
import com.sap.cds.services.cds.CdsCreateEventContext;
import com.sap.cds.services.cds.CqnService;
import com.sap.cds.services.handler.EventHandler;
import com.sap.cds.services.handler.annotations.On;
import com.sap.cds.services.handler.annotations.ServiceName;
import com.sap.cds.services.persistence.PersistenceService;

import cds.gen.mainservice.Vendor;
import cds.gen.mainservice.Vendor_;

@Component
@ServiceName("MainService")
public class VendorHandler implements EventHandler{

    @Autowired
    PersistenceService db;

    public Vendor getVendorById(String id){
        CqnSelect search = Select.from(Vendor_.CDS_NAME).where(t -> t.get("Supplier").eq(id));
        Result searchResult = db.run(search);
        return searchResult.single(Vendor.class);
    }


    @On(event=CqnService.EVENT_CREATE, entity=Vendor_.CDS_NAME)
    public void afterCreateEvent(CdsCreateEventContext context){
        List<Map<String,Object>> entries = context.getCqn().entries();
        entries.forEach(entry -> {
            String entry_key = (String) entry.get("Supplier");
            Vendor selectedVendor = getVendorById(entry_key);
            
            CqnSelect search = Select.from(Vendor_.CDS_NAME).where( t -> t.get("Supplier").eq(entry_key));
            Result searchResult = db.run(search);
            Vendor selectedEntry = searchResult.single(Vendor.class);
            if ((selectedVendor.getSupplier()).equals(selectedEntry.getSupplier())) {
                throw new ServiceException("Vendor Already Exists in the Database!");
            }
        });
    }

    @On(event = CqnService.EVENT_CREATE, entity = Vendor_.CDS_NAME)
    public void checkCheckOutDate(CdsCreateEventContext context) {
        context.getCqn().entries().forEach(entry -> {
            LocalDate checkInDate = LocalDate.parse(entry.get("CheckInDate").toString());
            LocalDate checkOutDate = LocalDate.parse(entry.get("CheckOutDate").toString());
            if (!(checkOutDate.isAfter(checkInDate))) {
                throw new ServiceException("Check-Out Date must be after Check-In Date");
            }
        });
    }
}