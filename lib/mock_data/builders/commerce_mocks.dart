import '../../features/invoice/domain/entities/invoice_entity.dart';
import '../../features/lease/domain/entities/lease_entity.dart';
import '../../features/payment/domain/entities/balance_entity.dart';
import '../../features/payment/domain/entities/payment_entity.dart';
import '../json_helpers.dart';
import '../mock_ids.dart';

// ---------------------------------------------------------------------------
// Wallet
// ---------------------------------------------------------------------------

const Map<String, dynamic> mockBalanceJson = {
  'balance': 125000.0,
  'lockedFunds': 25000.0,
  'availableBalance': 100000.0,
  'currency': 'EGP',
};

BalanceEntity mockBalance() => BalanceEntity.fromJson(mockBalanceJson);

List<Map<String, dynamic>> _buildTransactionJsons() {
  return [
    {
      'payment_id': 'pay-demo-1',
      'property_id': 101,
      'payment_type': 'rent_monthly',
      'value': 18000.0,
      'payment_method': 'card',
      'status': 'PAID',
      'transfer_id': null,
      'created_at': MockJson.isoHoursAgo(2),
    },
    {
      'payment_id': 'pay-demo-2',
      'property_id': 104,
      'payment_type': 'deposit',
      'value': 6500.0,
      'payment_method': 'card',
      'status': 'PAID',
      'transfer_id': null,
      'created_at': MockJson.isoHoursAgo(20),
    },
    {
      'payment_id': 'pay-demo-3',
      'property_id': 107,
      'payment_type': 'subscription',
      'value': -1500.0,
      'payment_method': 'wallet',
      'status': 'PAID',
      'transfer_id': null,
      'created_at': MockJson.isoHoursAgo(44),
    },
    {
      'payment_id': 'pay-demo-4',
      'property_id': 110,
      'payment_type': 'rent_monthly',
      'value': 14000.0,
      'payment_method': 'card',
      'status': 'PENDING',
      'transfer_id': null,
      'created_at': MockJson.isoHoursAgo(60),
    },
    {
      'payment_id': 'pay-demo-5',
      'property_id': null,
      'payment_type': 'withdrawal',
      'value': -10000.0,
      'payment_method': 'bank_transfer',
      'status': 'SUCCESS',
      'transfer_id': 'trx-demo-1',
      'created_at': MockJson.isoHoursAgo(80),
    },
    {
      'payment_id': 'pay-demo-6',
      'property_id': 101,
      'payment_type': 'refund',
      'value': 2000.0,
      'payment_method': 'wallet',
      'status': 'PAID',
      'transfer_id': null,
      'created_at': MockJson.isoHoursAgo(110),
    },
    {
      'payment_id': 'pay-demo-7',
      'property_id': 103,
      'payment_type': 'rent_monthly',
      'value': 45000.0,
      'payment_method': 'card',
      'status': 'PAID',
      'transfer_id': null,
      'created_at': MockJson.isoHoursAgo(150),
    },
    {
      'payment_id': 'pay-demo-8',
      'property_id': 111,
      'payment_type': 'deposit',
      'value': -8000.0,
      'payment_method': 'wallet',
      'status': 'FAILED',
      'transfer_id': null,
      'created_at': MockJson.isoHoursAgo(190),
    },
  ];
}

List<TransactionEntity> mockTransactions() {
  if (MockIds.emptyLists) return const <TransactionEntity>[];
  return _buildTransactionJsons().map(TransactionEntity.fromJson).toList();
}

PaymentLinkEntity mockPaymentLink() => PaymentLinkEntity.fromJson({
      'url': 'https://aqar-tan.vercel.app/payment-callback'
          '?status=success&propertyId=${MockIds.firstPropertyId}'
          '&type=subscription',
    });

TransferStatusEntity mockTransferStatus(String transferId) =>
    TransferStatusEntity.fromJson({
      'data': {
        'transfer_id': transferId,
        'status': 'SUCCESS',
        'amount': 10000.0,
        'currency': 'EGP',
        'created_at': MockJson.isoHoursAgo(80),
      },
    });

