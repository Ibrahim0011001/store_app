import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store_app/features/home/presentaion/cubit/product_cubit.dart';
import 'package:store_app/features/home/presentaion/cubit/product_state.dart';
import 'package:store_app/features/home/presentaion/view/widgets/product_item.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProductCubit,ProductState>(
      listener: (context, state) {
        
      },
      builder: (context, state) {
       // final cubit=BlocProvider.of<ProductCubit>(context);
        return Scaffold(
          appBar: AppBar(title: Text('Store'),), 
          body:SafeArea(
          child:state is ProductLoading? Center(child: CircularProgressIndicator()):
          state is ProductError? Center(child: Text(state.message)):
           state is ProductSuccess? state.products.isEmpty?
           Center(child: Text('no prodcuts')):
          Padding(
         padding:EdgeInsets.all(8.0),
         child:Column(
          children:[
            SizedBox(height: 25,),
            Expanded(child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing:15,
              mainAxisExtent: 350, 
              ),
              itemCount: state.products.length
            , itemBuilder:(context, index) {
              return ProductItem(imageurl: 
       state.products[index].imageurl??       'https://cdn.dummyjson.com/product-images/beauty/essence-mascara-lash-princess/1.webp',
               name: state.products[index].title??  'Essence Mascara Lash Princess', 
              content: state.products[index].description??  'The Essence Mascara Lash Princess is a popular mascara known for its volumizing and lengthening effects. Achieve dramatic lashes with this long-lasting and cruelty-free formula',
               price: state.products[index].price??  2);
            },
            ))
          ]
         )
          ):SizedBox()
        )
        );
      }
    ); 
  
  }
}