package com.cap.finalexam.purchaseorder.handler;

import java.time.LocalDate;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import com.sap.cds.ql.Select;
import com.sap.cds.ql.Update;
import com.sap.cds.ql.cqn.CqnSelect;
import com.sap.cds.ql.cqn.CqnUpdate;
import com.sap.cds.services.ServiceException;
import com.sap.cds.services.cds.CdsCreateEventContext;
import com.sap.cds.services.cds.CqnService;
import com.sap.cds.services.draft.DraftNewEventContext;
import com.sap.cds.services.handler.EventHandler;
import com.sap.cds.services.handler.annotations.Before;
import com.sap.cds.services.handler.annotations.On;
import com.sap.cds.services.handler.annotations.ServiceName;
import com.sap.cds.services.persistence.PersistenceService;

import cds.gen.mainservice.Material;
import cds.gen.mainservice.Order;
import cds.gen.mainservice.OrderSendToSAPGUIContext;
import cds.gen.mainservice.Order_;

@Component
@ServiceName("MainService")
public class OrderHandler implements EventHandler{

    @Autowired
    private PersistenceService db;

    @Before(event = OrderSendToSAPGUIContext.CDS_NAME, entity = Order_.CDS_NAME)
    public void beforeSendtoSAPGUI(OrderSendToSAPGUIContext context) {
        Order order = db.run(context.getCqn()).single(Order.class);

        if (!(order.getSent() == true)) {
            throw new ServiceException("Error : Order Already Sent!");
        }
    }

    @On(event = OrderSendToSAPGUIContext.CDS_NAME, entity = Order_.CDS_NAME)
    public void onSendtoSAPGUI(OrderSendToSAPGUIContext context) {
        Order order = db.run(context.getCqn()).single(Order.class);

        order.setSent(true);

        CqnUpdate updateSql = Update.entity(Order_.CDS_NAME).entry(order);
        db.run(updateSql);

        context.setCompleted();
    }

    @Before
    public void setDefaultOrderID(DraftNewEventContext context, Order order) {
        CqnSelect selectSql = Select.from(Order_.CDS_NAME).columns(c -> c.get("OrderID"))
                .orderBy(o -> o.get("OrderNumber").desc());
        Optional<Order> lastOrder = db.run(selectSql).first(Order.class);
/*         String draftID = Order.getOrderID(); */
        String id;
        if (lastOrder.isPresent()) {
            String id_last = lastOrder.get().getOrderNumber();
            Long id_int = Long.parseLong(id_last);
             id = String.valueOf(id_int + 1);
/*        } else if (!(draftID.isEmpty())) {
            Long id_int = Long.parseLong(draftID);
            id = String.valueOf(id_int + 1); */
        } else {
            id = "4500000001";
        }

        order.setOrderNumber(id);

    }

    @Before
    public void setDefaultCreatedDate(DraftNewEventContext context, Order Order) {
        Order.setCreatedDate(LocalDate.now());
    }

}