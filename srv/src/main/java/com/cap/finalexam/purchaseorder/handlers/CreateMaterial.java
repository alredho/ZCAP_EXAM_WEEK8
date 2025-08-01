package com.cap.finalexam.purchaseorder.handlers;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import com.sap.cds.ql.Insert;
import com.sap.cds.ql.cqn.CqnInsert;
import com.sap.cds.ql.cqn.CqnSelect;
import com.sap.cds.services.handler.EventHandler;
import com.sap.cds.services.handler.annotations.On;
import com.sap.cds.services.handler.annotations.ServiceName;
import com.sap.cds.services.persistence.PersistenceService;

import cds.gen.db.schema.Material;
import cds.gen.db.schema.Order;
import cds.gen.mainservice.MaterialCreateMaterialContext;
import cds.gen.mainservice.Material_;

@Component
@ServiceName("MainService")
public class CreateMaterial implements EventHandler {

    @Autowired
    PersistenceService db;

    public Material getMaterial(CqnSelect select) {
        return db.run(select).single(Material.class);
    }

    public void insertMaterial(Material material) {
        CqnInsert insert = Insert.into(Material_.CDS_NAME).entry(material);
        db.run(insert);
    }

    @On(event = MaterialCreateMaterialContext.CDS_NAME, entity = Material_.CDS_NAME)
    public void createMaterial(MaterialCreateMaterialContext context) {
        Material currentMaterial = getMaterial(context.getCqn());

        //select existing material

        //check if mat with same number exists, if exist throw new ServiceException

        //else create new
        currentMaterial.setLanguage("EN");
        insertMaterial(currentMaterial);
        
        context.setCompleted();
    }
}