// ---------------------------------------------------------------------------
// Invoices
// ---------------------------------------------------------------------------

List<Map<String, dynamic>> _buildInvoiceJsons({
  required bool asRenter,
}) {
  final renterInvoices = [
    {
      'invoice_id': 'inv-r-1',
      'lease_id': 'lease-demo-1',
      'renter_id': MockIds.demoUserId,
      'owner_id': MockIds.demoOwnerId,
      'amount': 18000.0,
      'due_date': MockJson.dateOnlyDaysFromNow(9),
      'status': 'UNPAID',
      'kashier_order_id': null,
      'paid_at': null,
      'created_at': MockJson.isoHoursAgo(48),
      'property_id': 101,
      'property_name': 'Luxury Apartment in Maadi',
      'location': 'Maadi, Cairo',
    },
    {
      'invoice_id': 'inv-r-2',
      'lease_id': 'lease-demo-1',
      'renter_id': MockIds.demoUserId,
      'owner_id': MockIds.demoOwnerId,
      'amount': 18000.0,
      'due_date': MockJson.dateOnlyDaysFromNow(-21),
      'status': 'PAID',
      'kashier_order_id': 'ord-demo-1',
      'paid_at': MockJson.isoDaysFromNow(-21),
      'created_at': MockJson.isoDaysFromNow(-52),
      'property_id': 101,
      'property_name': 'Luxury Apartment in Maadi',
      'location': 'Maadi, Cairo',
    },
    {
      'invoice_id': 'inv-r-3',
      'lease_id': 'lease-demo-1',
      'renter_id': MockIds.demoUserId,
      'owner_id': MockIds.demoOwnerId,
      'amount': 18000.0,
      'due_date': MockJson.dateOnlyDaysFromNow(-51),
      'status': 'PAID',
      'kashier_order_id': 'ord-demo-2',
      'paid_at': MockJson.isoDaysFromNow(-50),
      'created_at': MockJson.isoDaysFromNow(-82),
      'property_id': 101,
      'property_name': 'Luxury Apartment in Maadi',
      'location': 'Maadi, Cairo',
    },
    {
      'invoice_id': 'inv-r-4',
      'lease_id': 'lease-demo-2',
      'renter_id': MockIds.demoUserId,
      'owner_id': MockIds.demoOwnerId,
      'amount': 6500.0,
      'due_date': MockJson.dateOnlyDaysFromNow(-4),
      'status': 'OVERDUE',
      'kashier_order_id': null,
      'paid_at': null,
      'created_at': MockJson.isoDaysFromNow(-34),
      'property_id': 104,
      'property_name': 'Sea View Chalet - North Coast',
      'location': 'North Coast, Alexandria',
    },
    {
      'invoice_id': 'inv-r-5',
      'lease_id': 'lease-demo-3',
      'renter_id': MockIds.demoUserId,
      'owner_id': MockIds.demoOwnerId,
      'amount': 12000.0,
      'due_date': MockJson.dateOnlyDaysFromNow(14),
      'status': 'UNPAID',
      'kashier_order_id': null,
      'paid_at': null,
      'created_at': MockJson.isoHoursAgo(12),
      'property_id': 108,
      'property_name': 'Studio in Zamalek',
      'location': 'Zamalek, Cairo',
    },
  ];

  final ownerInvoices = [
    {
      'invoice_id': 'inv-o-1',
      'lease_id': 'lease-demo-4',
      'renter_id': MockIds.demoRenterId,
      'owner_id': MockIds.demoUserId,
      'amount': 14000.0,
      'due_date': MockJson.dateOnlyDaysFromNow(5),
      'status': 'UNPAID',
      'kashier_order_id': null,
      'paid_at': null,
      'created_at': MockJson.isoHoursAgo(36),
      'property_id': 110,
      'property_name': 'Roof Apartment in Heliopolis',
      'location': 'Heliopolis, Cairo',
    },
    {
      'invoice_id': 'inv-o-2',
      'lease_id': 'lease-demo-4',
      'renter_id': MockIds.demoRenterId,
      'owner_id': MockIds.demoUserId,
      'amount': 14000.0,
      'due_date': MockJson.dateOnlyDaysFromNow(-25),
      'status': 'PAID',
      'kashier_order_id': 'ord-demo-3',
      'paid_at': MockJson.isoDaysFromNow(-25),
      'created_at': MockJson.isoDaysFromNow(-55),
      'property_id': 110,
      'property_name': 'Roof Apartment in Heliopolis',
      'location': 'Heliopolis, Cairo',
    },
    {
      'invoice_id': 'inv-o-3',
      'lease_id': 'lease-demo-5',
      'renter_id': MockIds.demoRenterId,
      'owner_id': MockIds.demoUserId,
      'amount': 18000.0,
      'due_date': MockJson.dateOnlyDaysFromNow(-9),
      'status': 'OVERDUE',
      'kashier_order_id': null,
      'paid_at': null,
      'created_at': MockJson.isoDaysFromNow(-39),
      'property_id': 101,
      'property_name': 'Luxury Apartment in Maadi',
      'location': 'Maadi, Cairo',
    },
  ];

  return asRenter ? renterInvoices : ownerInvoices;
}

