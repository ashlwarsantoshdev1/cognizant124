import { LightningElement } from 'lwc';
export default class AdditionOfTwoNumber extends LightningElement {

    firstNumber=0;
    secondNumber=0;
    result=0;

    handleFirstNumber(event){
        
        this.firstNumber=parseFloat(event.target.value);
        
    }
    handleSecondNumber(event){
        this.secondNumber=parseFloat(event.target.value);
    }
    AddNumbers(){
        this.result=this.firstNumber+this.secondNumber;        
    }


}