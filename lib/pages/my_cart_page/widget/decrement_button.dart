import 'package:e_commerce_app/pages/my_cart_page/bloc/cart_list_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DecrementButton extends StatefulWidget {
  // final int initialValue;
  final String userId;
  final int productId;
  final String cartQuantity;
  
  
   DecrementButton({
    super.key, 
    // required this.initialValue,
    
    required this.userId,
    required this.productId,
    required this.cartQuantity,
    
  });

  @override
  State<DecrementButton> createState() => _DecrementButtonState();
}

class _DecrementButtonState extends State<DecrementButton> {
  

  @override
  Widget build(BuildContext context) {
    return  Row(
      children: [
        Container(
          height: 35,
          width: 100,
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            border: Border.all(color: Colors.grey),
            borderRadius: BorderRadius.circular(30),
          ),
          child: Row(
            mainAxisAlignment:
                MainAxisAlignment.spaceEvenly,
            children: [
              BlocConsumer<CartListBloc, CartListState>(
                listenWhen: (previous, current) {
                  return previous != current;
                },
                buildWhen: (previous, current) {
                  return previous != current;
       
                },
    
                listener: (context, state) {
                  if (state is DecrementQuantityLoading) {
                    ScaffoldMessenger.of(context)
                        .showSnackBar(
                          SnackBar(
                            content:
                                Text("Decrementing..."),
                            backgroundColor:
                                Colors.grey,
                          ),
                        );
                  }
                  if (state is DecrementQuantitySuccess) {
                    ScaffoldMessenger.of(context)
                        .showSnackBar(
                      SnackBar(
                        content: Text(state.message),
                        backgroundColor: Colors.green,
    
       
                      ));
                      
    
                  }
                  if (state is DecrementQuantityError) {
                    ScaffoldMessenger.of(context)
                        .showSnackBar(
                      SnackBar(
                        content: Text(
                            state.errorMessage),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                },
                builder: (context, state) {
                  
                  return InkWell(
                    onTap: () {
                      print("product id: ${widget.productId}");
                      print("user id: ${widget.userId}");
                      
                      
                      
                      context.read<CartListBloc>().add(
                            DecrementQuantityCartItem(
                              productId: widget.productId,
                              quantity: 1,
                              userId: int.parse(widget.userId),
                            ),
                          );
                          
                          
                     
                    },
                    child: Icon(
                      Icons.remove,
                      color: Colors.black,
                    ),
                  );
                },
              ),
              Text(
                widget.cartQuantity.toString(),
                // initialValue.toString(),
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              InkWell(
                onTap: () {
                 
                },
                child: Icon(
                  Icons.add,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
      ],
    )
    ;
  }
}