List<InvoiceEntity> mockRenterInvoices() {
  if (MockIds.emptyLists) return const <InvoiceEntity>[];
  return _buildInvoiceJsons(asRenter: true)
      .map(InvoiceEntity.fromJson)
      .toList();
}

List<InvoiceEntity> mockOwnerInvoices() {
  if (MockIds.emptyLists) return const <InvoiceEntity>[];
  return _buildInvoiceJsons(asRenter: false)
      .map(InvoiceEntity.fromJson)
      .toList();
}

InvoiceStatsEntity mockInvoiceStats() {
  final renter = mockRenterInvoices();
  final owner = mockOwnerInvoices();
  return InvoiceStatsEntity.fromJson({
    'data': {
      'asRenter': {
        'total_invoices': renter.length,
        'unpaid_count': renter.where((i) => i.isUnpaid).length,
        'overdue_count': renter.where((i) => i.isOverdue).length,
        'paid_count': renter.where((i) => i.isPaid).length,
        'total_due': renter
            .where((i) => !i.isPaid)
            .fold<double>(0, (sum, i) => sum + i.amount),
        'next_due_date': MockJson.dateOnlyDaysFromNow(5),
      },
      'asOwner': {
        'total_invoices': owner.length,
        'pending_count': owner.where((i) => !i.isPaid).length,
        'paid_count': owner.where((i) => i.isPaid).length,
        'expected_income': 60000.0,
        'delinquent_tenants': owner.where((i) => i.isOverdue).length,
      },
    },
  });
}

// ---------------------------------------------------------------------------
// Leases
// ---------------------------------------------------------------------------

