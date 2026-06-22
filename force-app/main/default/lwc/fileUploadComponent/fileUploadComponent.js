import { LightningElement, api } from "lwc";
export default class FileUploadComponent extends LightningElement {
  @api
  recordId;
  currentRecordId;
  connectedCallback(){
    this.currentRecordId = this.recordId;
    console.log("Record Id ---> " + this.recordId);
  }
  renderedCallback(){
    console.log("Record Id ---> " + this.recordId);
  }
  get acceptedFormats() {
    return [".pdf", ".png"];
  }

  handleUploadFinished(event) {
    // Get the list of uploaded files
    const uploadedFiles = event.detail.files;
    alert("No. of files uploaded : " + uploadedFiles.length);
  }
}