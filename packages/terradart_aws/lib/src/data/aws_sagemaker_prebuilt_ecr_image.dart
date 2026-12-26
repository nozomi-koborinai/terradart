// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_sagemaker_prebuilt_ecr_image`.
const Set<String> _awsSagemakerPrebuiltEcrImageSensitive = <String>{};

/// Data Sagemaker Prebuilt Ecr Image Repository enum for `repository_name`.
extension type const DataSagemakerPrebuiltEcrImageRepositoryName._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataSagemakerPrebuiltEcrImageRepositoryName.variable(String name)
    : this._(TfArg.variable(name));
  DataSagemakerPrebuiltEcrImageRepositoryName.expression(String template)
    : this._(TfArg.expression(template));
  const DataSagemakerPrebuiltEcrImageRepositoryName.arg(TfArg<String> arg)
    : this._(arg);

  static const autogluonTraining =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('autogluon-training'),
      );
  static const autogluonInference =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('autogluon-inference'),
      );
  static const blazingtext = DataSagemakerPrebuiltEcrImageRepositoryName._(
    TfArgLiteral('blazingtext'),
  );
  static const sagemakerChainer = DataSagemakerPrebuiltEcrImageRepositoryName._(
    TfArgLiteral('sagemaker-chainer'),
  );
  static const sagemakerClarifyProcessing =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('sagemaker-clarify-processing'),
      );
  static const djlInference = DataSagemakerPrebuiltEcrImageRepositoryName._(
    TfArgLiteral('djl-inference'),
  );
  static const sagemakerDataWranglerContainer =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('sagemaker-data-wrangler-container'),
      );
  static const sagemakerDebuggerRules =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('sagemaker-debugger-rules'),
      );
  static const forecastingDeepar =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('forecasting-deepar'),
      );
  static const factorizationMachines =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('factorization-machines'),
      );
  static const huggingfaceTensorflowTraining =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('huggingface-tensorflow-training'),
      );
  static const huggingfacePytorchTraining =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('huggingface-pytorch-training'),
      );
  static const huggingfacePytorchTrainingNeuronx =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('huggingface-pytorch-training-neuronx'),
      );
  static const huggingfacePytorchTrcompTraining =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('huggingface-pytorch-trcomp-training'),
      );
  static const huggingfaceTensorflowTrcompTraining =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('huggingface-tensorflow-trcomp-training'),
      );
  static const huggingfaceTensorflowInference =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('huggingface-tensorflow-inference'),
      );
  static const huggingfacePytorchInference =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('huggingface-pytorch-inference'),
      );
  static const huggingfacePytorchInferenceNeuron =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('huggingface-pytorch-inference-neuron'),
      );
  static const huggingfacePytorchInferenceNeuronx =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('huggingface-pytorch-inference-neuronx'),
      );
  static const huggingfacePytorchTgiInference =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('huggingface-pytorch-tgi-inference'),
      );
  static const tei = DataSagemakerPrebuiltEcrImageRepositoryName._(
    TfArgLiteral('tei'),
  );
  static const teiCpu = DataSagemakerPrebuiltEcrImageRepositoryName._(
    TfArgLiteral('tei-cpu'),
  );
  static const ipinsights = DataSagemakerPrebuiltEcrImageRepositoryName._(
    TfArgLiteral('ipinsights'),
  );
  static const imageClassification =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('image-classification'),
      );
  static const sagemakerNeoMxnet =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('sagemaker-neo-mxnet'),
      );
  static const sagemakerNeoPytorch =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('sagemaker-neo-pytorch'),
      );
  static const kmeans = DataSagemakerPrebuiltEcrImageRepositoryName._(
    TfArgLiteral('kmeans'),
  );
  static const knn = DataSagemakerPrebuiltEcrImageRepositoryName._(
    TfArgLiteral('knn'),
  );
  static const lda = DataSagemakerPrebuiltEcrImageRepositoryName._(
    TfArgLiteral('lda'),
  );
  static const linearLearner = DataSagemakerPrebuiltEcrImageRepositoryName._(
    TfArgLiteral('linear-learner'),
  );
  static const sagemakerModelMonitorAnalyzer =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('sagemaker-model-monitor-analyzer'),
      );
  static const mxnetTraining = DataSagemakerPrebuiltEcrImageRepositoryName._(
    TfArgLiteral('mxnet-training'),
  );
  static const mxnetInference = DataSagemakerPrebuiltEcrImageRepositoryName._(
    TfArgLiteral('mxnet-inference'),
  );
  static const mxnetInferenceEia =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('mxnet-inference-eia'),
      );
  static const sagemakerRlMxnet = DataSagemakerPrebuiltEcrImageRepositoryName._(
    TfArgLiteral('sagemaker-rl-mxnet'),
  );
  static const ntm = DataSagemakerPrebuiltEcrImageRepositoryName._(
    TfArgLiteral('ntm'),
  );
  static const imageClassificationNeo =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('image-classification-neo'),
      );
  static const sagemakerInferenceMxnet =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('sagemaker-inference-mxnet'),
      );
  static const sagemakerInferencePytorch =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('sagemaker-inference-pytorch'),
      );
  static const sagemakerInferenceTensorflow =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('sagemaker-inference-tensorflow'),
      );
  static const xgboostNeo = DataSagemakerPrebuiltEcrImageRepositoryName._(
    TfArgLiteral('xgboost-neo'),
  );
  static const sagemakerTritonserver =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('sagemaker-tritonserver'),
      );
  static const objectDetection = DataSagemakerPrebuiltEcrImageRepositoryName._(
    TfArgLiteral('object-detection'),
  );
  static const object2vec = DataSagemakerPrebuiltEcrImageRepositoryName._(
    TfArgLiteral('object2vec'),
  );
  static const pca = DataSagemakerPrebuiltEcrImageRepositoryName._(
    TfArgLiteral('pca'),
  );
  static const pytorchTraining = DataSagemakerPrebuiltEcrImageRepositoryName._(
    TfArgLiteral('pytorch-training'),
  );
  static const pytorchTrainingNeuronx =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('pytorch-training-neuronx'),
      );
  static const pytorchTrcompTraining =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('pytorch-trcomp-training'),
      );
  static const pytorchInference = DataSagemakerPrebuiltEcrImageRepositoryName._(
    TfArgLiteral('pytorch-inference'),
  );
  static const pytorchInferenceEia =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('pytorch-inference-eia'),
      );
  static const pytorchInferenceGraviton =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('pytorch-inference-graviton'),
      );
  static const pytorchInferenceNeuronx =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('pytorch-inference-neuronx'),
      );
  static const randomcutforest = DataSagemakerPrebuiltEcrImageRepositoryName._(
    TfArgLiteral('randomcutforest'),
  );
  static const sagemakerRlRayContainer =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('sagemaker-rl-ray-container'),
      );
  static const sagemakerRlCoachContainer =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('sagemaker-rl-coach-container'),
      );
  static const sagemakerBasePython =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('sagemaker-base-python'),
      );
  static const sagemakerGeospatialV10 =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('sagemaker-geospatial-v1-0'),
      );
  static const sagemakerMxnet = DataSagemakerPrebuiltEcrImageRepositoryName._(
    TfArgLiteral('sagemaker-mxnet'),
  );
  static const sagemakerMxnetServing =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('sagemaker-mxnet-serving'),
      );
  static const sagemakerMxnetEia =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('sagemaker-mxnet-eia'),
      );
  static const sagemakerMxnetServingEia =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('sagemaker-mxnet-serving-eia'),
      );
  static const sagemakerPytorch = DataSagemakerPrebuiltEcrImageRepositoryName._(
    TfArgLiteral('sagemaker-pytorch'),
  );
  static const sagemakerTensorflow =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('sagemaker-tensorflow'),
      );
  static const sagemakerTensorflowEia =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('sagemaker-tensorflow-eia'),
      );
  static const sagemakerScikitLearn =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('sagemaker-scikit-learn'),
      );
  static const semanticSegmentation =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('semantic-segmentation'),
      );
  static const seq2seq = DataSagemakerPrebuiltEcrImageRepositoryName._(
    TfArgLiteral('seq2seq'),
  );
  static const sagemakerSparkProcessing =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('sagemaker-spark-processing'),
      );
  static const sagemakerSparkmlServing =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('sagemaker-sparkml-serving'),
      );
  static const tensorflowTraining =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('tensorflow-training'),
      );
  static const tensorflowInference =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('tensorflow-inference'),
      );
  static const tensorflowInferenceEia =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('tensorflow-inference-eia'),
      );
  static const tensorflowInferenceGraviton =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('tensorflow-inference-graviton'),
      );
  static const sagemakerTensorflowServing =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('sagemaker-tensorflow-serving'),
      );
  static const sagemakerTensorflowServingEia =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('sagemaker-tensorflow-serving-eia'),
      );
  static const sagemakerTensorflowScriptmode =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('sagemaker-tensorflow-scriptmode'),
      );
  static const sagemakerRlTensorflow =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('sagemaker-rl-tensorflow'),
      );
  static const sagemakerNeoTensorflow =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('sagemaker-neo-tensorflow'),
      );
  static const stabilityaiPytorchInference =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('stabilityai-pytorch-inference'),
      );
  static const sagemakerRlVwContainer =
      DataSagemakerPrebuiltEcrImageRepositoryName._(
        TfArgLiteral('sagemaker-rl-vw-container'),
      );
  static const sagemakerXgboost = DataSagemakerPrebuiltEcrImageRepositoryName._(
    TfArgLiteral('sagemaker-xgboost'),
  );

  static const List<DataSagemakerPrebuiltEcrImageRepositoryName> values = [
    autogluonTraining,
    autogluonInference,
    blazingtext,
    sagemakerChainer,
    sagemakerClarifyProcessing,
    djlInference,
    sagemakerDataWranglerContainer,
    sagemakerDebuggerRules,
    forecastingDeepar,
    factorizationMachines,
    huggingfaceTensorflowTraining,
    huggingfacePytorchTraining,
    huggingfacePytorchTrainingNeuronx,
    huggingfacePytorchTrcompTraining,
    huggingfaceTensorflowTrcompTraining,
    huggingfaceTensorflowInference,
    huggingfacePytorchInference,
    huggingfacePytorchInferenceNeuron,
    huggingfacePytorchInferenceNeuronx,
    huggingfacePytorchTgiInference,
    tei,
    teiCpu,
    ipinsights,
    imageClassification,
    sagemakerNeoMxnet,
    sagemakerNeoPytorch,
    kmeans,
    knn,
    lda,
    linearLearner,
    sagemakerModelMonitorAnalyzer,
    mxnetTraining,
    mxnetInference,
    mxnetInferenceEia,
    sagemakerRlMxnet,
    ntm,
    imageClassificationNeo,
    sagemakerInferenceMxnet,
    sagemakerInferencePytorch,
    sagemakerInferenceTensorflow,
    xgboostNeo,
    sagemakerTritonserver,
    objectDetection,
    object2vec,
    pca,
    pytorchTraining,
    pytorchTrainingNeuronx,
    pytorchTrcompTraining,
    pytorchInference,
    pytorchInferenceEia,
    pytorchInferenceGraviton,
    pytorchInferenceNeuronx,
    randomcutforest,
    sagemakerRlRayContainer,
    sagemakerRlCoachContainer,
    sagemakerBasePython,
    sagemakerGeospatialV10,
    sagemakerMxnet,
    sagemakerMxnetServing,
    sagemakerMxnetEia,
    sagemakerMxnetServingEia,
    sagemakerPytorch,
    sagemakerTensorflow,
    sagemakerTensorflowEia,
    sagemakerScikitLearn,
    semanticSegmentation,
    seq2seq,
    sagemakerSparkProcessing,
    sagemakerSparkmlServing,
    tensorflowTraining,
    tensorflowInference,
    tensorflowInferenceEia,
    tensorflowInferenceGraviton,
    sagemakerTensorflowServing,
    sagemakerTensorflowServingEia,
    sagemakerTensorflowScriptmode,
    sagemakerRlTensorflow,
    sagemakerNeoTensorflow,
    stabilityaiPytorchInference,
    sagemakerRlVwContainer,
    sagemakerXgboost,
  ];
}

