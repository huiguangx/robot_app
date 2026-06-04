import 'grpc_service.dart';

/// Resolved gRPC endpoint plus the source it came from. The source is shown in
/// the debug settings page so you can see *why* you ended up connected to that
/// IP — useful when override and mDNS disagree.
class ResolvedEndpoint {
  final String host;
  final int port;
  final EndpointSource source;
  const ResolvedEndpoint({
    required this.host,
    required this.port,
    required this.source,
  });
}

enum EndpointSource {
  /// Manually entered in the debug settings page (highest priority).
  override,

  /// Discovered via mDNS (`_biped-robot-mdns._tcp.local.`).
  mdns,

  /// Baked in via `--dart-define=ROBOT_HOST=...` at build time.
  dartDefine,

  /// Hard-coded fallback (`localhost:50051`).
  fallback,
}

/// Picks the gRPC endpoint to connect to at startup, in priority order:
///
///   1. `override`     — last manually-entered host:port (debug settings).
///   2. `mdns`         — first robot answering `_biped-robot-mdns._tcp.local.`
///                       (left as a no-op for now; will be wired to a real
///                       mDNS scanner once the backend's TXT record schema is
///                       finalized — see comment on [discoverViaMdns]).
///   3. `dartDefine`   — `--dart-define=ROBOT_HOST=...` baked at build.
///   4. `fallback`     — `localhost:50051`.
///
/// Multi-robot UX (when mDNS lights up): the resolver returns the first hit at
/// startup so the app comes up fast; the full discovered list is exposed via
/// [discoverViaMdns] for a "pick a robot" UI to consume.
class EndpointResolver {
  /// Default endpoint baked at build via `--dart-define`.
  static const _defaultHost =
      String.fromEnvironment('ROBOT_HOST', defaultValue: 'localhost');
  static const _defaultPort =
      int.fromEnvironment('ROBOT_PORT', defaultValue: 50051);

  /// Whether a `--dart-define=ROBOT_HOST=...` was supplied at build time.
  static bool get _hasDartDefineHost => _defaultHost != 'localhost';

  /// Resolve the endpoint to connect to right now.
  ///
  /// [enableMdns] gates the mDNS step. Off by default — flip to true once the
  /// backend's mDNS TXT records (currently test data, see backend
  /// `mdns_util.cpp`) settle on a schema we can rely on.
  static Future<ResolvedEndpoint> resolve({bool enableMdns = false}) async {
    // 1) override
    final override = await GrpcService.readOverride();
    if (override != null) {
      return ResolvedEndpoint(
        host: override.host,
        port: override.port,
        source: EndpointSource.override,
      );
    }

    // 2) mdns (gated)
    if (enableMdns) {
      final hits = await discoverViaMdns(timeout: const Duration(seconds: 2));
      if (hits.isNotEmpty) {
        final first = hits.first;
        return ResolvedEndpoint(
          host: first.host,
          port: first.port,
          source: EndpointSource.mdns,
        );
      }
    }

    // 3) dart-define
    if (_hasDartDefineHost) {
      return const ResolvedEndpoint(
        host: _defaultHost,
        port: _defaultPort,
        source: EndpointSource.dartDefine,
      );
    }

    // 4) fallback
    return const ResolvedEndpoint(
      host: 'localhost',
      port: 50051,
      source: EndpointSource.fallback,
    );
  }

  /// Stub for the mDNS scanner. The backend advertises
  /// `_biped-robot-mdns._tcp.local.` (see backend `src/main.cpp`) on port
  /// 50051 by default; each robot is one service instance with hostname,
  /// A/AAAA records and two TXT records.
  ///
  /// Implementation deferred until the TXT schema is locked. When wired, this
  /// should use `package:multicast_dns` (Google-maintained) and respect the
  /// platform quirks: iOS needs `NSBonjourServices` in Info.plist; Android 14+
  /// needs `CHANGE_WIFI_MULTICAST_STATE`.
  static Future<List<DiscoveredRobot>> discoverViaMdns({
    Duration timeout = const Duration(seconds: 3),
  }) async {
    // TODO(mdns): implement using package:multicast_dns once backend TXT
    // records are finalized.
    return const [];
  }
}

/// One robot returned by mDNS discovery. The list is what the "pick a robot"
/// UI binds to.
class DiscoveredRobot {
  final String name; // service instance name (e.g. "robot-001")
  final String host; // resolved IPv4/IPv6
  final int port;
  final Map<String, String> txt; // TXT record key/value (SN, model, etc.)
  const DiscoveredRobot({
    required this.name,
    required this.host,
    required this.port,
    this.txt = const {},
  });
}
