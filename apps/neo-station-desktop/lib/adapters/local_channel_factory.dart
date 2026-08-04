import 'dart:io';

import 'package:grpc/grpc.dart';

import '../domain/models.dart';

abstract interface class LocalChannelFactory {
  Future<ClientChannel> connect();
}

final class MacOsUnixDomainSocketChannelFactory implements LocalChannelFactory {
  const MacOsUnixDomainSocketChannelFactory(this.endpoint);

  final String endpoint;

  @override
  Future<ClientChannel> connect() async {
    if (!endpoint.startsWith('/')) {
      throw const AdapterException(
        'IPC_PROTOCOL_MISMATCH',
        'macOS Local Access endpoint must be an absolute Unix domain socket.',
      );
    }
    return ClientChannel(
      InternetAddress(endpoint, type: InternetAddressType.unix),
      port: 0,
      options: const ChannelOptions(credentials: ChannelCredentials.insecure()),
    );
  }
}

typedef NamedPipeChannelConnector =
    Future<ClientChannel> Function(String endpoint);

final class WindowsNamedPipeChannelFactory implements LocalChannelFactory {
  const WindowsNamedPipeChannelFactory({
    required this.endpoint,
    required this.connector,
  });

  final String endpoint;
  final NamedPipeChannelConnector connector;

  @override
  Future<ClientChannel> connect() {
    if (!endpoint.startsWith(r'\\.\pipe\')) {
      throw const AdapterException(
        'IPC_PROTOCOL_MISMATCH',
        'Windows Local Access endpoint must be a named pipe.',
      );
    }
    return connector(endpoint);
  }
}

final class PlatformLocalChannelFactory implements LocalChannelFactory {
  const PlatformLocalChannelFactory({
    required this.macosEndpoint,
    this.windowsEndpoint,
    this.windowsConnector,
  });

  final String macosEndpoint;
  final String? windowsEndpoint;
  final NamedPipeChannelConnector? windowsConnector;

  @override
  Future<ClientChannel> connect() {
    if (Platform.isMacOS) {
      return MacOsUnixDomainSocketChannelFactory(macosEndpoint).connect();
    }
    if (Platform.isWindows) {
      final endpoint = windowsEndpoint;
      final connector = windowsConnector;
      if (endpoint == null || connector == null) {
        throw const AdapterException(
          'IPC_PROTOCOL_MISMATCH',
          'The signed Windows named-pipe channel adapter is not configured.',
        );
      }
      return WindowsNamedPipeChannelFactory(
        endpoint: endpoint,
        connector: connector,
      ).connect();
    }
    throw const AdapterException(
      'IPC_PROTOCOL_MISMATCH',
      'Local Access has no TCP fallback and supports only macOS and Windows.',
    );
  }
}
