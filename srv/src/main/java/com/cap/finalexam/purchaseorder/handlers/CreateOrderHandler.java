package com.cap.finalexam.purchaseorder.handlers;

import java.time.LocalDate;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import com.sap.cds.services.ServiceException;
import com.sap.cds.services.cds.CdsCreateEventContext;
import com.sap.cds.services.cds.CqnService;
import com.sap.cds.services.handler.EventHandler;
import com.sap.cds.services.handler.annotations.Before;
import com.sap.cds.services.handler.annotations.ServiceName;
import com.sap.cds.services.persistence.PersistenceService;

import cds.gen.mainservice.Order_;

@Component
@ServiceName("MainService")
public class CreateOrderHandler implements EventHandler {

    @Autowired
    PersistenceService db;

    @Before(event = CqnService.EVENT_CREATE, entity = Order_.CDS_NAME)
    public void beforeCreateOrder(CdsCreateEventContext context){
        context.getCqn().entries().forEach(entry -> {
        //    entry.get("DocumentType").toString(). 
        });
    }

}
