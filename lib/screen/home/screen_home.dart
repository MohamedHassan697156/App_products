import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:products/model/products_model.dart';

import '../../custom_local_notifications.dart';
import 'cubit/home_cubit.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
        actions: [
          BlocBuilder<CartCubit, List<Products>>(
            builder: (context, cartItems) {
              return Stack(
                alignment: Alignment.topRight,
                children: [
                  IconButton(
                    icon: const Icon(Icons.shopping_cart),
                    onPressed: () {
                      // TODO: Show cart screen or dialog
                    },
                  ),
                  if (cartItems.isNotEmpty)
                    CircleAvatar(
                      radius: 10,
                      backgroundColor: Colors.red,
                      child: Text(
                        cartItems.length.toString(),
                        style: const TextStyle(fontSize: 12, color: Colors.white),
                      ),
                    ),
                ],
              );
            },
          )
        ],
      ),
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          if (state is ProductLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ProductLoaded) {
            return ListView.builder(
              itemCount: state.products.length,
              itemBuilder: (context, index) {
                final Products product = state.products[index];
                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    leading: product.thumbnail != null
                        ? Image.network(
                      product.thumbnail!,
                      width: 60,
                      height: 60,
                      fit: BoxFit.cover,
                    )
                        : const Icon(Icons.image_not_supported),
                    title: Text(product.title ?? 'No title'),
                    subtitle: Text(product.description ?? 'No description'),
                    trailing: IconButton(
                      icon: const Icon(Icons.add_shopping_cart),
                      onPressed: () async {
                        // أضف المنتج للسلة (مثلاً)
                        BlocProvider.of<CartCubit>(context).addToCart(product);

                        // تحقق من صلاحية الإشعارات أولاً
                        bool allowed = await CustomAwesomeNotifications.isNotificationAllowed();
                        if (!allowed) {
                          await CustomAwesomeNotifications.requestPermissions();
                        }

                        // عرض إشعار محلي
                        await CustomAwesomeNotifications.showInstantNotification(
                          title: 'تمت إضافة منتج للسلة',
                          body: product.title ?? 'منتج',
                        );
                      },
                    ),
                  ),
                );
              },
            );
          } else if (state is ProductError) {
            return Center(child: Text(state.message));
          }
          return const SizedBox();
        },
      ),
    );
  }
}
