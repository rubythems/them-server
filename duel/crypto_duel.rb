# frozen_string_literal: true

require "them/server/crypto"

setup do
  @payload = "gem-metadata-payload-" * 64
  @digest = Them::Server::Crypto.sha256_hex(@payload)
  @signature = Them::Server::Crypto.sign_bytes(@payload)
  @public_key = Them::Server::Crypto.public_key_b64
  @signed_at = 1_733_270_400
end

duel "crypto: sha256_hex + canonical_request_string" do
  digest = Them::Server::Crypto.sha256_hex(@payload)
  Them::Server::Crypto.canonical_request_string(
    method: "POST",
    path: "/api/v1/federation/sync",
    signed_at: @signed_at,
    body_digest: digest
  )
end

duel "crypto: Ed25519 sign_bytes and verify_signature" do
  sig = Them::Server::Crypto.sign_bytes(@payload)
  Them::Server::Crypto.verify_signature(@payload, sig, public_key_b64: @public_key)
end
