import '../../core/demo_mode/demo_mode_gate.dart';
import '../../features/invoice/data/datasources/invoice_remote_datasource.dart';
import '../../features/invoice/domain/entities/invoice_entity.dart';
import '../builders/commerce_mocks.dart';
import '../demo_delay.dart';

class MockInvoiceRemoteDataSource implements InvoiceRemoteDataSource {
  final InvoiceRemoteDataSource _live;
  final DemoModeGate _gate;

  const MockInvoiceRemoteDataSource({
    required InvoiceRemoteDataSource live,
    required DemoModeGate gate,
  })  : _live = live,
        _gate = gate;

  @override
  Future<List<InvoiceEntity>> getRenterInvoices() async {
    if (!_gate.isDemoMode) return _live.getRenterInvoices();
    await demoDelay();
    return mockRenterInvoices();
  }

  @override
  Future<List<InvoiceEntity>> getOwnerInvoices() async {
    if (!_gate.isDemoMode) return _live.getOwnerInvoices();
    await demoDelay();
    return mockOwnerInvoices();
  }

  @override
  Future<InvoiceStatsEntity> getInvoiceStats() async {
    if (!_gate.isDemoMode) return _live.getInvoiceStats();
    await demoDelay();
    return mockInvoiceStats();
  }
}
