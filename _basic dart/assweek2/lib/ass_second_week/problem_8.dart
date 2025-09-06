abstract class IOrderRepository {
  void saveOrder(String productId);
}

abstract class IEmailService {
  void sendOrderConfirmation(String productId);
}

abstract class IOrderValidator {
  bool validateOrder(String productId);
}


class OrderRepository implements IOrderRepository {
  @override
  void saveOrder(String productId) {
    print("Order saved to DB");
  }
}

class EmailService implements IEmailService {
  @override
  void sendOrderConfirmation(String productId) {
    print("Email sent to customer");
  }
}

class OrderValidator implements IOrderValidator {
  @override
  bool validateOrder(String productId) {
 
    return productId.isNotEmpty; 
  }
}

class OrderService {
  final IOrderRepository _orderRepository;
  final IEmailService _emailService;
  final IOrderValidator _orderValidator;
  
  OrderService(
    this._orderRepository,
    this._emailService,
    this._orderValidator,
  );
  
  void createOrder(String productId) {
    // Validate order first
    if (!_orderValidator.validateOrder(productId)) {
      print("Invalid order");
      return;
    }
    
    print("Order created");
    _orderRepository.saveOrder(productId);
    _emailService.sendOrderConfirmation(productId);
  }
}


class OrderServiceFactory {
  static OrderService create() {
    return OrderService(
      OrderRepository(),
      EmailService(),
      OrderValidator(),
    );
  }
}

void main() {

  OrderRepository orderRepository = OrderRepository();
  EmailService emailService = EmailService();
  OrderValidator orderValidator = OrderValidator();
  
  final orderService = OrderService(
    orderRepository,
    emailService,
    orderValidator,
  );
  
  orderService.createOrder("prod123");

  final orderService2 = OrderServiceFactory.create();
  orderService2.createOrder("prod456");
}