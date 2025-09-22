({
	addNumbers : function(component, event, helper) {
        //alert('test' + component.get("v.firstNumber"));
        //alert('test' + component.get("v.secondNumber"));
		var Num1=parseFloat(component.get("v.firstNumber")) ;
        var Num2=parseFloat(component.get("v.secondNumber")) ;        
        component.set("v.result",parseFloat(Num1+Num2));
	}
})