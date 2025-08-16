import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../data/models/menu_item_model.dart';
import '../../data/repository/menu_repository.dart';

part 'menu_event.dart';
part 'menu_state.dart';

class MenuBloc extends Bloc<MenuEvent, MenuState> {
  final MenuRepository _repo;

  MenuBloc(this._repo) : super(MenuLoading()) {
    on<FetchMenu>((e, emit) async {
      emit(MenuLoading());
      try {
        final data = await _repo.fetchMenu(e.restaurantId);
        emit(MenuLoaded(data));
      } catch (err) {
        emit(MenuError(err.toString()));
      }
    });
  }
}
