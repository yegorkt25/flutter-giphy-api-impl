import 'package:flutter/material.dart';
import 'package:test/features/search/presentation/bloc/search_bloc.dart';
import 'package:test/features/search/presentation/bloc/search_event.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchInput extends StatelessWidget {
  const SearchInput({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(
        16, // left
        50, // top
        16, // right
        8, // bottom
      ),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(16),
      ),

      child: TextField(
        onChanged: (query) {
          context.read<SearchBloc>().add(SearchQueryChanged(query));
        },
        decoration: InputDecoration(
          hintText: 'Search',

          prefixIcon: Icon(Icons.search),

          border: InputBorder.none,

          contentPadding: EdgeInsets.symmetric(vertical: 14),
        ),
      ),
    );
  }
}
