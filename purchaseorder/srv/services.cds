using db.schema from '../db/schemas';

service MainService {
    @odata.draft.enabled
    entity Order as projection on schema.Order
    actions {
        action SendToSAPGUI()
    };
    entity OrderItem as projection on schema.OrderItem;
    entity Material as projection on schema.Material
    actions {
        action CreateMaterial()
    };
    entity Vendor as projection on schema.Vendor
    actions {
        action CreateVendor()
    };
}