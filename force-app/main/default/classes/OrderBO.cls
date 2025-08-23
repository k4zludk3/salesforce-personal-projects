public with sharing class OrderBO {

	//Singleton	
	public static final OrderBO instance = new OrderBO();

	public static OrderBO getInstance(){
		return instance;
	}

	private OrderBO() {
		
	}


	public static void executarContextoTriggerAfterInsert(Map<Id, Order> mapNewOrders){

		criarItensDeOportunidadeParaItensDePedidos(mapNewOrders);

	}

	private static void criarItensDeOportunidadeParaItensDePedidos(Map<Id, Order> mapNewOrders){

		List<Order> orders = new List<Order>();
		orders.add(mapNewOrders.values());
		
		Set<Id> setIdOrders = mapNewOrders.keySet();

		//Selecionar as Contas relacionadas com o registro Order
		List<Account> accountsByOrders = [SELECT Id, Name
										  FROM Account 
										  WHERE Id IN (SELECT AccountId FROM Order WHERE Id IN : setIdOrders)];

        //Selecionar as oportunidades relacionadas com as contas do registro Order
		List<Opportunity> oportunidadesByAccounts = [SELECT Id, Name
												    FROM Opportunity
												    WHERE AccountId IN : accountsByOrders
												    AND Id IN (SELECT OpportunityId FROM OpportunityLineItem)]; 
												    //Trazer somente Oportunidades que tenham Items		

       	//Selecionar os items da oportunidades relacionados com as oportunidades das contas do registro Order
		List<OpportunityLineItem> itemsOportunidades = [SELECT Id, Description 
														FROM OpportunityLineItem
														WHERE OpportunityId IN : oportunidadesByAccounts];

		for(Order order : orders){
			
			if(!itemsOportunidades.isEmpty()){
				
				for(OpportunityLineItem oppItem : itemsOportunidades){

					OrderItem itemOrder = new OrderItem(OrderId = order.Id,
														Description = oppItem.Description);
					insert itemOrder;

				}

			}

		}
	}

}