List<Map<String, dynamic>> _buildLeaseJsons() {
  return [
    {
      'lease_id': 'lease-demo-1',
      'request_id': 'rr-001',
      'renter_id': MockIds.demoUserId,
      'owner_id': MockIds.demoOwnerId,
      'property_id': 101,
      'renting_type': 'MONTH',
      'status': 'ACTIVE',
      'check_in_date': MockJson.dateOnlyDaysFromNow(-60),
      'check_out_date': MockJson.dateOnlyDaysFromNow(300),
      'next_billing_date': MockJson.dateOnlyDaysFromNow(9),
      'renter_name': 'Ahmed Hassan',
      'property_name': 'Luxury Apartment in Maadi',
      'location': 'Maadi, Cairo',
      'images': [MockJson.imageAt(0)],
      'lease_document_url': null,
      'price_value': 18000.0,
    },
    {
      'lease_id': 'lease-demo-2',
      'request_id': 'rr-002',
      'renter_id': MockIds.demoUserId,
      'owner_id': MockIds.demoOwnerId,
      'property_id': 104,
      'renting_type': 'DAY',
      'status': 'ACTIVE',
      'check_in_date': MockJson.dateOnlyDaysFromNow(-4),
      'check_out_date': MockJson.dateOnlyDaysFromNow(10),
      'next_billing_date': MockJson.dateOnlyDaysFromNow(-4),
      'renter_name': 'Ahmed Hassan',
      'property_name': 'Sea View Chalet - North Coast',
      'location': 'North Coast, Alexandria',
      'images': [MockJson.imageAt(6)],
      'lease_document_url': null,
      'price_value': 6500.0,
    },
    {
      'lease_id': 'lease-demo-3',
      'request_id': 'rr-003',
      'renter_id': MockIds.demoUserId,
      'owner_id': MockIds.demoOwnerId,
      'property_id': 108,
      'renting_type': 'MONTH',
      'status': 'UPCOMING',
      'check_in_date': MockJson.dateOnlyDaysFromNow(14),
      'check_out_date': MockJson.dateOnlyDaysFromNow(194),
      'next_billing_date': MockJson.dateOnlyDaysFromNow(14),
      'renter_name': 'Ahmed Hassan',
      'property_name': 'Studio in Zamalek',
      'location': 'Zamalek, Cairo',
      'images': [MockJson.imageAt(1)],
      'lease_document_url': null,
      'price_value': 12000.0,
    },
    {
      'lease_id': 'lease-demo-4',
      'request_id': 'rr-004',
      'renter_id': MockIds.demoRenterId,
      'owner_id': MockIds.demoUserId,
      'property_id': 110,
      'renting_type': 'MONTH',
      'status': 'ACTIVE',
      'check_in_date': MockJson.dateOnlyDaysFromNow(-35),
      'check_out_date': MockJson.dateOnlyDaysFromNow(330),
      'next_billing_date': MockJson.dateOnlyDaysFromNow(5),
      'renter_name': 'Sara Mahmoud',
      'property_name': 'Roof Apartment in Heliopolis',
      'location': 'Heliopolis, Cairo',
      'images': [MockJson.imageAt(5)],
      'lease_document_url': null,
      'price_value': 14000.0,
    },
    {
      'lease_id': 'lease-demo-5',
      'request_id': 'rr-005',
      'renter_id': MockIds.demoRenterId,
      'owner_id': MockIds.demoUserId,
      'property_id': 101,
      'renting_type': 'MONTH',
      'status': 'EXPIRED',
      'check_in_date': MockJson.dateOnlyDaysFromNow(-400),
      'check_out_date': MockJson.dateOnlyDaysFromNow(-35),
      'next_billing_date': null,
      'renter_name': 'Omar Khaled',
      'property_name': 'Luxury Apartment in Maadi',
      'location': 'Maadi, Cairo',
      'images': [MockJson.imageAt(0)],
      'lease_document_url': null,
      'price_value': 18000.0,
    },
  ];
}

List<LeaseEntity> mockRenterLeases() {
  if (MockIds.emptyLists) return const <LeaseEntity>[];
  return _buildLeaseJsons()
      .where((json) => json['renter_id'] == MockIds.demoUserId)
      .map(LeaseEntity.fromJson)
      .toList();
}

List<LeaseEntity> mockOwnerLeases() {
  if (MockIds.emptyLists) return const <LeaseEntity>[];
  return _buildLeaseJsons()
      .where((json) => json['owner_id'] == MockIds.demoUserId)
      .map(LeaseEntity.fromJson)
      .toList();
}

LeaseEntity? mockLeaseById(String leaseId) {
  for (final json in _buildLeaseJsons()) {
    if (json['lease_id'] == leaseId) return LeaseEntity.fromJson(json);
  }
  final all = _buildLeaseJsons();
  return all.isEmpty ? null : LeaseEntity.fromJson(all.first);
}