/// Factory wrapper for `aws_sagemaker_prebuilt_ecr_image`.
final class DataAwsSagemakerPrebuiltEcrImage extends Data {
  DataAwsSagemakerPrebuiltEcrImage(
    super.localName, {
    TfArg<String>? dnsSuffix,
    TfArg<String>? imageTag,
    TfArg<String>? region,
    required DataSagemakerPrebuiltEcrImageRepositoryName repositoryName,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'dns_suffix': ?dnsSuffix,
           'image_tag': ?imageTag,
           'region': ?region,
           'repository_name': repositoryName,
         },
       );

  static const String tfType = 'aws_sagemaker_prebuilt_ecr_image';

  @override
  Set<String> get sensitiveFields => _awsSagemakerPrebuiltEcrImageSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `registry_id` attribute.
  TfRef<String> get registryId => TfRef.attribute<String>(this, 'registry_id');

  /// Reference to `registry_path` attribute.
  TfRef<String> get registryPath =>
      TfRef.attribute<String>(this, 'registry_path');

  /// Reference to `dns_suffix` attribute.
  TfRef<String> get dnsSuffix => TfRef.attribute<String>(this, 'dns_suffix');

  /// Reference to `image_tag` attribute.
  TfRef<String> get imageTag => TfRef.attribute<String>(this, 'image_tag');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `repository_name` attribute.
  TfRef<String> get repositoryName =>
      TfRef.attribute<String>(this, 'repository_name');
}
