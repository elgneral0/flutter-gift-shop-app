import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/responsive/responsive_layout.dart';
import '../../core/routes/app_routes.dart';
import '../../core/routes/route_names.dart';
import '../../cubits/services/checkout_cubit.dart';
import '../../widgets/common_widgets/cart_item.dart';
import '../../widgets/default_widgets/default_button.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<CheckoutCubit>(
      create: (_) => CheckoutCubit(),
      child: BlocBuilder<CheckoutCubit, CheckoutState>(
        builder: (BuildContext context, CheckoutState state) {
          final CheckoutCubit cubit = context.read<CheckoutCubit>();

          return Scaffold(
            appBar: AppBar(
              title: const Text('Checkout'),
            ),
            body: ResponsiveLayout(
              mobile: _CheckoutMobileBody(state: state, cubit: cubit),
              tablet: _CheckoutTabletBody(state: state, cubit: cubit),
            ),
          );
        },
      ),
    );
  }
}

class _CheckoutMobileBody extends StatelessWidget {
  const _CheckoutMobileBody({
    required this.state,
    required this.cubit,
  });

  final CheckoutState state;
  final CheckoutCubit cubit;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: <Widget>[
        _CheckoutDetails(state: state, cubit: cubit),
        const SizedBox(height: 24),
        const _CheckoutSummaryCard(),
      ],
    );
  }
}

class _CheckoutTabletBody extends StatelessWidget {
  const _CheckoutTabletBody({
    required this.state,
    required this.cubit,
  });

  final CheckoutState state;
  final CheckoutCubit cubit;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Expanded(
            flex: 7,
            child: _CheckoutDetails(state: state, cubit: cubit),
          ),
          const SizedBox(width: 24),
          const Expanded(
            flex: 4,
            child: _CheckoutSummaryCard(),
          ),
        ],
      ),
    );
  }
}

class _CheckoutDetails extends StatelessWidget {
  const _CheckoutDetails({
    required this.state,
    required this.cubit,
  });

  final CheckoutState state;
  final CheckoutCubit cubit;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          'Delivery Address',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 12),
        Card(
          child: ListTile(
            title: const Text('Home Address'),
            subtitle: const Text(
              'Address placeholder ready for local storage and API sync.',
            ),
            trailing: TextButton(
              onPressed: () {
                AppRoutes.pushNamed(context, RouteNames.addressBook);
              },
              child: const Text('Change'),
            ),
          ),
        ),
        const SizedBox(height: 24),
        Text(
          'Payment Method',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 12),
        SegmentedButton<String>(
          segments: const <ButtonSegment<String>>[
            ButtonSegment<String>(
              value: 'cash_on_delivery',
              label: Text('Cash on Delivery'),
            ),
            ButtonSegment<String>(
              value: 'card',
              label: Text('Card Payment'),
            ),
          ],
          selected: <String>{state.paymentMethod},
          onSelectionChanged: (Set<String> selection) {
            cubit.selectPaymentMethod(selection.first);
          },
        ),
        const SizedBox(height: 24),
        Text(
          'Order Items',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 12),
        const CartItem(
          title: 'Luxury Gift Box',
          price: 'EGP 250',
          quantity: 1,
        ),
        const SizedBox(height: 12),
        const CartItem(
          title: 'Custom Photo Frame',
          price: 'EGP 180',
          quantity: 1,
        ),
      ],
    );
  }
}

class _CheckoutSummaryCard extends StatelessWidget {
  const _CheckoutSummaryCard();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              'Order Summary',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            const _SummaryRow(label: 'Subtotal', value: 'EGP 430'),
            const SizedBox(height: 8),
            const _SummaryRow(label: 'Delivery', value: 'EGP 0'),
            const Divider(height: 24),
            const _SummaryRow(label: 'Total', value: 'EGP 430'),
            const SizedBox(height: 16),
            DefaultButton(
              text: 'Place Order',
              onPressed: () {
                AppRoutes.pushNamed(
                  context,
                  RouteNames.orderTracking,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Text(label),
        Text(value, style: Theme.of(context).textTheme.titleSmall),
      ],
    );
  }
}
