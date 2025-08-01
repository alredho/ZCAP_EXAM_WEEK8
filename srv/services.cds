using db.schema from '../db/schemas';

service MainService {

    @odata.draft.enabled
    entity Order as projection on schema.Order actions {
        action sendToSAPGUI();
    } ;

    //@odata.draft.enabled
    entity OrderItem as projection on schema.OrderItem;

    @odata.draft.enabled
    entity Material as projection on schema.Material actions {
        action createMaterial();
    };

    @odata.draft.enabled
    entity Vendor as projection on schema.Vendor;

}