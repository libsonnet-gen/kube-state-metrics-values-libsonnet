{
  // Enable kube-state-metrics native request authn/authz on the metrics endpoints via the `--auth-filter` flag, as an alternative to running kube-rbac-proxy. When enabled, the `create` permissions on `tokenreviews` and `subjectaccessreviews` required by the filter are added to the (Cluster)Role automatically. Scrapers must authenticate; see the chart README and the kube-state-metrics docs on protecting metrics endpoints.
  authFilter: {
    // Default: `false`
    withEnabled(enabled): { authFilter+: { enabled: enabled } },
  },
  // If set to true, this will deploy kube-state-metrics as a StatefulSet and the data will be automatically sharded across <.Values.replicas> pods using the built-in autodiscovery feature: https://github.com/kubernetes/kube-state-metrics#automated-sharding This is an experimental feature and there are no stability guarantees.
  autosharding: {
    // Default: `false`
    withEnabled(enabled): { autosharding+: { enabled: enabled } },
  },
  // Specify security settings for a Container Allows overrides and additional options compared to (Pod) securityContext
  containerSecurityContext: {
    capabilities: {
      // Transforms each element using the function f.
      mapDrop(f): { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } },
      withDrop(drop): { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } },
      // **Note:** This function appends passed data to existing values
      withDropMixin(drop): { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } },
    },
    // Default: `false`
    withAllowPrivilegeEscalation(allowPrivilegeEscalation): { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } },
    withCapabilities(capabilities): { containerSecurityContext+: { capabilities: capabilities } },
    // **Note:** This function merges passed data with existing values
    withCapabilitiesMixin(capabilities): { containerSecurityContext+: { capabilities+: capabilities } },
    // Default: `true`
    withReadOnlyRootFilesystem(readOnlyRootFilesystem): { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } },
  },
  // Enabling support for customResourceState, will create a configMap including your config that will be read from kube-state-metrics
  customResourceState: {
    // Definition of the CustomResourceStateMetrics. Add (Cluster)Role permissions to list/watch the resources defined in the config to rbac.extraRules.
    withConfig(config): { customResourceState+: { config: config } },
    // Definition of the CustomResourceStateMetrics. Add (Cluster)Role permissions to list/watch the resources defined in the config to rbac.extraRules.
    //
    // **Note:** This function merges passed data with existing values
    withConfigMixin(config): { customResourceState+: { config+: config } },
    // Whether to create the ConfigMap that holds the config.
    //
    // Default: `true`
    withCreate(create): { customResourceState+: { create: create } },
    // Whether to enable support for CustomResourceStateMetrics.
    //
    // Default: `false`
    withEnabled(enabled): { customResourceState+: { enabled: enabled } },
    // ConfigMap key that holds the config.
    //
    // Default: `"config.yaml"`
    withKey(key): { customResourceState+: { key: key } },
    // Name of the ConfigMap that holds the config. If empty, name will be generated based on the release name.
    //
    // Default: `""`
    withName(name): { customResourceState+: { name: name } },
  },
  global: {
    // Transforms each element using the function f.
    mapImagePullSecrets(f): { global+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } },
    // To help compatibility with other charts which use global.imagePullSecrets. Allow either an array of {name: pullSecret} maps (k8s-style), or an array of strings (more common helm-style). or
    withImagePullSecrets(imagePullSecrets): { global+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // To help compatibility with other charts which use global.imagePullSecrets. Allow either an array of {name: pullSecret} maps (k8s-style), or an array of strings (more common helm-style). or
    //
    // **Note:** This function appends passed data to existing values
    withImagePullSecretsMixin(imagePullSecrets): { global+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Allow parent charts to override registry hostname
    //
    // Default: `""`
    withImageRegistry(imageRegistry): { global+: { imageRegistry: imageRegistry } },
  },
  image: {
    // Default: `"IfNotPresent"`
    withPullPolicy(pullPolicy): { image+: { pullPolicy: pullPolicy } },
    // Default: `"registry.k8s.io"`
    withRegistry(registry): { image+: { registry: registry } },
    // Default: `"kube-state-metrics/kube-state-metrics"`
    withRepository(repository): { image+: { repository: repository } },
    // Image digest, with or without the "sha256:" prefix
    //
    // Default: `""`
    withSha(sha): { image+: { sha: sha } },
    // If unset use v + .Charts.appVersion
    //
    // Default: `""`
    withTag(tag): { image+: { tag: tag } },
  },
  // Configure kube-rbac-proxy. When enabled, creates one kube-rbac-proxy container per HTTP endpoint (metrics and telemetry). The telemetry one is created even with selfMonitor disabled, as the readiness probe needs it; selfMonitor only exposes it on the service. The requests are served through the same service but requests are then HTTPS.
  kubeRBACProxy: {
    // Specify security settings for a Container Allows overrides and additional options compared to (Pod) securityContext
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { kubeRBACProxy+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        withDrop(drop): { kubeRBACProxy+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { kubeRBACProxy+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { kubeRBACProxy+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { kubeRBACProxy+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { kubeRBACProxy+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { kubeRBACProxy+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
    },
    image: {
      // Default: `"IfNotPresent"`
      withPullPolicy(pullPolicy): { kubeRBACProxy+: { image+: { pullPolicy: pullPolicy } } },
      // Default: `"quay.io"`
      withRegistry(registry): { kubeRBACProxy+: { image+: { registry: registry } } },
      // Default: `"brancz/kube-rbac-proxy"`
      withRepository(repository): { kubeRBACProxy+: { image+: { repository: repository } } },
      // Image digest, with or without the "sha256:" prefix
      //
      // Default: `""`
      withSha(sha): { kubeRBACProxy+: { image+: { sha: sha } } },
      // Default: `"v0.23.1"`
      withTag(tag): { kubeRBACProxy+: { image+: { tag: tag } } },
    },
    // Transforms each element using the function f.
    mapExtraArgs(f): { kubeRBACProxy+: { extraArgs: std.map(f, super.extraArgs) } },
    // Transforms each element using the function f.
    mapVolumeMounts(f): { kubeRBACProxy+: { volumeMounts: std.map(f, super.volumeMounts) } },
    // Specify security settings for a Container Allows overrides and additional options compared to (Pod) securityContext
    withContainerSecurityContext(containerSecurityContext): { kubeRBACProxy+: { containerSecurityContext: containerSecurityContext } },
    // Specify security settings for a Container Allows overrides and additional options compared to (Pod) securityContext
    //
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { kubeRBACProxy+: { containerSecurityContext+: containerSecurityContext } },
    // Default: `false`
    withEnabled(enabled): { kubeRBACProxy+: { enabled: enabled } },
    // List of additional cli arguments to configure kube-rbac-prxy for example: --tls-cipher-suites, --log-file, etc. all the possible args can be found here: https://github.com/brancz/kube-rbac-proxy#usage
    withExtraArgs(extraArgs): { kubeRBACProxy+: { extraArgs: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } },
    // List of additional cli arguments to configure kube-rbac-prxy for example: --tls-cipher-suites, --log-file, etc. all the possible args can be found here: https://github.com/brancz/kube-rbac-proxy#usage
    //
    // **Note:** This function appends passed data to existing values
    withExtraArgsMixin(extraArgs): { kubeRBACProxy+: { extraArgs+: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } },
    // This set --ignore-paths=/healthz,/livez,/readyz to kubeRBACProxy container args to allow the pod probes working properly with kubeRBACProxy enabled.
    //
    // Default: `true`
    withIgnoreProbePaths(ignoreProbePaths): { kubeRBACProxy+: { ignoreProbePaths: ignoreProbePaths } },
    withImage(image): { kubeRBACProxy+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { kubeRBACProxy+: { image+: image } },
    // Configure specific upstream port for kube-state-metrics container
    //
    // Default: `9090`
    withPort(port): { kubeRBACProxy+: { port: port } },
    // Configure specific proxy endpoints port This port is for healthz on readinessProbe kube-rbac-proxy-http container
    //
    // Default: `8888`
    withProxyEndpointsPort(proxyEndpointsPort): { kubeRBACProxy+: { proxyEndpointsPort: proxyEndpointsPort } },
    withResources(resources): { kubeRBACProxy+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { kubeRBACProxy+: { resources+: resources } },
    // Configure specific proxy endpoints port of the kube-rbac-proxy-telemetry container It must differ from proxyEndpointsPort, as both containers share the pod network
    //
    // Default: `8889`
    withTelemetryProxyEndpointsPort(telemetryProxyEndpointsPort): { kubeRBACProxy+: { telemetryProxyEndpointsPort: telemetryProxyEndpointsPort } },
    // volumeMounts enables mounting custom volumes in rbac-proxy containers Useful for TLS certificates and keys
    withVolumeMounts(volumeMounts): { kubeRBACProxy+: { volumeMounts: if std.isArray(v=volumeMounts) then volumeMounts else [volumeMounts] } },
    // volumeMounts enables mounting custom volumes in rbac-proxy containers Useful for TLS certificates and keys
    //
    // **Note:** This function appends passed data to existing values
    withVolumeMountsMixin(volumeMounts): { kubeRBACProxy+: { volumeMounts+: if std.isArray(v=volumeMounts) then volumeMounts else [volumeMounts] } },
  },
  // Enabling kubeconfig will pass the --kubeconfig argument to the container
  kubeconfig: {
    // Default: `false`
    withEnabled(enabled): { kubeconfig+: { enabled: enabled } },
    // base64 encoded kube-config file
    withSecret(secret): { kubeconfig+: { secret: secret } },
  },
  livenessProbe: {
    httpGet: {
      // Transforms each element using the function f.
      mapHttpHeaders(f): { livenessProbe+: { httpGet+: { httpHeaders: std.map(f, super.httpHeaders) } } },
      withHttpHeaders(httpHeaders): { livenessProbe+: { httpGet+: { httpHeaders: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } },
      // **Note:** This function appends passed data to existing values
      withHttpHeadersMixin(httpHeaders): { livenessProbe+: { httpGet+: { httpHeaders+: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } },
      // Default: `"http"`
      withScheme(scheme): { livenessProbe+: { httpGet+: { scheme: scheme } } },
    },
    // Default: `3`
    withFailureThreshold(failureThreshold): { livenessProbe+: { failureThreshold: failureThreshold } },
    withHttpGet(httpGet): { livenessProbe+: { httpGet: httpGet } },
    // **Note:** This function merges passed data with existing values
    withHttpGetMixin(httpGet): { livenessProbe+: { httpGet+: httpGet } },
    // Default: `5`
    withInitialDelaySeconds(initialDelaySeconds): { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } },
    // Default: `10`
    withPeriodSeconds(periodSeconds): { livenessProbe+: { periodSeconds: periodSeconds } },
    // Default: `1`
    withSuccessThreshold(successThreshold): { livenessProbe+: { successThreshold: successThreshold } },
    // Default: `5`
    withTimeoutSeconds(timeoutSeconds): { livenessProbe+: { timeoutSeconds: timeoutSeconds } },
  },
  // Transforms each element using the function f.
  mapCollectors(f): { collectors: std.map(f, super.collectors) },
  // Transforms each element using the function f.
  mapCollectorsExclude(f): { collectorsExclude: std.map(f, super.collectorsExclude) },
  // Transforms each element using the function f.
  mapCollectorsExtra(f): { collectorsExtra: std.map(f, super.collectorsExtra) },
  // Transforms each element using the function f.
  mapContainers(f): { containers: std.map(f, super.containers) },
  // Transforms each element using the function f.
  mapEnv(f): { env: std.map(f, super.env) },
  // Transforms each element using the function f.
  mapExtraArgs(f): { extraArgs: std.map(f, super.extraArgs) },
  // Transforms each element using the function f.
  mapExtraManifests(f): { extraManifests: std.map(f, super.extraManifests) },
  // Transforms each element using the function f.
  mapImagePullSecrets(f): { imagePullSecrets: std.map(f, super.imagePullSecrets) },
  // Transforms each element using the function f.
  mapInitContainers(f): { initContainers: std.map(f, super.initContainers) },
  // Transforms each element using the function f.
  mapMetricAllowlist(f): { metricAllowlist: std.map(f, super.metricAllowlist) },
  // Transforms each element using the function f.
  mapMetricAnnotationsAllowList(f): { metricAnnotationsAllowList: std.map(f, super.metricAnnotationsAllowList) },
  // Transforms each element using the function f.
  mapMetricDenylist(f): { metricDenylist: std.map(f, super.metricDenylist) },
  // Transforms each element using the function f.
  mapMetricLabelsAllowlist(f): { metricLabelsAllowlist: std.map(f, super.metricLabelsAllowlist) },
  // Transforms each element using the function f.
  mapMetricOptInList(f): { metricOptInList: std.map(f, super.metricOptInList) },
  // Transforms each element using the function f.
  mapTolerations(f): { tolerations: std.map(f, super.tolerations) },
  // Transforms each element using the function f.
  mapTopologySpreadConstraints(f): { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) },
  // Transforms each element using the function f.
  mapVolumeMounts(f): { volumeMounts: std.map(f, super.volumeMounts) },
  // Transforms each element using the function f.
  mapVolumes(f): { volumes: std.map(f, super.volumes) },
  // Configure network policy for kube-state-metrics
  networkPolicy: {
    // Default: `false`
    withEnabled(enabled): { networkPolicy+: { enabled: enabled } },
  },
  // Node labels for pod assignment
  nodeSelector: {
    // Default: `"linux"`
    withKubernetesIoOs(kubernetesIoOs): { nodeSelector+: { 'kubernetes.io/os': kubernetesIoOs } },
  },
  prometheus: {
    monitor: {
      // kube-state-metrics endpoint
      http: {
        // Transforms each element using the function f.
        mapMetricRelabelings(f): { prometheus+: { monitor+: { http+: { metricRelabelings: std.map(f, super.metricRelabelings) } } } },
        // Transforms each element using the function f.
        mapRelabelings(f): { prometheus+: { monitor+: { http+: { relabelings: std.map(f, super.relabelings) } } } },
        // File to read bearer token for scraping targets
        //
        // Default: `""`
        withBearerTokenFile(bearerTokenFile): { prometheus+: { monitor+: { http+: { bearerTokenFile: bearerTokenFile } } } },
        // Secret to mount to read bearer token for scraping targets. The secret needs to be in the same namespace as the service monitor and accessible by the Prometheus Operator
        withBearerTokenSecret(bearerTokenSecret): { prometheus+: { monitor+: { http+: { bearerTokenSecret: bearerTokenSecret } } } },
        // Secret to mount to read bearer token for scraping targets. The secret needs to be in the same namespace as the service monitor and accessible by the Prometheus Operator
        //
        // **Note:** This function merges passed data with existing values
        withBearerTokenSecretMixin(bearerTokenSecret): { prometheus+: { monitor+: { http+: { bearerTokenSecret+: bearerTokenSecret } } } },
        // Whether to enable HTTP2 for servicemonitor
        //
        // Default: `false`
        withEnableHttp2(enableHttp2): { prometheus+: { monitor+: { http+: { enableHttp2: enableHttp2 } } } },
        // Default: `false`
        withHonorLabels(honorLabels): { prometheus+: { monitor+: { http+: { honorLabels: honorLabels } } } },
        // Default: `""`
        withInterval(interval): { prometheus+: { monitor+: { http+: { interval: interval } } } },
        withMetricRelabelings(metricRelabelings): { prometheus+: { monitor+: { http+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } } },
        // **Note:** This function appends passed data to existing values
        withMetricRelabelingsMixin(metricRelabelings): { prometheus+: { monitor+: { http+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } } },
        // Default: `""`
        withProxyUrl(proxyUrl): { prometheus+: { monitor+: { http+: { proxyUrl: proxyUrl } } } },
        withRelabelings(relabelings): { prometheus+: { monitor+: { http+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } } } },
        // **Note:** This function appends passed data to existing values
        withRelabelingsMixin(relabelings): { prometheus+: { monitor+: { http+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } } } },
        // Default: `""`
        withScheme(scheme): { prometheus+: { monitor+: { http+: { scheme: scheme } } } },
        // Default: `""`
        withScrapeTimeout(scrapeTimeout): { prometheus+: { monitor+: { http+: { scrapeTimeout: scrapeTimeout } } } },
        withTlsConfig(tlsConfig): { prometheus+: { monitor+: { http+: { tlsConfig: tlsConfig } } } },
        // **Note:** This function merges passed data with existing values
        withTlsConfigMixin(tlsConfig): { prometheus+: { monitor+: { http+: { tlsConfig+: tlsConfig } } } },
      },
      // Transforms each element using the function f.
      mapNamespaceSelector(f): { prometheus+: { monitor+: { namespaceSelector: std.map(f, super.namespaceSelector) } } },
      // Transforms each element using the function f.
      mapPodTargetLabels(f): { prometheus+: { monitor+: { podTargetLabels: std.map(f, super.podTargetLabels) } } },
      // Transforms each element using the function f.
      mapTargetLabels(f): { prometheus+: { monitor+: { targetLabels: std.map(f, super.targetLabels) } } },
      // selfMonitor endpoint
      metrics: {
        // Transforms each element using the function f.
        mapMetricRelabelings(f): { prometheus+: { monitor+: { metrics+: { metricRelabelings: std.map(f, super.metricRelabelings) } } } },
        // Transforms each element using the function f.
        mapRelabelings(f): { prometheus+: { monitor+: { metrics+: { relabelings: std.map(f, super.relabelings) } } } },
        // File to read bearer token for scraping targets
        //
        // Default: `""`
        withBearerTokenFile(bearerTokenFile): { prometheus+: { monitor+: { metrics+: { bearerTokenFile: bearerTokenFile } } } },
        // Secret to mount to read bearer token for scraping targets. The secret needs to be in the same namespace as the service monitor and accessible by the Prometheus Operator
        withBearerTokenSecret(bearerTokenSecret): { prometheus+: { monitor+: { metrics+: { bearerTokenSecret: bearerTokenSecret } } } },
        // Secret to mount to read bearer token for scraping targets. The secret needs to be in the same namespace as the service monitor and accessible by the Prometheus Operator
        //
        // **Note:** This function merges passed data with existing values
        withBearerTokenSecretMixin(bearerTokenSecret): { prometheus+: { monitor+: { metrics+: { bearerTokenSecret+: bearerTokenSecret } } } },
        // Whether to enable HTTP2 for servicemonitor
        //
        // Default: `false`
        withEnableHttp2(enableHttp2): { prometheus+: { monitor+: { metrics+: { enableHttp2: enableHttp2 } } } },
        // Default: `false`
        withHonorLabels(honorLabels): { prometheus+: { monitor+: { metrics+: { honorLabels: honorLabels } } } },
        // Default: `""`
        withInterval(interval): { prometheus+: { monitor+: { metrics+: { interval: interval } } } },
        withMetricRelabelings(metricRelabelings): { prometheus+: { monitor+: { metrics+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } } },
        // **Note:** This function appends passed data to existing values
        withMetricRelabelingsMixin(metricRelabelings): { prometheus+: { monitor+: { metrics+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } } },
        // Default: `""`
        withProxyUrl(proxyUrl): { prometheus+: { monitor+: { metrics+: { proxyUrl: proxyUrl } } } },
        withRelabelings(relabelings): { prometheus+: { monitor+: { metrics+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } } } },
        // **Note:** This function appends passed data to existing values
        withRelabelingsMixin(relabelings): { prometheus+: { monitor+: { metrics+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } } } },
        // Default: `""`
        withScheme(scheme): { prometheus+: { monitor+: { metrics+: { scheme: scheme } } } },
        // Default: `""`
        withScrapeTimeout(scrapeTimeout): { prometheus+: { monitor+: { metrics+: { scrapeTimeout: scrapeTimeout } } } },
        withTlsConfig(tlsConfig): { prometheus+: { monitor+: { metrics+: { tlsConfig: tlsConfig } } } },
        // **Note:** This function merges passed data with existing values
        withTlsConfigMixin(tlsConfig): { prometheus+: { monitor+: { metrics+: { tlsConfig+: tlsConfig } } } },
      },
      withAdditionalLabels(additionalLabels): { prometheus+: { monitor+: { additionalLabels: additionalLabels } } },
      // **Note:** This function merges passed data with existing values
      withAdditionalLabelsMixin(additionalLabels): { prometheus+: { monitor+: { additionalLabels+: additionalLabels } } },
      withAnnotations(annotations): { prometheus+: { monitor+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { prometheus+: { monitor+: { annotations+: annotations } } },
      // Default: `false`
      withEnabled(enabled): { prometheus+: { monitor+: { enabled: enabled } } },
      // kube-state-metrics endpoint
      withHttp(http): { prometheus+: { monitor+: { http: http } } },
      // kube-state-metrics endpoint
      //
      // **Note:** This function merges passed data with existing values
      withHttpMixin(http): { prometheus+: { monitor+: { http+: http } } },
      // Default: `""`
      withJobLabel(jobLabel): { prometheus+: { monitor+: { jobLabel: jobLabel } } },
      // Default: `0`
      withLabelLimit(labelLimit): { prometheus+: { monitor+: { labelLimit: labelLimit } } },
      // Default: `0`
      withLabelNameLengthLimit(labelNameLengthLimit): { prometheus+: { monitor+: { labelNameLengthLimit: labelNameLengthLimit } } },
      // Default: `0`
      withLabelValueLengthLimit(labelValueLengthLimit): { prometheus+: { monitor+: { labelValueLengthLimit: labelValueLengthLimit } } },
      // selfMonitor endpoint
      withMetrics(metrics): { prometheus+: { monitor+: { metrics: metrics } } },
      // selfMonitor endpoint
      //
      // **Note:** This function merges passed data with existing values
      withMetricsMixin(metrics): { prometheus+: { monitor+: { metrics+: metrics } } },
      // Default: `""`
      withNamespace(namespace): { prometheus+: { monitor+: { namespace: namespace } } },
      withNamespaceSelector(namespaceSelector): { prometheus+: { monitor+: { namespaceSelector: if std.isArray(v=namespaceSelector) then namespaceSelector else [namespaceSelector] } } },
      // **Note:** This function appends passed data to existing values
      withNamespaceSelectorMixin(namespaceSelector): { prometheus+: { monitor+: { namespaceSelector+: if std.isArray(v=namespaceSelector) then namespaceSelector else [namespaceSelector] } } },
      withPodTargetLabels(podTargetLabels): { prometheus+: { monitor+: { podTargetLabels: if std.isArray(v=podTargetLabels) then podTargetLabels else [podTargetLabels] } } },
      // **Note:** This function appends passed data to existing values
      withPodTargetLabelsMixin(podTargetLabels): { prometheus+: { monitor+: { podTargetLabels+: if std.isArray(v=podTargetLabels) then podTargetLabels else [podTargetLabels] } } },
      // Default: `0`
      withSampleLimit(sampleLimit): { prometheus+: { monitor+: { sampleLimit: sampleLimit } } },
      withSelectorOverride(selectorOverride): { prometheus+: { monitor+: { selectorOverride: selectorOverride } } },
      // **Note:** This function merges passed data with existing values
      withSelectorOverrideMixin(selectorOverride): { prometheus+: { monitor+: { selectorOverride+: selectorOverride } } },
      withTargetLabels(targetLabels): { prometheus+: { monitor+: { targetLabels: if std.isArray(v=targetLabels) then targetLabels else [targetLabels] } } },
      // **Note:** This function appends passed data to existing values
      withTargetLabelsMixin(targetLabels): { prometheus+: { monitor+: { targetLabels+: if std.isArray(v=targetLabels) then targetLabels else [targetLabels] } } },
      // Default: `0`
      withTargetLimit(targetLimit): { prometheus+: { monitor+: { targetLimit: targetLimit } } },
    },
    // Create a scrapeConfig resource for scraping the kube-state-metrics service. Use this instead of serviceMonitor to have more instances of kube-state-metrics safety.
    scrapeconfig: {
      // Transforms each element using the function f.
      mapMetricRelabelings(f): { prometheus+: { scrapeconfig+: { metricRelabelings: std.map(f, super.metricRelabelings) } } },
      // Transforms each element using the function f.
      mapRelabelings(f): { prometheus+: { scrapeconfig+: { relabelings: std.map(f, super.relabelings) } } },
      withAdditionalLabels(additionalLabels): { prometheus+: { scrapeconfig+: { additionalLabels: additionalLabels } } },
      // **Note:** This function merges passed data with existing values
      withAdditionalLabelsMixin(additionalLabels): { prometheus+: { scrapeconfig+: { additionalLabels+: additionalLabels } } },
      withAnnotations(annotations): { prometheus+: { scrapeconfig+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { prometheus+: { scrapeconfig+: { annotations+: annotations } } },
      // Whether to enable HTTP2 for scrapeconfig
      //
      // Default: `false`
      withEnableHttp2(enableHttp2): { prometheus+: { scrapeconfig+: { enableHttp2: enableHttp2 } } },
      // To avoid duplicate metrics, first disable the serviceMonitor creation via prometheus.monitor.enabled=false
      //
      // Default: `false`
      withEnabled(enabled): { prometheus+: { scrapeconfig+: { enabled: enabled } } },
      // Default: `true`
      withHonorLabels(honorLabels): { prometheus+: { scrapeconfig+: { honorLabels: honorLabels } } },
      // Default: `"kube-state-metrics"`
      withJobName(jobName): { prometheus+: { scrapeconfig+: { jobName: jobName } } },
      // Default: `0`
      withLabelLimit(labelLimit): { prometheus+: { scrapeconfig+: { labelLimit: labelLimit } } },
      // Default: `0`
      withLabelNameLengthLimit(labelNameLengthLimit): { prometheus+: { scrapeconfig+: { labelNameLengthLimit: labelNameLengthLimit } } },
      // Default: `0`
      withLabelValueLengthLimit(labelValueLengthLimit): { prometheus+: { scrapeconfig+: { labelValueLengthLimit: labelValueLengthLimit } } },
      withMetricRelabelings(metricRelabelings): { prometheus+: { scrapeconfig+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } },
      // **Note:** This function appends passed data to existing values
      withMetricRelabelingsMixin(metricRelabelings): { prometheus+: { scrapeconfig+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } },
      // Default: `""`
      withProxyUrl(proxyUrl): { prometheus+: { scrapeconfig+: { proxyUrl: proxyUrl } } },
      withRelabelings(relabelings): { prometheus+: { scrapeconfig+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } } },
      // **Note:** This function appends passed data to existing values
      withRelabelingsMixin(relabelings): { prometheus+: { scrapeconfig+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } } },
      // Default: `0`
      withSampleLimit(sampleLimit): { prometheus+: { scrapeconfig+: { sampleLimit: sampleLimit } } },
      // Default: `""`
      withScheme(scheme): { prometheus+: { scrapeconfig+: { scheme: scheme } } },
      // Default: `""`
      withScrapeInterval(scrapeInterval): { prometheus+: { scrapeconfig+: { scrapeInterval: scrapeInterval } } },
      // Default: `""`
      withScrapeTimeout(scrapeTimeout): { prometheus+: { scrapeconfig+: { scrapeTimeout: scrapeTimeout } } },
      // StaticConfigLabels defines the labels to be used in the Prometheus static configuration for scraping.
      withStaticConfigLabels(staticConfigLabels): { prometheus+: { scrapeconfig+: { staticConfigLabels: staticConfigLabels } } },
      // StaticConfigLabels defines the labels to be used in the Prometheus static configuration for scraping.
      //
      // **Note:** This function merges passed data with existing values
      withStaticConfigLabelsMixin(staticConfigLabels): { prometheus+: { scrapeconfig+: { staticConfigLabels+: staticConfigLabels } } },
      // Default: `0`
      withTargetLimit(targetLimit): { prometheus+: { scrapeconfig+: { targetLimit: targetLimit } } },
      withTlsConfig(tlsConfig): { prometheus+: { scrapeconfig+: { tlsConfig: tlsConfig } } },
      // **Note:** This function merges passed data with existing values
      withTlsConfigMixin(tlsConfig): { prometheus+: { scrapeconfig+: { tlsConfig+: tlsConfig } } },
    },
    withMonitor(monitor): { prometheus+: { monitor: monitor } },
    // **Note:** This function merges passed data with existing values
    withMonitorMixin(monitor): { prometheus+: { monitor+: monitor } },
    // Create a scrapeConfig resource for scraping the kube-state-metrics service. Use this instead of serviceMonitor to have more instances of kube-state-metrics safety.
    withScrapeconfig(scrapeconfig): { prometheus+: { scrapeconfig: scrapeconfig } },
    // Create a scrapeConfig resource for scraping the kube-state-metrics service. Use this instead of serviceMonitor to have more instances of kube-state-metrics safety.
    //
    // **Note:** This function merges passed data with existing values
    withScrapeconfigMixin(scrapeconfig): { prometheus+: { scrapeconfig+: scrapeconfig } },
  },
  rbac: {
    // Set to false only when the customresourcedefinitions list/watch permission is granted to the ServiceAccount by other means (e.g. a cluster-scoped ClusterRole managed outside this chart). kube-state-metrics always needs it for customResourceState; this only controls whether the chart creates the rule.
    customResourceState: {
      // Default: `true`
      withCreateClusterRoleRules(createClusterRoleRules): { rbac+: { customResourceState+: { createClusterRoleRules: createClusterRoleRules } } },
    },
    // Transforms each element using the function f.
    mapClusterRoleSelectors(f): { rbac+: { clusterRoleSelectors: std.map(f, super.clusterRoleSelectors) } },
    // Transforms each element using the function f.
    mapExtraRules(f): { rbac+: { extraRules: std.map(f, super.extraRules) } },
    // Aggregate ClusterRoles using label selectors (only applies when useClusterRole: true). When set, this ClusterRole aggregates matching ClusterRoles instead of defining rules directly, so the built-in collector rules above are NOT included. Make sure the aggregated ClusterRoles grant the permissions kube-state-metrics needs.
    withClusterRoleSelectors(clusterRoleSelectors): { rbac+: { clusterRoleSelectors: if std.isArray(v=clusterRoleSelectors) then clusterRoleSelectors else [clusterRoleSelectors] } },
    // Aggregate ClusterRoles using label selectors (only applies when useClusterRole: true). When set, this ClusterRole aggregates matching ClusterRoles instead of defining rules directly, so the built-in collector rules above are NOT included. Make sure the aggregated ClusterRoles grant the permissions kube-state-metrics needs.
    //
    // **Note:** This function appends passed data to existing values
    withClusterRoleSelectorsMixin(clusterRoleSelectors): { rbac+: { clusterRoleSelectors+: if std.isArray(v=clusterRoleSelectors) then clusterRoleSelectors else [clusterRoleSelectors] } },
    // If true, create & use RBAC resources
    //
    // Default: `true`
    withCreate(create): { rbac+: { create: create } },
    // Set to false only when the customresourcedefinitions list/watch permission is granted to the ServiceAccount by other means (e.g. a cluster-scoped ClusterRole managed outside this chart). kube-state-metrics always needs it for customResourceState; this only controls whether the chart creates the rule.
    withCustomResourceState(customResourceState): { rbac+: { customResourceState: customResourceState } },
    // Set to false only when the customresourcedefinitions list/watch permission is granted to the ServiceAccount by other means (e.g. a cluster-scoped ClusterRole managed outside this chart). kube-state-metrics always needs it for customResourceState; this only controls whether the chart creates the rule.
    //
    // **Note:** This function merges passed data with existing values
    withCustomResourceStateMixin(customResourceState): { rbac+: { customResourceState+: customResourceState } },
    // Add permissions for CustomResources' apiGroups in Role/ClusterRole. Should be used in conjunction with Custom Resource State Metrics configuration
    withExtraRules(extraRules): { rbac+: { extraRules: if std.isArray(v=extraRules) then extraRules else [extraRules] } },
    // Add permissions for CustomResources' apiGroups in Role/ClusterRole. Should be used in conjunction with Custom Resource State Metrics configuration
    //
    // **Note:** This function appends passed data to existing values
    withExtraRulesMixin(extraRules): { rbac+: { extraRules+: if std.isArray(v=extraRules) then extraRules else [extraRules] } },
    // If set to false - Run without Cluteradmin privs needed - ONLY works if namespace is also set (if useExistingRole is set this name is used as ClusterRole or Role to bind to)
    //
    // Default: `true`
    withUseClusterRole(useClusterRole): { rbac+: { useClusterRole: useClusterRole } },
  },
  readinessProbe: {
    httpGet: {
      // Transforms each element using the function f.
      mapHttpHeaders(f): { readinessProbe+: { httpGet+: { httpHeaders: std.map(f, super.httpHeaders) } } },
      withHttpHeaders(httpHeaders): { readinessProbe+: { httpGet+: { httpHeaders: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } },
      // **Note:** This function appends passed data to existing values
      withHttpHeadersMixin(httpHeaders): { readinessProbe+: { httpGet+: { httpHeaders+: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } },
      // Default: `"http"`
      withScheme(scheme): { readinessProbe+: { httpGet+: { scheme: scheme } } },
    },
    // Default: `3`
    withFailureThreshold(failureThreshold): { readinessProbe+: { failureThreshold: failureThreshold } },
    withHttpGet(httpGet): { readinessProbe+: { httpGet: httpGet } },
    // **Note:** This function merges passed data with existing values
    withHttpGetMixin(httpGet): { readinessProbe+: { httpGet+: httpGet } },
    // Default: `5`
    withInitialDelaySeconds(initialDelaySeconds): { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } },
    // Default: `10`
    withPeriodSeconds(periodSeconds): { readinessProbe+: { periodSeconds: periodSeconds } },
    // Default: `1`
    withSuccessThreshold(successThreshold): { readinessProbe+: { successThreshold: successThreshold } },
    // Default: `5`
    withTimeoutSeconds(timeoutSeconds): { readinessProbe+: { timeoutSeconds: timeoutSeconds } },
  },
  securityContext: {
    seccompProfile: {
      // Default: `"RuntimeDefault"`
      withType(type): { securityContext+: { seccompProfile+: { type: type } } },
    },
    // Default: `true`
    withEnabled(enabled): { securityContext+: { enabled: enabled } },
    // Default: `65534`
    withFsGroup(fsGroup): { securityContext+: { fsGroup: fsGroup } },
    // Default: `65534`
    withRunAsGroup(runAsGroup): { securityContext+: { runAsGroup: runAsGroup } },
    // Default: `true`
    withRunAsNonRoot(runAsNonRoot): { securityContext+: { runAsNonRoot: runAsNonRoot } },
    // Default: `65534`
    withRunAsUser(runAsUser): { securityContext+: { runAsUser: runAsUser } },
    withSeccompProfile(seccompProfile): { securityContext+: { seccompProfile: seccompProfile } },
    // **Note:** This function merges passed data with existing values
    withSeccompProfileMixin(seccompProfile): { securityContext+: { seccompProfile+: seccompProfile } },
  },
  // Enable self metrics configuration for service and Service Monitor Default values for telemetry configuration can be overridden If you set telemetryNodePort, you must also set service.type to NodePort
  selfMonitor: {
    // Default: `false`
    withEnabled(enabled): { selfMonitor+: { enabled: enabled } },
  },
  service: {
    ipDualStack: {
      // Transforms each element using the function f.
      mapIpFamilies(f): { service+: { ipDualStack+: { ipFamilies: std.map(f, super.ipFamilies) } } },
      // Default: `false`
      withEnabled(enabled): { service+: { ipDualStack+: { enabled: enabled } } },
      withIpFamilies(ipFamilies): { service+: { ipDualStack+: { ipFamilies: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } } },
      // **Note:** This function appends passed data to existing values
      withIpFamiliesMixin(ipFamilies): { service+: { ipDualStack+: { ipFamilies+: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } } },
      // Default: `"PreferDualStack"`
      withIpFamilyPolicy(ipFamilyPolicy): { service+: { ipDualStack+: { ipFamilyPolicy: ipFamilyPolicy } } },
    },
    // Transforms each element using the function f.
    mapLoadBalancerSourceRanges(f): { service+: { loadBalancerSourceRanges: std.map(f, super.loadBalancerSourceRanges) } },
    withAnnotations(annotations): { service+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { service+: { annotations+: annotations } },
    // Default: `""`
    withClusterIP(clusterIP): { service+: { clusterIP: clusterIP } },
    withIpDualStack(ipDualStack): { service+: { ipDualStack: ipDualStack } },
    // **Note:** This function merges passed data with existing values
    withIpDualStackMixin(ipDualStack): { service+: { ipDualStack+: ipDualStack } },
    // Default: `""`
    withLoadBalancerIP(loadBalancerIP): { service+: { loadBalancerIP: loadBalancerIP } },
    // Only allow access to the loadBalancerIP from these IPs
    withLoadBalancerSourceRanges(loadBalancerSourceRanges): { service+: { loadBalancerSourceRanges: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } },
    // Only allow access to the loadBalancerIP from these IPs
    //
    // **Note:** This function appends passed data to existing values
    withLoadBalancerSourceRangesMixin(loadBalancerSourceRanges): { service+: { loadBalancerSourceRanges+: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } },
    // Default: `0`
    withNodePort(nodePort): { service+: { nodePort: nodePort } },
    // Default: `8080`
    withPort(port): { service+: { port: port } },
    // Default: `""`
    withTrafficDistribution(trafficDistribution): { service+: { trafficDistribution: trafficDistribution } },
    // Default to clusterIP for backward compatibility
    //
    // Default: `"ClusterIP"`
    withType(type): { service+: { type: type } },
  },
  serviceAccount: {
    // Transforms each element using the function f.
    mapImagePullSecrets(f): { serviceAccount+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } },
    // ServiceAccount annotations. Use case: AWS EKS IAM roles for service accounts
    withAnnotations(annotations): { serviceAccount+: { annotations: annotations } },
    // ServiceAccount annotations. Use case: AWS EKS IAM roles for service accounts
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { serviceAccount+: { annotations+: annotations } },
    // If false then the user will opt out of automounting API credentials.
    //
    // Default: `true`
    withAutomountServiceAccountToken(automountServiceAccountToken): { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } },
    // Specifies whether a ServiceAccount should be created, require rbac true
    //
    // Default: `true`
    withCreate(create): { serviceAccount+: { create: create } },
    // Reference to one or more secrets to be used when pulling images
    withImagePullSecrets(imagePullSecrets): { serviceAccount+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Reference to one or more secrets to be used when pulling images
    //
    // **Note:** This function appends passed data to existing values
    withImagePullSecretsMixin(imagePullSecrets): { serviceAccount+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // The name of the ServiceAccount to use. If not set and create is true, a name is generated using the fullname template
    withName(name): { serviceAccount+: { name: name } },
  },
  startupProbe: {
    httpGet: {
      // Transforms each element using the function f.
      mapHttpHeaders(f): { startupProbe+: { httpGet+: { httpHeaders: std.map(f, super.httpHeaders) } } },
      withHttpHeaders(httpHeaders): { startupProbe+: { httpGet+: { httpHeaders: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } },
      // **Note:** This function appends passed data to existing values
      withHttpHeadersMixin(httpHeaders): { startupProbe+: { httpGet+: { httpHeaders+: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } },
      // Default: `"http"`
      withScheme(scheme): { startupProbe+: { httpGet+: { scheme: scheme } } },
    },
    // Default: `false`
    withEnabled(enabled): { startupProbe+: { enabled: enabled } },
    // Default: `3`
    withFailureThreshold(failureThreshold): { startupProbe+: { failureThreshold: failureThreshold } },
    withHttpGet(httpGet): { startupProbe+: { httpGet: httpGet } },
    // **Note:** This function merges passed data with existing values
    withHttpGetMixin(httpGet): { startupProbe+: { httpGet+: httpGet } },
    // Default: `0`
    withInitialDelaySeconds(initialDelaySeconds): { startupProbe+: { initialDelaySeconds: initialDelaySeconds } },
    // Default: `10`
    withPeriodSeconds(periodSeconds): { startupProbe+: { periodSeconds: periodSeconds } },
    // Default: `1`
    withSuccessThreshold(successThreshold): { startupProbe+: { successThreshold: successThreshold } },
    // Default: `5`
    withTimeoutSeconds(timeoutSeconds): { startupProbe+: { timeoutSeconds: timeoutSeconds } },
  },
  // Enable vertical pod autoscaler support for kube-state-metrics
  verticalPodAutoscaler: {
    // Transforms each element using the function f.
    mapControlledResources(f): { verticalPodAutoscaler+: { controlledResources: std.map(f, super.controlledResources) } },
    // List of resources that the vertical pod autoscaler can control. Defaults to cpu and memory
    withControlledResources(controlledResources): { verticalPodAutoscaler+: { controlledResources: if std.isArray(v=controlledResources) then controlledResources else [controlledResources] } },
    // List of resources that the vertical pod autoscaler can control. Defaults to cpu and memory
    //
    // **Note:** This function appends passed data to existing values
    withControlledResourcesMixin(controlledResources): { verticalPodAutoscaler+: { controlledResources+: if std.isArray(v=controlledResources) then controlledResources else [controlledResources] } },
    // Default: `false`
    withEnabled(enabled): { verticalPodAutoscaler+: { enabled: enabled } },
    // Define the max allowed resources for the pod
    withMaxAllowed(maxAllowed): { verticalPodAutoscaler+: { maxAllowed: maxAllowed } },
    // Define the max allowed resources for the pod
    //
    // **Note:** This function merges passed data with existing values
    withMaxAllowedMixin(maxAllowed): { verticalPodAutoscaler+: { maxAllowed+: maxAllowed } },
    // Define the min allowed resources for the pod
    withMinAllowed(minAllowed): { verticalPodAutoscaler+: { minAllowed: minAllowed } },
    // Define the min allowed resources for the pod
    //
    // **Note:** This function merges passed data with existing values
    withMinAllowedMixin(minAllowed): { verticalPodAutoscaler+: { minAllowed+: minAllowed } },
  },
  // Affinity settings for pod assignment Can be defined as either a dict or string. String is useful for `tpl` templating.
  withAffinity(affinity): { affinity: affinity },
  // Affinity settings for pod assignment Can be defined as either a dict or string. String is useful for `tpl` templating.
  //
  // **Note:** This function merges passed data with existing values
  withAffinityMixin(affinity): { affinity+: affinity },
  // Annotations to be added to the deployment/statefulset
  withAnnotations(annotations): { annotations: annotations },
  // Annotations to be added to the deployment/statefulset
  //
  // **Note:** This function merges passed data with existing values
  withAnnotationsMixin(annotations): { annotations+: annotations },
  // Enable kube-state-metrics native request authn/authz on the metrics endpoints via the `--auth-filter` flag, as an alternative to running kube-rbac-proxy. When enabled, the `create` permissions on `tokenreviews` and `subjectaccessreviews` required by the filter are added to the (Cluster)Role automatically. Scrapers must authenticate; see the chart README and the kube-state-metrics docs on protecting metrics endpoints.
  withAuthFilter(authFilter): { authFilter: authFilter },
  // Enable kube-state-metrics native request authn/authz on the metrics endpoints via the `--auth-filter` flag, as an alternative to running kube-rbac-proxy. When enabled, the `create` permissions on `tokenreviews` and `subjectaccessreviews` required by the filter are added to the (Cluster)Role automatically. Scrapers must authenticate; see the chart README and the kube-state-metrics docs on protecting metrics endpoints.
  //
  // **Note:** This function merges passed data with existing values
  withAuthFilterMixin(authFilter): { authFilter+: authFilter },
  // If false then the user will opt out of automounting API credentials. kube-state-metrics still needs credentials to reach the API server: supply them with kubeconfig.enabled below, or mount a projected serviceAccountToken volume at /var/run/secrets/kubernetes.io/serviceaccount yourself.
  //
  // Default: `true`
  withAutomountServiceAccountToken(automountServiceAccountToken): { automountServiceAccountToken: automountServiceAccountToken },
  // If set to true, this will deploy kube-state-metrics as a StatefulSet and the data will be automatically sharded across <.Values.replicas> pods using the built-in autodiscovery feature: https://github.com/kubernetes/kube-state-metrics#automated-sharding This is an experimental feature and there are no stability guarantees.
  withAutosharding(autosharding): { autosharding: autosharding },
  // If set to true, this will deploy kube-state-metrics as a StatefulSet and the data will be automatically sharded across <.Values.replicas> pods using the built-in autodiscovery feature: https://github.com/kubernetes/kube-state-metrics#automated-sharding This is an experimental feature and there are no stability guarantees.
  //
  // **Note:** This function merges passed data with existing values
  withAutoshardingMixin(autosharding): { autosharding+: autosharding },
  // Collectors enabled by default. Comment out entries to disable them. Additional opt-in collectors are listed below.
  withCollectors(collectors): { collectors: if std.isArray(v=collectors) then collectors else [collectors] },
  // collectorsExclude / collectorsExtra tweak the default `collectors` list above without redefining it. Both operate on `.Values.collectors` (not on KSM's built-in defaults): with `collectors: []` there is nothing to layer onto and `collectorsExtra` becomes the entire --resources list. collectorsExclude removes entries from the list:
  withCollectorsExclude(collectorsExclude): { collectorsExclude: if std.isArray(v=collectorsExclude) then collectorsExclude else [collectorsExclude] },
  // collectorsExclude / collectorsExtra tweak the default `collectors` list above without redefining it. Both operate on `.Values.collectors` (not on KSM's built-in defaults): with `collectors: []` there is nothing to layer onto and `collectorsExtra` becomes the entire --resources list. collectorsExclude removes entries from the list:
  //
  // **Note:** This function appends passed data to existing values
  withCollectorsExcludeMixin(collectorsExclude): { collectorsExclude+: if std.isArray(v=collectorsExclude) then collectorsExclude else [collectorsExclude] },
  // collectorsExtra appends entries after exclusion (deduplicated):
  withCollectorsExtra(collectorsExtra): { collectorsExtra: if std.isArray(v=collectorsExtra) then collectorsExtra else [collectorsExtra] },
  // collectorsExtra appends entries after exclusion (deduplicated):
  //
  // **Note:** This function appends passed data to existing values
  withCollectorsExtraMixin(collectorsExtra): { collectorsExtra+: if std.isArray(v=collectorsExtra) then collectorsExtra else [collectorsExtra] },
  // Collectors enabled by default. Comment out entries to disable them. Additional opt-in collectors are listed below.
  //
  // **Note:** This function appends passed data to existing values
  withCollectorsMixin(collectors): { collectors+: if std.isArray(v=collectors) then collectors else [collectors] },
  // Specify security settings for a Container Allows overrides and additional options compared to (Pod) securityContext
  withContainerSecurityContext(containerSecurityContext): { containerSecurityContext: containerSecurityContext },
  // Specify security settings for a Container Allows overrides and additional options compared to (Pod) securityContext
  //
  // **Note:** This function merges passed data with existing values
  withContainerSecurityContextMixin(containerSecurityContext): { containerSecurityContext+: containerSecurityContext },
  // Containers allows injecting additional containers.
  withContainers(containers): { containers: if std.isArray(v=containers) then containers else [containers] },
  // Containers allows injecting additional containers.
  //
  // **Note:** This function appends passed data to existing values
  withContainersMixin(containers): { containers+: if std.isArray(v=containers) then containers else [containers] },
  // Additional labels to add to all resources
  withCustomLabels(customLabels): { customLabels: customLabels },
  // Additional labels to add to all resources
  //
  // **Note:** This function merges passed data with existing values
  withCustomLabelsMixin(customLabels): { customLabels+: customLabels },
  // Enabling support for customResourceState, will create a configMap including your config that will be read from kube-state-metrics
  withCustomResourceState(customResourceState): { customResourceState: customResourceState },
  // Enabling support for customResourceState, will create a configMap including your config that will be read from kube-state-metrics
  //
  // **Note:** This function merges passed data with existing values
  withCustomResourceStateMixin(customResourceState): { customResourceState+: customResourceState },
  // dnsConfig allows setting up specific DNS configuration for the pod
  withDnsConfig(dnsConfig): { dnsConfig: dnsConfig },
  // dnsConfig allows setting up specific DNS configuration for the pod
  //
  // **Note:** This function merges passed data with existing values
  withDnsConfigMixin(dnsConfig): { dnsConfig+: dnsConfig },
  // dnsPolicy allows to change the default DNS configuration for the pod
  //
  // Default: `"ClusterFirst"`
  withDnsPolicy(dnsPolicy): { dnsPolicy: dnsPolicy },
  // Gzip responses to scrapes that accept the encoding.
  //
  // Default: `false`
  withEnableGzipEncoding(enableGzipEncoding): { enableGzipEncoding: enableGzipEncoding },
  // Additional Environment variables
  withEnv(env): { env: if std.isArray(v=env) then env else [env] },
  // Additional Environment variables
  //
  // **Note:** This function appends passed data to existing values
  withEnvMixin(env): { env+: if std.isArray(v=env) then env else [env] },
  // List of additional cli arguments to configure kube-state-metrics for example: --log_file, --auto-gomemlimit, etc. all the possible args can be found here: https://github.com/kubernetes/kube-state-metrics/blob/main/docs/developer/cli-arguments.md
  withExtraArgs(extraArgs): { extraArgs: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] },
  // List of additional cli arguments to configure kube-state-metrics for example: --log_file, --auto-gomemlimit, etc. all the possible args can be found here: https://github.com/kubernetes/kube-state-metrics/blob/main/docs/developer/cli-arguments.md
  //
  // **Note:** This function appends passed data to existing values
  withExtraArgsMixin(extraArgs): { extraArgs+: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] },
  // Extra manifests to deploy as an array
  withExtraManifests(extraManifests): { extraManifests: if std.isArray(v=extraManifests) then extraManifests else [extraManifests] },
  // Extra manifests to deploy as an array
  //
  // **Note:** This function appends passed data to existing values
  withExtraManifestsMixin(extraManifests): { extraManifests+: if std.isArray(v=extraManifests) then extraManifests else [extraManifests] },
  // Provide a name to substitute for the full names of resources.
  //
  // Default: `""`
  withFullnameOverride(fullnameOverride): { fullnameOverride: fullnameOverride },
  withGlobal(global): { global: global },
  // **Note:** This function merges passed data with existing values
  withGlobalMixin(global): { global+: global },
  // Default: `false`
  withHostNetwork(hostNetwork): { hostNetwork: hostNetwork },
  // Use the host's user namespace for deployment.
  withHostUsers(hostUsers): { hostUsers: hostUsers },
  withImage(image): { image: image },
  // **Note:** This function merges passed data with existing values
  withImageMixin(image): { image+: image },
  withImagePullSecrets(imagePullSecrets): { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] },
  // **Note:** This function appends passed data to existing values
  withImagePullSecretsMixin(imagePullSecrets): { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] },
  // InitContainers allows injecting additional initContainers.
  withInitContainers(initContainers): { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] },
  // InitContainers allows injecting additional initContainers.
  //
  // **Note:** This function appends passed data to existing values
  withInitContainersMixin(initContainers): { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] },
  // Configure kube-rbac-proxy. When enabled, creates one kube-rbac-proxy container per HTTP endpoint (metrics and telemetry). The telemetry one is created even with selfMonitor disabled, as the readiness probe needs it; selfMonitor only exposes it on the service. The requests are served through the same service but requests are then HTTPS.
  withKubeRBACProxy(kubeRBACProxy): { kubeRBACProxy: kubeRBACProxy },
  // Configure kube-rbac-proxy. When enabled, creates one kube-rbac-proxy container per HTTP endpoint (metrics and telemetry). The telemetry one is created even with selfMonitor disabled, as the readiness probe needs it; selfMonitor only exposes it on the service. The requests are served through the same service but requests are then HTTPS.
  //
  // **Note:** This function merges passed data with existing values
  withKubeRBACProxyMixin(kubeRBACProxy): { kubeRBACProxy+: kubeRBACProxy },
  // Enabling kubeconfig will pass the --kubeconfig argument to the container
  withKubeconfig(kubeconfig): { kubeconfig: kubeconfig },
  // Enabling kubeconfig will pass the --kubeconfig argument to the container
  //
  // **Note:** This function merges passed data with existing values
  withKubeconfigMixin(kubeconfig): { kubeconfig+: kubeconfig },
  // Labels to be added to the deployment/statefulset
  withLabels(labels): { labels: labels },
  // Labels to be added to the deployment/statefulset
  //
  // **Note:** This function merges passed data with existing values
  withLabelsMixin(labels): { labels+: labels },
  withLivenessProbe(livenessProbe): { livenessProbe: livenessProbe },
  // **Note:** This function merges passed data with existing values
  withLivenessProbeMixin(livenessProbe): { livenessProbe+: livenessProbe },
  // Comma-separated list of metrics to be exposed. This list comprises of exact metric names and/or regex patterns. The allowlist and denylist are mutually exclusive.
  withMetricAllowlist(metricAllowlist): { metricAllowlist: if std.isArray(v=metricAllowlist) then metricAllowlist else [metricAllowlist] },
  // Comma-separated list of metrics to be exposed. This list comprises of exact metric names and/or regex patterns. The allowlist and denylist are mutually exclusive.
  //
  // **Note:** This function appends passed data to existing values
  withMetricAllowlistMixin(metricAllowlist): { metricAllowlist+: if std.isArray(v=metricAllowlist) then metricAllowlist else [metricAllowlist] },
  // Comma-separated list of Kubernetes annotations keys that will be used in the resource' labels metric. By default the metric contains only name and namespace labels. To include additional annotations provide a list of resource names in their plural form and Kubernetes annotation keys you would like to allow for them (Example: '=namespaces=[kubernetes.io/team,...],pods=[kubernetes.io/team],...)'. A single '*' can be provided per resource instead to allow any annotations, but that has severe performance implications (Example: '=pods=[*]').
  withMetricAnnotationsAllowList(metricAnnotationsAllowList): { metricAnnotationsAllowList: if std.isArray(v=metricAnnotationsAllowList) then metricAnnotationsAllowList else [metricAnnotationsAllowList] },
  // Comma-separated list of Kubernetes annotations keys that will be used in the resource' labels metric. By default the metric contains only name and namespace labels. To include additional annotations provide a list of resource names in their plural form and Kubernetes annotation keys you would like to allow for them (Example: '=namespaces=[kubernetes.io/team,...],pods=[kubernetes.io/team],...)'. A single '*' can be provided per resource instead to allow any annotations, but that has severe performance implications (Example: '=pods=[*]').
  //
  // **Note:** This function appends passed data to existing values
  withMetricAnnotationsAllowListMixin(metricAnnotationsAllowList): { metricAnnotationsAllowList+: if std.isArray(v=metricAnnotationsAllowList) then metricAnnotationsAllowList else [metricAnnotationsAllowList] },
  // Comma-separated list of metrics not to be enabled. This list comprises of exact metric names and/or regex patterns. The allowlist and denylist are mutually exclusive.
  withMetricDenylist(metricDenylist): { metricDenylist: if std.isArray(v=metricDenylist) then metricDenylist else [metricDenylist] },
  // Comma-separated list of metrics not to be enabled. This list comprises of exact metric names and/or regex patterns. The allowlist and denylist are mutually exclusive.
  //
  // **Note:** This function appends passed data to existing values
  withMetricDenylistMixin(metricDenylist): { metricDenylist+: if std.isArray(v=metricDenylist) then metricDenylist else [metricDenylist] },
  // Comma-separated list of additional Kubernetes label keys that will be used in the resource's labels metric. By default the metric contains only name and namespace labels. To include additional labels, provide a list of resource names in their plural form and Kubernetes label keys you would like to allow for them (Example: '=namespaces=[k8s-label-1,k8s-label-n,...],pods=[app],...)'. A single '*' can be provided per resource instead to allow any labels, but that has severe performance implications (Example: '=pods=[*]').
  withMetricLabelsAllowlist(metricLabelsAllowlist): { metricLabelsAllowlist: if std.isArray(v=metricLabelsAllowlist) then metricLabelsAllowlist else [metricLabelsAllowlist] },
  // Comma-separated list of additional Kubernetes label keys that will be used in the resource's labels metric. By default the metric contains only name and namespace labels. To include additional labels, provide a list of resource names in their plural form and Kubernetes label keys you would like to allow for them (Example: '=namespaces=[k8s-label-1,k8s-label-n,...],pods=[app],...)'. A single '*' can be provided per resource instead to allow any labels, but that has severe performance implications (Example: '=pods=[*]').
  //
  // **Note:** This function appends passed data to existing values
  withMetricLabelsAllowlistMixin(metricLabelsAllowlist): { metricLabelsAllowlist+: if std.isArray(v=metricLabelsAllowlist) then metricLabelsAllowlist else [metricLabelsAllowlist] },
  // Comma-separated list of metrics which are opt-in and not enabled by default. This is applied in addition to the allowlist and denylist above.
  withMetricOptInList(metricOptInList): { metricOptInList: if std.isArray(v=metricOptInList) then metricOptInList else [metricOptInList] },
  // Comma-separated list of metrics which are opt-in and not enabled by default. This is applied in addition to the allowlist and denylist above.
  //
  // **Note:** This function appends passed data to existing values
  withMetricOptInListMixin(metricOptInList): { metricOptInList+: if std.isArray(v=metricOptInList) then metricOptInList else [metricOptInList] },
  // Provide a name in place of kube-state-metrics for `app.kubernetes.io/name` labels.
  //
  // Default: `""`
  withNameOverride(nameOverride): { nameOverride: nameOverride },
  // Default: `""`
  withNamespaceOverride(namespaceOverride): { namespaceOverride: namespaceOverride },
  // Comma-separated list(string) or yaml list of namespaces to be enabled for collecting resources. By default all namespaces are collected.
  //
  // Default: `""`
  withNamespaces(namespaces): { namespaces: namespaces },
  // Comma-separated list of namespaces not to be enabled. If namespaces and namespaces-denylist are both set, only namespaces that are excluded in namespaces-denylist will be used.
  //
  // Default: `""`
  withNamespacesDenylist(namespacesDenylist): { namespacesDenylist: namespacesDenylist },
  // Configure network policy for kube-state-metrics
  withNetworkPolicy(networkPolicy): { networkPolicy: networkPolicy },
  // Configure network policy for kube-state-metrics
  //
  // **Note:** This function merges passed data with existing values
  withNetworkPolicyMixin(networkPolicy): { networkPolicy+: networkPolicy },
  // Node labels for pod assignment
  withNodeSelector(nodeSelector): { nodeSelector: nodeSelector },
  // Node labels for pod assignment
  //
  // **Note:** This function merges passed data with existing values
  withNodeSelectorMixin(nodeSelector): { nodeSelector+: nodeSelector },
  // Annotations to be added to the pod
  withPodAnnotations(podAnnotations): { podAnnotations: podAnnotations },
  // Annotations to be added to the pod
  //
  // **Note:** This function merges passed data with existing values
  withPodAnnotationsMixin(podAnnotations): { podAnnotations+: podAnnotations },
  withPodDisruptionBudget(podDisruptionBudget): { podDisruptionBudget: podDisruptionBudget },
  // **Note:** This function merges passed data with existing values
  withPodDisruptionBudgetMixin(podDisruptionBudget): { podDisruptionBudget+: podDisruptionBudget },
  // Labels to be added to the pod
  withPodLabels(podLabels): { podLabels: podLabels },
  // Labels to be added to the pod
  //
  // **Note:** This function merges passed data with existing values
  withPodLabelsMixin(podLabels): { podLabels+: podLabels },
  withPrometheus(prometheus): { prometheus: prometheus },
  // **Note:** This function merges passed data with existing values
  withPrometheusMixin(prometheus): { prometheus+: prometheus },
  // Default values for kube-state-metrics.
  //
  // Default: `true`
  withPrometheusScrape(prometheusScrape): { prometheusScrape: prometheusScrape },
  withRbac(rbac): { rbac: rbac },
  // **Note:** This function merges passed data with existing values
  withRbacMixin(rbac): { rbac+: rbac },
  withReadinessProbe(readinessProbe): { readinessProbe: readinessProbe },
  // **Note:** This function merges passed data with existing values
  withReadinessProbeMixin(readinessProbe): { readinessProbe+: readinessProbe },
  // set to true to add the release label so scraping of the servicemonitor with kube-prometheus-stack works out of the box
  //
  // Default: `false`
  withReleaseLabel(releaseLabel): { releaseLabel: releaseLabel },
  // Enable only the release namespace for collecting resources. By default all namespaces are collected. If releaseNamespace and namespaces are both set a merged list will be collected.
  //
  // Default: `false`
  withReleaseNamespace(releaseNamespace): { releaseNamespace: releaseNamespace },
  // Default: `1`
  withReplicas(replicas): { replicas: replicas },
  withResources(resources): { resources: resources },
  // **Note:** This function merges passed data with existing values
  withResourcesMixin(resources): { resources+: resources },
  // Number of old history to retain to allow rollback Default Kubernetes value is set to 10
  //
  // Default: `10`
  withRevisionHistoryLimit(revisionHistoryLimit): { revisionHistoryLimit: revisionHistoryLimit },
  withSecurityContext(securityContext): { securityContext: securityContext },
  // **Note:** This function merges passed data with existing values
  withSecurityContextMixin(securityContext): { securityContext+: securityContext },
  // Override selector labels
  withSelectorOverride(selectorOverride): { selectorOverride: selectorOverride },
  // Override selector labels
  //
  // **Note:** This function merges passed data with existing values
  withSelectorOverrideMixin(selectorOverride): { selectorOverride+: selectorOverride },
  // Enable self metrics configuration for service and Service Monitor Default values for telemetry configuration can be overridden If you set telemetryNodePort, you must also set service.type to NodePort
  withSelfMonitor(selfMonitor): { selfMonitor: selfMonitor },
  // Enable self metrics configuration for service and Service Monitor Default values for telemetry configuration can be overridden If you set telemetryNodePort, you must also set service.type to NodePort
  //
  // **Note:** This function merges passed data with existing values
  withSelfMonitorMixin(selfMonitor): { selfMonitor+: selfMonitor },
  withService(service): { service: service },
  withServiceAccount(serviceAccount): { serviceAccount: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceAccountMixin(serviceAccount): { serviceAccount+: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceMixin(service): { service+: service },
  withStartupProbe(startupProbe): { startupProbe: startupProbe },
  // **Note:** This function merges passed data with existing values
  withStartupProbeMixin(startupProbe): { startupProbe+: startupProbe },
  // Tolerations for pod assignment
  withTolerations(tolerations): { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // Tolerations for pod assignment
  //
  // **Note:** This function appends passed data to existing values
  withTolerationsMixin(tolerations): { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // Topology spread constraints for pod assignment
  withTopologySpreadConstraints(topologySpreadConstraints): { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] },
  // Topology spread constraints for pod assignment
  //
  // **Note:** This function appends passed data to existing values
  withTopologySpreadConstraintsMixin(topologySpreadConstraints): { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] },
  // Only collect pods that are not assigned to a node yet. This applies a spec.nodeName= field selector to every enabled collector, so it belongs in a dedicated release with collectors set to [pods]. On a default install it drops the metrics of all scheduled pods. Experimental.
  //
  // Default: `false`
  withTrackUnscheduledPods(trackUnscheduledPods): { trackUnscheduledPods: trackUnscheduledPods },
  // Enable vertical pod autoscaler support for kube-state-metrics
  withVerticalPodAutoscaler(verticalPodAutoscaler): { verticalPodAutoscaler: verticalPodAutoscaler },
  // Enable vertical pod autoscaler support for kube-state-metrics
  //
  // **Note:** This function merges passed data with existing values
  withVerticalPodAutoscalerMixin(verticalPodAutoscaler): { verticalPodAutoscaler+: verticalPodAutoscaler },
  // volumeMounts are used to add custom volume mounts to deployment. See example below
  withVolumeMounts(volumeMounts): { volumeMounts: if std.isArray(v=volumeMounts) then volumeMounts else [volumeMounts] },
  // volumeMounts are used to add custom volume mounts to deployment. See example below
  //
  // **Note:** This function appends passed data to existing values
  withVolumeMountsMixin(volumeMounts): { volumeMounts+: if std.isArray(v=volumeMounts) then volumeMounts else [volumeMounts] },
  // volumes are used to add custom volumes to deployment See example below
  withVolumes(volumes): { volumes: if std.isArray(v=volumes) then volumes else [volumes] },
  // volumes are used to add custom volumes to deployment See example below
  //
  // **Note:** This function appends passed data to existing values
  withVolumesMixin(volumes): { volumes+: if std.isArray(v=volumes) then volumes else [volumes] },
}
