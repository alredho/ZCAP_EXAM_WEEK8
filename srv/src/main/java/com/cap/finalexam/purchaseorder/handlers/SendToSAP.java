package com.cap.finalexam.purchaseorder.handlers;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import com.sap.cds.ql.Insert;
import com.sap.cds.ql.Update;
import com.sap.cds.ql.cqn.CqnInsert;
import com.sap.cds.ql.cqn.CqnSelect;
import com.sap.cds.ql.cqn.CqnUpdate;
import com.sap.cds.services.handler.EventHandler;
import com.sap.cds.services.handler.annotations.Before;
import com.sap.cds.services.handler.annotations.On;
import com.sap.cds.services.handler.annotations.ServiceName;
import com.sap.cds.services.persistence.PersistenceService;

import cds.gen.db.schema.Order;
import cds.gen.mainservice.OrderSendToSAPGUIContext;
import cds.gen.mainservice.Order_;

@Component
@ServiceName("MainService")
public class SendToSAP implements EventHandler {

    @Autowired
    PersistenceService db;

    public Order getOrder(CqnSelect select) {
        return db.run(select).single(Order.class);
    }

    public void updateOrder(Order order) {
        CqnUpdate update = Update.entity(Order_.CDS_NAME);
        db.run(update);
    }

    @On(event = OrderSendToSAPGUIContext.CDS_NAME, entity = Order_.CDS_NAME)
    public void sendToSAP(OrderSendToSAPGUIContext context) {
        Order currentOrder = getOrder(context.getCqn());
        currentOrder.setSent(true);
        updateOrder(currentOrder);
        context.setCompleted();
    }

}
