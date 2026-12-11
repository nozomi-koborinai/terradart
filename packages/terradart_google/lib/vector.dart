// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
/// Vector Search 2.0 — collections (typed data + vector schema) and ANN
/// indexes over a collection field (ScaNN / dedicated infrastructure).
library;

export 'package:terradart_core/terradart_core.dart';

export 'src/vector/google_vector_search_collection.dart'
    show
        GoogleVectorSearchCollection,
        VectorSearchCollectionDenseVector,
        VectorSearchCollectionEncryptionSpec,
        VectorSearchCollectionSparseVector,
        VectorSearchCollectionTaskType,
        VectorSearchCollectionVectorSchema,
        VectorSearchCollectionVertexEmbeddingConfig;
export 'src/vector/google_vector_search_data_object.dart'
    show
        GoogleVectorSearchDataObject,
        VectorSearchDataObjectDense,
        VectorSearchDataObjectSparse,
        VectorSearchDataObjectVectors;
export 'src/vector/google_vector_search_index.dart'
    show
        GoogleVectorSearchIndex,
        VectorSearchIndexAutoscalingSpec,
        VectorSearchIndexDedicatedInfrastructure,
        VectorSearchIndexDenseScann,
        VectorSearchIndexDistanceMetric,
        VectorSearchIndexFeatureNormType,
        VectorSearchIndexMode;
