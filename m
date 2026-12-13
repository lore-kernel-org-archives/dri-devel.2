Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EE1C6070BEA
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 08:35:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UL1tIFIB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0151910E4B0;
	Sun, 13 Dec 2026 08:35:20 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 035C610E45C
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 08:35:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 74BCC618B1;
 Sun, 13 Dec 2026 08:35:12 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797150912;
 b=yHAgiUKslQxSrSEJl3OQNyAshBKKcp50S/B9IREj8BTX1ieU8Xcxr2DeDTPJIlicymFQ
 TJrAzGYbU3zDhwomfOOaxP0/BP6NkAtEheH/QeQclFJQe0RzPpzBjeQigL5e5SiAKa5ss
 +XSAuMqxQ/WDx34imjKj+iMiQe0O1kf/pHPofZsxLTWX30lLpEikTfioE3+0+Z8u/7Bin
 Kn0jRDU2wv/UyLsK5/+BgTjHBLR3ed18Piz2CbXi7wcvBRxIYG960XJ+ZwN6Gmr0uJ6Kf
 qGnu8FHd8L+9c1H2QNRYywawD2qXUYPuJmbfnwIES/fDZDYpSYBHEZKD/m23VNbIPdw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797150912;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=3a3A9IzJ4zLBTY7s5/6tfQWX7Qp8sxgbg189A/59q3g=;
 b=GCUN/4sUI4uClVlypJalJuo0p9aPxDoZLVpjp5VKXoipgKtZIYlAvgcdVv6oa2Coi1+Z
 JsoNqG2dzhN1mkxvDke8h02J1k+aseGcV4wWZOik+4SSX5P3sUlvo3KMdi69GfBX7YkW7
 tTvnMc5grC23FwGhkDiBL4vXPbF5Q+QhVzz5y+jPk3c1P+YpoeXxFamJoMr6/v0Sfqr2p
 ssdW1o5SrI5gbfSiWKVuxsZsk4GX2IQyU+DUgPnWJzdzMY5PWCc/QWCXaglIaeeM3YfPp
 Auc9DaIdbKVPhaiqKrRJAKoC7bP7WGXG99lzJ5f5vTMhfxKHQgI86dJ2c6Vn1tiDK9A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id CC65C1F01571;
 Sun, 13 Dec 2026 08:35:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797150912;
 bh=3a3A9IzJ4zLBTY7s5/6tfQWX7Qp8sxgbg189A/59q3g=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=UL1tIFIBKbPRfks6OAbmpi4uG02jBJ4saFIzz6BYr/B5CQIb9y7rpC6+OdSqW69M5
 UTDz9BGR9Xlo692GY+cZVilVsVw7GeiHiyhCDW1Kpi+GzYYYjfYYAckIQ1X1Inn7lq
 YGhNaMp0pRvKv1hyEAboALRmuidTSqUWoBiV4OrLkwFvfk8Xfdbj3lsVsm0Z1pyiK0
 nmGYOs7QIbHzrmjawbONY3oHU+lcSh6SBBh6BwFQ1SObGc1IHBkPua/qslpWujAvCQ
 tA1lwV/BKkHLtIJOfeAn4zf2v94BnSPeAcXG8so5dtrsb2CCqF9pFT06VoYNNjJBK3
 vdxbTLUiAbkMw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 5AD18533F2;
 Sun, 13 Dec 2026 08:35:08 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay
 <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:05:08 +0530
Subject: [PATCH 3/7] dt-bindings: media: Add the MediaTek MT6983 video
 encoder engines
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-vcp-v1-3-29d691be3039@yahoo.com>
References: <20261213-aries-vcp-v1-0-29d691be3039@yahoo.com>
In-Reply-To: <20261213-aries-vcp-v1-0-29d691be3039@yahoo.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sumit Semwal <sumits@kernel.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, Tiffany Lin <tiffany.lin@mediatek.com>, 
 Andrew-CT Chen <andrew-ct.chen@mediatek.com>, 
 Yunfei Dong <yunfei.dong@mediatek.com>
Cc: linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, dri-devel@lists.freedesktop.org, 
 linaro-mm-sig@lists.linaro.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150905; l=2431;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=f1juIV4BZDcPVWWKF5UPqjJ9lvQlp9pOvfzexRYPJr4=;
 b=53VhKjKWA9bSybPWE7zVixoCmo1wzHeCP9K8Gkls9IB70v9KLQtnexDt54bpNBCGKq+ergrtI
 saRMMeD0QAIBcVYasfKb1dwibJGJx7MWI0UqRaoLPyzriBe7gzjPJUv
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

The MT6983 (Dimensity 9000) has a video encoder engine in each VENC
subsystem, programmed by the VCP firmware.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 .../bindings/media/mediatek,mt6983-venc.yaml       | 74 ++++++++++++++++++++++
 1 file changed, 74 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/mediatek,mt6983-venc.yaml b/Documentation/devicetree/bindings/media/mediatek,mt6983-venc.yaml
new file mode 100644
index 000000000000..f7922f67e82e
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/mediatek,mt6983-venc.yaml
@@ -0,0 +1,74 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/mediatek,mt6983-venc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: MediaTek MT6983 video encoder engines
+
+maintainers:
+  - Venkat Yadlapati <venkat.yadlapati@yahoo.com>
+
+description:
+  The MT6983 has two video encoder engines, one in each VENC subsystem.
+  The Video Companion Processor firmware programs them, and the host
+  powers them and handles their completion interrupts.
+
+properties:
+  compatible:
+    const: mediatek,mt6983-venc-engine
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: Encoder engine clock
+      - description: Bus bridge clock
+      - description: Bus bridge SRAM clock
+
+  clock-names:
+    items:
+      - const: venc
+      - const: gals
+      - const: gals-sram
+
+  power-domains:
+    maxItems: 1
+
+  iommus:
+    minItems: 1
+    maxItems: 32
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - clocks
+  - clock-names
+  - power-domains
+  - iommus
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        video-codec@17020000 {
+            compatible = "mediatek,mt6983-venc-engine";
+            reg = <0 0x17020000 0 0x6000>;
+            interrupts = <GIC_SPI 450 IRQ_TYPE_LEVEL_HIGH 0>;
+            clocks = <&vencsys0 0>, <&vencsys0 1>, <&vencsys0 2>;
+            clock-names = "venc", "gals", "gals-sram";
+            power-domains = <&spm 16>;
+            iommus = <&disp_iommu 224>, <&disp_iommu 225>;
+        };
+    };

-- 
2.56.1


