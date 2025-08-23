public class ExecutaCalculadora {

    private Calculadora calc;
    
    public void calcular(decimal n1, decimal n2, String op){
        if (op == '*'){
            calc = new Multiplicacao();
            calc.calcular(n1, n2, op);
        }
    }
}