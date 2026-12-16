Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55B56606A327
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:44:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Vuly0QL1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B8B4911258B;
	Wed, 16 Dec 2026 08:44:49 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BBAB211258A
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:44:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797410681;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=YCpArBz3BYJyN8SzmPdyTZVz1bYp8/MS6EkL3lxXqqA=;
 b=Vuly0QL1znNQKNW5qyKgb2Clymx11lxSefctkv2/JyrZVcnHSYv/zJK8N4xp3KOuoDYyD8
 ZReYyg3lowrNhuOrI3bf0g9Lvy/QHpzIRQWlaG554TRvQl1LsV4BIaJ3hoG/eU2NrToUCJ
 cKNUzO8Nb6YsRyquPHlZz+8Ms05djxg=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-465-phglkrW_PWq7cDLCCPpjWw-1; Wed,
 16 Dec 2026 08:44:35 +0000
X-MC-Unique: phglkrW_PWq7cDLCCPpjWw-1
X-Mimecast-MFC-AGG-ID: phglkrW_PWq7cDLCCPpjWw_1797410672
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id BACD11956044; Wed, 16 Dec 2026 08:44:31 +0000 (UTC)
Received: from aesteve-thinkpadp1gen8.rmtes.csb
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 8BE7E18004F5; Wed, 16 Dec 2026 08:44:25 +0000 (UTC)
From: Albert Esteve <aesteve@redhat.com>
Subject: [PATCH 0/7] rust: drm: add bridge abstractions
Date: Wed, 16 Dec 2026 09:44:18 +0100
Message-Id: <20261216-drm_bridge_bindings-v1-0-6d6239c260c0@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrBswkVrqVaRIxozpCEaZURHEu
 zdtl2/x/wlKwqTQFCcI7aw8pwx7K6B/+xTJcMgGV7raWvcwQaYOhUOkDjkFTlFNPRCWd4/Pynv
 I5SI08PG7tq+/dcOR+vW7guv6AKPglRx3AAAA
X-Change-ID: 20261127-drm_bridge_bindings-6feb05ab93aa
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797410662; l=2980;
 i=aesteve@redhat.com; s=20260827; h=from:subject:message-id;
 bh=svH4XYpsp0HFeAhD5bRaGzDL6SpbbRN2fQbXo6QdLyA=;
 b=Eg+74sfmYpB8s9yaMtFJtmsyRtrwJK49xfzkFDEfV6G2OMX964Gky/76X5pwdG31ta+ew3HW1
 uMOry7f9hadCjMIiokT/KVgDFOaZlrFZ+Jmfe2R6ox3nJZcQ2qChRJB
X-Developer-Key: i=aesteve@redhat.com; a=ed25519;
 pk=zI2RBeZgocwYm3AkJW4CtjoJnKoDZrfBl1xe5Ed6h+U=
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
X-Mimecast-MFC-PROC-ID: 0ldfOk80xduavTmQbbc-JgFUfJbu6yUeIk_OpF8rAhQ_1797410672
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

Hi,

This series adds Rust abstractions for DRM bridges, both the consumer
side (attaching a registered bridge to an encoder chain, reading EDID
data, filling connector modes) and the producer side (registering a
bridge driver and its callbacks).

It replaces the panel abstractions series [1]: with every panel now
embedding a drm_bridge [2], drm_panel_bridge_add() and similar are
deprecated (see Documentation/gpu/todo.rst), so investing in a separate
Rust panel API is no longer worthwhile. Thus, the panel series is
dropped. Panel drivers that need a device-tree handle can use
bridge::Bridge::from_of_node() once this lands.

Rob Herring's comment in [1] was addressed in patch 1: Rust
treats struct device_node as opaque from the start, with no safe
public raw-pointer escape hatch.

Patch 6 derives drm_bridge->ops from the hooks a BridgeFuncs
implementation provides, so a bridge cannot advertise an operation
flag without implementing the corresponding hook. The mandatory
atomic state hooks are always wired to the C helpers, as
drm_bridge_attach() invokes them unconditionally through
drm_bridge_priv_state_funcs. The atomic callbacks do not expose the
struct drm_atomic_state parameter yet; bridges that need to inspect
the atomic commit state cannot be implemented until bridge state
support is added.

Every commit compiles standalone and the KUnit suite in patch 7 runs
green under tools/testing/kunit/kunit.py.

LLM agents were used for reviews and helped in planning and testing,
but a big part of the coding was first written manually, based on prior
panel series.

[1] https://lore.kernel.org/all/20260817-drm_panel_bindings-v1-0-1f974508a31c@redhat.com/
[2] https://lore.kernel.org/all/20260916-drm-bridge-every-panel-v3-0-83afb4f1a707@bootlin.com/

Signed-off-by: Albert Esteve <aesteve@redhat.com>
---
Albert Esteve (7):
      rust: of: add Node type
      rust: drm: add connector abstraction
      rust: drm: add encoder abstraction
      rust: drm: add EDID abstraction
      rust: drm: add bridge consumer abstractions
      rust: drm: add bridge producer abstractions
      rust: drm: add KUnit tests for bridge

 rust/bindings/bindings_helper.h |    5 +
 rust/helpers/device.c           |    5 +
 rust/helpers/drm.c              |    8 +
 rust/helpers/of.c               |   10 +
 rust/kernel/Kconfig.test        |   10 +
 rust/kernel/drm/bridge.rs       | 1264 +++++++++++++++++++++++++++++++++++++++
 rust/kernel/drm/connector.rs    |  149 +++++
 rust/kernel/drm/edid.rs         |  107 ++++
 rust/kernel/drm/encoder.rs      |   33 +
 rust/kernel/drm/mod.rs          |    4 +
 rust/kernel/i2c.rs              |    2 +-
 rust/kernel/of.rs               |   60 ++
 12 files changed, 1656 insertions(+), 1 deletion(-)
---
base-commit: d74658b96e25068f71203c4be3d2c2c827f8b10c
change-id: 20261127-drm_bridge_bindings-6feb05ab93aa

Best regards,
--  
Albert Esteve <aesteve@redhat.com>

