import { LightningElement } from 'lwc';
export default class Practice4 extends LightningElement {

    name='';
    isVisible=true;
    fruits=['Apple','Banana','Orange','Token'];
    handleChangeEvent(event){
        this.name=event.target.value;
    }

}