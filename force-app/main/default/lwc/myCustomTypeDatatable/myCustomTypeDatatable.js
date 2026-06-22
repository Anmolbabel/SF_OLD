//myCustomTypeDatatable.js
import LightningDatatable from "lightning/datatable";
import customNameTemplate from "./customName.html";
import customNumberTemplate from "./customNumber.html";
import customPicklistTemplate from "./customPicklist.html";
import customPicklistEditTemplate from "./customPicklistEdit.html";
export default class MyCustomTypeDatatable extends LightningDatatable {
  static customTypes = {
    customName: {
      template: customNameTemplate,
      standardCellLayout: true,
      typeAttributes: ["accountName"],
    },
    customNumber: {
      template: customNumberTemplate,
      standardCellLayout: false,
      typeAttributes: ["status"],
    },
    customPicklist: {
      template: customPicklistTemplate,
      editTemplate:customPicklistEditTemplate,
      standardCellLayout: true,
      typeAttributes: ["options","value","context"],
    },
    // Other custom types here
  };
}