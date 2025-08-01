package com.cap.finalexam.purchaseorder.handler;

import java.time.LocalDate;
import java.util.List;
import java.util.Map;

import org.apache.catalina.Manager;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import com.sap.cds.Result;
import com.sap.cds.ql.Select;
import com.sap.cds.ql.Update;
import com.sap.cds.ql.cqn.CqnSelect;
import com.sap.cds.ql.cqn.CqnUpdate;
import com.sap.cds.services.ServiceException;
import com.sap.cds.services.cds.CdsCreateEventContext;
import com.sap.cds.services.cds.CqnService;
import com.sap.cds.services.draft.DraftNewEventContext;
import com.sap.cds.services.handler.EventHandler;
import com.sap.cds.services.handler.annotations.After;
import com.sap.cds.services.handler.annotations.Before;
import com.sap.cds.services.handler.annotations.On;
import com.sap.cds.services.handler.annotations.ServiceName;
import com.sap.cds.services.persistence.PersistenceService;

import cds.gen.mainservice.Material;
import cds.gen.mainservice.Material_;

@Component
@ServiceName("MainService")
public class MaterialHandler implements EventHandler{
    @Autowired
    private PersistenceService db;

    public Material getMaterialById(String id){
        CqnSelect search = Select.from(Material_.CDS_NAME).where(t -> t.get("MaterialNumber").eq(id));
        Result searchResult = db.run(search);
        return searchResult.single(Material.class);
    }


    @On(event=CqnService.EVENT_CREATE, entity=Material_.CDS_NAME)
    public void afterCreateEvent(CdsCreateEventContext context){
        List<Map<String,Object>> entries = context.getCqn().entries();
        entries.forEach(entry -> {
            String entry_key = (String) entry.get("MaterialNumber");
            Material selectedMaterial = getMaterialById(entry_key);
            
            CqnSelect search = Select.from(Material_.CDS_NAME).where( t -> t.get("MaterialNumber").eq(entry_key));
            Result searchResult = db.run(search);
            Material selectedEntry = searchResult.single(Material.class);
            if ((selectedMaterial.getMaterialNumber()).equals(selectedEntry.getMaterialNumber())) {
                throw new ServiceException("Material Already Exists in the Database!");
            }
        });
    }


}