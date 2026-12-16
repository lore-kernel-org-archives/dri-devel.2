Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01298606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:45:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RRK6AYE/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3CE221125B5;
	Wed, 16 Dec 2026 08:45:38 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E917011259C
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:45:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797410724;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=o7k6p9S3JSFZW6TcEtnRlLmVg/QkLw8caVuuMKc1QiI=;
 b=RRK6AYE/pIJxxLZUbpEAot3shkNqsRZNIokWPo9shRzg3cXgbwKkkj7EWZ4ftSDKrkcvQ2
 f44HjCyzsnu0Ce54TMpH3Gv3N5vjW/58w/Ala7obxEOEbYAR8W8toc+FSHEkyai5YehSv+
 qoU+kD74z2Tt25+61hC4QxE21HCUYyU=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-224-b3sZR-3VOqCk0ERXhBAC_g-1; Wed,
 16 Dec 2026 08:45:18 +0000
X-MC-Unique: b3sZR-3VOqCk0ERXhBAC_g-1
X-Mimecast-MFC-AGG-ID: b3sZR-3VOqCk0ERXhBAC_g_1797410715
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 74D9F180044F; Wed, 16 Dec 2026 08:45:15 +0000 (UTC)
Received: from aesteve-thinkpadp1gen8.rmtes.csb
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id C0E35180034C; Wed, 16 Dec 2026 08:45:09 +0000 (UTC)
From: Albert Esteve <aesteve@redhat.com>
Date: Wed, 16 Dec 2026 09:44:25 +0100
Subject: [PATCH 7/7] rust: drm: add KUnit tests for bridge
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261216-drm_bridge_bindings-v1-7-6d6239c260c0@redhat.com>
References: <20261216-drm_bridge_bindings-v1-0-6d6239c260c0@redhat.com>
In-Reply-To: <20261216-drm_bridge_bindings-v1-0-6d6239c260c0@redhat.com>
To: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Igor Korotin <igor.korotin@linux.dev>
Cc: rust-for-linux@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 Albert Esteve <aesteve@redhat.com>, mripard@kernel.org, 
 luca.ceresoli@bootlin.com
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797410662; l=6231;
 i=aesteve@redhat.com; s=20260827; h=from:subject:message-id;
 bh=V+pGEb5xKdmWWRSHv9iiPZkayb8a8HNcZb9ocEiqOKA=;
 b=aaY6vhFuyPwtlKHKemQC5jokLgMfjmMh5KN3g7OdjXNLOThuH+aF6rFVd+jXWpA6FaNca/YcX
 fh+6qid/onCAG7tDGA3QWF/9RkrDV/FKQ978LMbmiO10ZIZgbEvc92+
X-Developer-Key: i=aesteve@redhat.com; a=ed25519;
 pk=zI2RBeZgocwYm3AkJW4CtjoJnKoDZrfBl1xe5Ed6h+U=
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
X-Mimecast-MFC-PROC-ID: 91mvWyoWVyg-H3j5Wmgdre3Gz_KXVEpTpTzJuqNcxpw_1797410715
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a test module to verify basic data type conversions,
layout and ops derivation. The tests cover:

- ConnectorType, ConnectorStatus and ModeStatus: TryFrom conversion
  for valid values and also out-of-range invalid inputs.
- BridgeContainer: layout invariants (offset, alignment, size) on
  which Bridge::new relies on for memory access.
- ops_flags: the derivation of drm_bridge->ops from the hooks a
  BridgeFuncs implementation provides, using dummy implementations
  with and without hooks to check that exactly the expected
  operation flags are set.

Tests are gated on CONFIG_RUST_DRM_BRIDGE_KUNIT_TEST.

Signed-off-by: Albert Esteve <aesteve@redhat.com>
---
 rust/kernel/Kconfig.test  |  10 ++++
 rust/kernel/drm/bridge.rs | 144 ++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 154 insertions(+)

diff --git a/rust/kernel/Kconfig.test b/rust/kernel/Kconfig.test
index 3bf4194f28c7..70a26ec44e56 100644
--- a/rust/kernel/Kconfig.test
+++ b/rust/kernel/Kconfig.test
@@ -104,4 +104,14 @@ config RUST_TIME_KUNIT_TEST
 
 	  If unsure, say N.
 
+config RUST_DRM_BRIDGE_KUNIT_TEST
+	bool "KUnit tests for Rust bridge API" if !KUNIT_ALL_TESTS
+	default KUNIT_ALL_TESTS
+	help
+	  This option enables KUnit tests for the Rust bridge API.
+	  These are only for development and testing, not for regular
+	  kernel use cases.
+
+	  If unsure, say N.
+
 endif
diff --git a/rust/kernel/drm/bridge.rs b/rust/kernel/drm/bridge.rs
index 00b7e54b55bd..864c9319ba72 100644
--- a/rust/kernel/drm/bridge.rs
+++ b/rust/kernel/drm/bridge.rs
@@ -1118,3 +1118,147 @@ fn drop(&mut self) {
         unsafe { bindings::drm_bridge_remove(self.0.as_raw()) };
     }
 }
