class NewsState {}

class InitState extends NewsState{}


class GetNewsSuccessState extends NewsState{}
class GetNewsErrorState extends NewsState{}
class GetNewsLoadingState extends NewsState{}


class GetSourceSuccessState extends NewsState{}
class GetSourceErrorState extends NewsState{}
class GetSourceLoadingState extends NewsState{}

class OnChangeCategory extends NewsState{}
class ChangeState extends NewsState{}