import { LightningElement } from 'lwc';

export default class ChildComponent extends LightningElement {

    handleClick() {
        alert('Test');
        const dataToPass = 'Hello from child component';
        const event = new CustomEvent('customevent', {
            detail: { data: dataToPass }
        });
        this.dispatchEvent(event);
    }


}