+
+#[cfg(CONFIG_RUST_DRM_BRIDGE_KUNIT_TEST)]
+#[macros::kunit_tests(rust_kernel_drm_bridge)]
+mod tests {
+    use super::*;
+    use core::mem::{align_of, offset_of, size_of, ManuallyDrop, MaybeUninit};
+
+    struct TestData {
+        _ptr: *const u8,
+        _byte: u8,
+    }
+
+    #[test]
+    fn bridge_container_layout() {
+        assert_eq!(offset_of!(BridgeContainer<TestData>, data), 0);
+
+        assert_eq!(size_of::<ManuallyDrop<TestData>>(), size_of::<TestData>());
+
+        let bridge_offset = offset_of!(BridgeContainer<TestData>, bridge);
+        assert_eq!(
+            bridge_offset % align_of::<MaybeUninit<bindings::drm_bridge>>(),
+            0
+        );
+
+        assert!(
+            size_of::<BridgeContainer<TestData>>()
+                >= bridge_offset + size_of::<bindings::drm_bridge>()
+        );
+    }
+
+    #[test]
+    fn connector_type() {
+        // Test valid values.
+        assert!(matches!(
+            ConnectorType::try_from(0),
+            Ok(ConnectorType::Unknown)
+        ));
+        assert!(matches!(
+            ConnectorType::try_from(10),
+            Ok(ConnectorType::DisplayPort)
+        ));
+        assert!(matches!(
+            ConnectorType::try_from(14),
+            Ok(ConnectorType::eDP)
+        ));
+        assert!(matches!(
+            ConnectorType::try_from(16),
+            Ok(ConnectorType::DSI)
+        ));
+        assert!(matches!(
+            ConnectorType::try_from(20),
+            Ok(ConnectorType::USB)
+        ));
+
+        // Test invalid values.
+        assert!(ConnectorType::try_from(21).is_err());
+    }
+
+    #[test]
+    fn connector_status() {
+        // Test valid values.
+        assert!(matches!(
+            ConnectorStatus::try_from(1),
+            Ok(ConnectorStatus::Connected)
+        ));
+        assert!(matches!(
+            ConnectorStatus::try_from(2),
+            Ok(ConnectorStatus::Disconnected)
+        ));
+        assert!(matches!(
+            ConnectorStatus::try_from(3),
+            Ok(ConnectorStatus::Unknown)
+        ));
+
+        // Test invalid values.
+        assert!(ConnectorStatus::try_from(0).is_err());
+        assert!(ConnectorStatus::try_from(4).is_err());
+    }
+
+    #[test]
+    fn mode_status() {
+        // Test valid values.
+        assert!(matches!(ModeStatus::try_from(0), Ok(ModeStatus::Ok)));
+        assert!(matches!(ModeStatus::try_from(1), Ok(ModeStatus::Hsync)));
+        assert!(matches!(ModeStatus::try_from(36), Ok(ModeStatus::No420)));
+        assert!(matches!(ModeStatus::try_from(-3), Ok(ModeStatus::Stale)));
+        assert!(matches!(ModeStatus::try_from(-2), Ok(ModeStatus::Bad)));
+        assert!(matches!(ModeStatus::try_from(-1), Ok(ModeStatus::Error)));
+
+        // Test invalid values.
+        assert!(ModeStatus::try_from(37).is_err());
+        assert!(ModeStatus::try_from(-4).is_err());
+    }
+
+    struct NoOps;
+    #[vtable]
+    impl BridgeFuncs for NoOps {}
+
+    struct DetectOnly;
+    #[vtable]
+    impl BridgeFuncs for DetectOnly {
+        fn detect(&self, _bridge: &Bridge, _connector: &Connector) -> ConnectorStatus {
+            ConnectorStatus::Connected
+        }
+    }
+
+    struct AllOps;
+    #[vtable]
+    impl BridgeFuncs for AllOps {
+        fn detect(&self, _bridge: &Bridge, _connector: &Connector) -> ConnectorStatus {
+            ConnectorStatus::Connected
+        }
+
+        fn edid_read(&self, _bridge: &Bridge, _connector: &Connector) -> Option<Edid> {
+            None
+        }
+
+        fn get_modes(&self, _bridge: &Bridge, _connector: &Connector) -> Result<i32> {
+            Ok(0)
+        }
+
+        fn hpd_enable(&self, _bridge: &Bridge) {}
+
+        fn hpd_disable(&self, _bridge: &Bridge) {}
+    }
+
+    #[test]
+    fn ops_flags() {
+        assert_eq!(BridgeFuncsVTable::<NoOps>::ops(), 0);
+
+        assert_eq!(
+            BridgeFuncsVTable::<DetectOnly>::ops(),
+            bindings::drm_bridge_ops_DRM_BRIDGE_OP_DETECT
+        );
+
+        assert_eq!(
+            BridgeFuncsVTable::<AllOps>::ops(),
+            bindings::drm_bridge_ops_DRM_BRIDGE_OP_DETECT
+                | bindings::drm_bridge_ops_DRM_BRIDGE_OP_EDID
+                | bindings::drm_bridge_ops_DRM_BRIDGE_OP_MODES
+                | bindings::drm_bridge_ops_DRM_BRIDGE_OP_HPD
+        );
+    }
+}

-- 
2.55.0

