Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9145607E1C3
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 08:35:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZRtXwK6K
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B673110E26F;
	Sun, 13 Dec 2026 08:34:58 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0772910E26F
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 08:34:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DDDCE450AD;
 Sun, 13 Dec 2026 08:34:47 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797150887;
 b=BPwzypZxtEK/Tg11PaboZezQGjqQMB+jRsLDob9zsVNcUorooKDHltODXEoTOZtYRGds
 Bp5uh0Y3nFA93YwrVpGw2kNqGO/quOzhQoCtcSIwOP9Jd437dIUs/6DYkjVyz3LPxlfjC
 dsBeksJMDftNlqFiDnwtDS5rNVnGCSy7QEh04m9yZvUIBocPL1Lz20bIArYpY9/vGQ8ab
 z8pOOeoa7yRw7604460ibIZzFlS8FRfq7yZogqFOwwxF3Y6/27OBHNrsJ8m5PP1n8qydi
 9SDphY2ieiYQGPJfHqFAF/CJo7oGWx0oGlkxcO6NncNyaxkedtw+/4VRNyvo4WLj8fQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797150887;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=wlDKzYv3c0KICmO+nEyMO2tY6SNP6YZFp+KI+aEg1ZQ=;
 b=Yum180m5hSI+c4+3b8n1QyCIpOCV2q8IGroZN0lZ284/4o5SY12Th0nuP2zl35/8IAUK
 UupPOgc0EKGZ7J6QFgbFI1D8SgVGWHApA21xXt0o3957CP7mtQZHFctnKeySziaXWL5DM
 Rtad6+PCI6+T+DGc/QIQVali6fOVPDMhySVT6bIg8I9UzziyLwCHKFcOVUIWFEqIucM9x
 8BwwsCBEBWZ24AN/laKx8TEPW8BCzJOP0YDZnvsUOkQMljiBZeF5IYHkkEJF2xIcTBf4S
 pQ3ZZxAenQhBYB/3LDvrWkZvoF6dZk9VTb00GbptwSZJ7kf/mEzsM0uMaAg+UJs48zQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 850F41F01579;
 Sun, 13 Dec 2026 08:34:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797150887;
 bh=wlDKzYv3c0KICmO+nEyMO2tY6SNP6YZFp+KI+aEg1ZQ=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=ZRtXwK6KdkqvZZZfTabDziJpibsiVF9sfM4N6lDUiZQuvWsq6r2fUUF4iPi2CGwwz
 hFzz0jBwizTAYPiuEkGGzg36EvcHNphhB1QGSGUdgZeSzAuaZvNXfBRfT4pS2vdRib
 VWg52NVioBEeEf1uAuOEm4DaQ3cdDB1tZEd17Byoa0OR7XOZbaruvsBeLzrm5DWCmQ
 5YmfJEnCoyCOeVUPZPvHdUaHPGkFg0XO4djyoPParQTcerHIhLjHYZfBLSjxD8DSRK
 wRiPj5x+MhGPXEcELQ1YUZlEx5X/3R0wxVkVPuhSQoDvMeoS9vrBDEESXO2kNwnmgb
 5HViTWkIdIFBA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 0DF6B53387;
 Sun, 13 Dec 2026 08:34:40 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay
 <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:04:39 +0530
Subject: [PATCH 2/6] dt-bindings: mailbox: mediatek,mt8196-gpueb-mbox: Add
 MT6983
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-gpu-v1-2-dce6149d3a96@yahoo.com>
References: <20261213-aries-gpu-v1-0-dce6149d3a96@yahoo.com>
In-Reply-To: <20261213-aries-gpu-v1-0-dce6149d3a96@yahoo.com>
To: Daniel Almeida <daniel.almeida@collabora.com>, 
 Alice Ryhl <aliceryhl@google.com>, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>, 
 Akash Goel <akash.goel@arm.com>, Karunika Choo <karunika.choo@arm.com>, 
 Lukas Zapolskas <lukas.zapolskas@arm.com>, 
 Chris Diamand <chris.diamand@arm.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Jassi Brar <jassisinghbrar@gmail.com>, 
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
 Ulf Hansson <ulfh@kernel.org>
Cc: dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-pm@vger.kernel.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150878; l=1331;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=5ASExfkyyU9+oyiq0PyO6dBVKP6iorWII4vND0Jpe9g=;
 b=iqYa90i8GjzUwenFK/s2JPY4vw0VGh+zV8drvy7ViuOeVsnQ1SxMlfHOnHrl/4i5zgsz+i5xj
 R0pbMP0oqlDB5hjQTvHXprOQbMG918N48LuwTnxFB5xSoTsaFsciRAu
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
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
Reply-To: venkat.yadlapati@yahoo.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FORGED_MSGID_YAHOO,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Add the GPUEB mailbox of the MT6983 (Dimensity 9000). The GPUEB is
never powered down on this SoC, and its mailbox has no clock to manage: only
require the clock on MT8196.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 .../bindings/mailbox/mediatek,mt8196-gpueb-mbox.yaml      | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/mailbox/mediatek,mt8196-gpueb-mbox.yaml b/Documentation/devicetree/bindings/mailbox/mediatek,mt8196-gpueb-mbox.yaml
index ab5b780cb83a..a36780a769d8 100644
--- a/Documentation/devicetree/bindings/mailbox/mediatek,mt8196-gpueb-mbox.yaml
+++ b/Documentation/devicetree/bindings/mailbox/mediatek,mt8196-gpueb-mbox.yaml
@@ -12,6 +12,7 @@ maintainers:
 properties:
   compatible:
     enum:
+      - mediatek,mt6983-gpueb-mbox
       - mediatek,mt8196-gpueb-mbox
 
   reg:
@@ -41,10 +42,22 @@ required:
   - compatible
   - reg
   - reg-names
-  - clocks
   - interrupts
   - "#mbox-cells"
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: mediatek,mt8196-gpueb-mbox
+    then:
+      required:
+        - clocks
+    else:
+      properties:
+        clocks: false
+
 additionalProperties: false
 
 examples:

-- 
2.56.1


