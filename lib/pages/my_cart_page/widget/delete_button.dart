import 'package:e_commerce_app/pages/my_cart_page/bloc/cart_list_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DeleteButton extends StatefulWidget {
  final int cartItemId;
   DeleteButton({super.key, required this.cartItemId});

  @override
  State<DeleteButton> createState() => _DeleteButtonState();
}

class _DeleteButtonState extends State<DeleteButton> {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CartListBloc, CartListState>(
                          listenWhen: (previous, current) =>
                              previous != current,
                          buildWhen: (previous, current) => previous != current,

                          listener: (context, state) {
                            if (state is CartItemRemoveLoading) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("Removing Item..."),
                                  backgroundColor: Colors.grey,
                                ),
                              );
                            }
                            if (state is CartItemRemoved) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(state.message),
                                  backgroundColor: Colors.green,
                                ),
                              );
                              context.read<CartListBloc>().add(FetchCartList());
                            }
                            if (state is CartItemRemoveError) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(state.errorMessage),
                                  backgroundColor: Colors.red,
                                ),
                              );
                            }
                          },
                          builder: (context, state) {
                            return IconButton(
                              onPressed: () {
                               
                                showDialog<void>(
                                  context: context,
                                  builder: (context) => AlertDialog(
                                    title: Text("Cart Item Remove"),
                                    content: Text(
                                      "Are you sure you want to Remove this Item?",
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () {
                                          Navigator.pop(context);
                                        },
                                        child: Text("Cancel"),
                                      ),
                                      TextButton(
                                        onPressed: () {
                                          context.read<CartListBloc>().add(
                                            RemoveCartItem(
                                              cartItemId:widget. cartItemId,
                                            ),
                                          );
                                          Navigator.pop(context);
                                        },
                                        child: Text("Remove"),
                                      ),
                                    ],
                                  ),
                                );
                              },
                              icon: const Icon(Icons.delete, color: Colors.red),
                            );
                          },
                        );
  }
}