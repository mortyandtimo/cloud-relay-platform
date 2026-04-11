Cloud Relay Publisher Windows Artifacts

Expected outputs:
- CloudRelayPublisherPortable.zip
- CloudRelayPublisherSetup-x64.exe
- CloudRelayPublisherSetup-x64.msi

Payload contents:
- CloudRelayPublisher.exe: Tauri desktop shell
- runtime/client-agent.exe: embedded reverse tunnel runtime
- desktop-config.json: sample config for local relay endpoint selection

Packaging notes:
- Tauri 2 host is the primary desktop shell
- MSI is the preferred installer output
- portable zip remains a required fallback
- EXE installer is produced when the NSIS path is available; otherwise the MSI and portable zip remain the authoritative deliverables
