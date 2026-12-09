import '../../core/demo_mode/demo_mode_gate.dart';
import '../../features/payment/data/datasources/payment_remote_datasource.dart';
import '../../features/payment/domain/entities/balance_entity.dart';
import '../../features/payment/domain/entities/payment_entity.dart';
import '../builders/commerce_mocks.dart';
import '../demo_delay.dart';

class MockPaymentRemoteDataSource implements PaymentRemoteDataSource {
  final PaymentRemoteDataSource _live;
  final DemoModeGate _gate;

  const MockPaymentRemoteDataSource({
    required PaymentRemoteDataSource live,
    required DemoModeGate gate,
  })  : _live = live,
        _gate = gate;

  @override
  Future<BalanceEntity> getBalance() async {
    if (!_gate.isDemoMode) return _live.getBalance();
    await demoDelay();
    return mockBalance();
  }

  @override
  Future<List<TransactionEntity>> getTransactions() async {
    if (!_gate.isDemoMode) return _live.getTransactions();
    await demoDelay();
    return mockTransactions();
  }

  @override
  Future<PaymentLinkEntity> getPaymentLink({
    String? requestId,
    String? invoiceId,
    String? subscriptionId,
    String? redirect,
  }) async {
    if (!_gate.isDemoMode) {
      return _live.getPaymentLink(
        requestId: requestId,
        invoiceId: invoiceId,
        subscriptionId: subscriptionId,
        redirect: redirect,
      );
    }
    await demoDelay();
    return mockPaymentLink();
  }

  @override
  Future<({String msg, String? transferId})> requestWithdrawal({
    required double amount,
    required String method,
    required String receiverData,
  }) async {
    if (!_gate.isDemoMode) {
      return _live.requestWithdrawal(
        amount: amount,
        method: method,
        receiverData: receiverData,
      );
    }
    await demoDelay();
    return (
      msg: 'Demo withdrawal request submitted successfully.',
      transferId: 'trx-demo-${DateTime.now().millisecondsSinceEpoch}',
    );
  }

  @override
  Future<String> requestRefund({
    required String requestId,
    String? reason,
  }) async {
    if (!_gate.isDemoMode) {
      return _live.requestRefund(requestId: requestId, reason: reason);
    }
    await demoDelay();
    return 'refund-demo-${DateTime.now().millisecondsSinceEpoch}';
  }

  @override
  Future<String> cancelRefundRequest(String requestId) async {
    if (!_gate.isDemoMode) return _live.cancelRefundRequest(requestId);
    await demoDelay();
    return 'Refund request cancelled (demo).';
  }

  @override
  Future<TransferStatusEntity> getTransferStatus(String transferId) async {
    if (!_gate.isDemoMode) return _live.getTransferStatus(transferId);
    await demoDelay();
    return mockTransferStatus(transferId);
  }
}
