Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 763E160868E3
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 08:35:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gxogof9r
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CFE4A10E47D;
	Sun, 13 Dec 2026 08:35:20 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EFD8410E3E4
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 08:35:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D30924327E;
 Sun, 13 Dec 2026 08:35:12 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797150912;
 b=s9NkNGqXp+LWb0oeQyM5mDucr9uLwiSbnPRgXKnOftC2HcmzB/XuHg6NOts+dkhAMelw
 YV+skA7+Pyr/zdrvDbtGCrsmfIcQ3BbETudNKWxam25tvCTSGbngfVgOwkmT9t3vPhKtQ
 DdSUiIsFCmBZQr+W76PPVZNXaHIY+/0CMJd6l4DgBJA8wzLToFdZJnl2cP8Jg2GfVdhbD
 1zGsJv0vaftq0eTrVm+GHyAQ7UXq93eyiwdYF1J/cSZhSo/o0RW7lywtpA2rHfk19mIu5
 BqlVGSe1IV/wukgp3kQVffoMdZIJqgzqIilr1I9zI88qbNf1ulEPA2ofxjdanUJA4Ng==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797150912;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=Pn0N+jKaaXTxSGi6tQbjuME1gQ8gVoHhb9Oc+vg/F2M=;
 b=aZbowVZTKV5w7sitRBsiCT/55xDfOU2ehTAInzh5M/eeM5eX5UwhQnsgcmjiQZS6jFMY
 cBLLNCvJjzb2I2ywuvwOkV8gxtE/65PRgcr2lIw6cxrNNELjEqYitIpSQwS0RD4LdgGuv
 HR/ei7zgGrc0lrv9eiDrOjneAu7BgNDG2PUneQmdUxRvtJcLt+by5SGGo2iYavB/bgF6C
 yAsnDJdV2WITuy89BEMbDNMK5q0+smD9Vhdy/mvUOcbY/U5fL5FPcd8wmRwmHX2KqYjpC
 hUGUqT6P0YAk4lULPxp8YzFkckBnmeuiXX23QvT+0HE+wIwYhW04G07RA1FuJQwDTSA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 07BBE1F01803;
 Sun, 13 Dec 2026 08:35:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797150912;
 bh=Pn0N+jKaaXTxSGi6tQbjuME1gQ8gVoHhb9Oc+vg/F2M=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=gxogof9ryJClC97FTfcoCD6oyXIOmLWvijENLDON/k4FK+MA7cPwqjDFOqni/TzhH
 rT/YuGZK8E8zJiG0rJYl40wB8FjnFRb8K+2B0JplPKB5vc7WwEFs7zX9fyflVf1GUY
 7lVRJxkCuezf7ulu1/hRp3idKPT1khwZluamFtI+uLonxHDuKd/sK2PjhyA59aPGxE
 Z27tSPP05W2e9RvwF81m3TBWGWv0ixo6Mi7BcW9MXotRJ1QkD1/JGFlHA4jvQA1KSS
 Jlv7n6jlRs2TG2vSq6mMfWX36hnAyAEJDijdGyArZaQXt6+thd0PJhiwDEjvc1G0LT
 /Thx66etOl1hQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 8C056533F6;
 Sun, 13 Dec 2026 08:35:08 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay
 <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:05:09 +0530
Subject: [PATCH 4/7] dt-bindings: soc: mediatek: Add the MT6983 VCP
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-vcp-v1-4-29d691be3039@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150905; l=3198;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=g6NfvdUyCr9L3uhPocfYsVcUOHeBW8bNopPAchYzKrk=;
 b=ix06Dwb0P6LxOxgro6jcNbVYyq7rFEoweknQxlk9e5DJPJ+Gtqkkdt1EMe9dl58irPu2fGfkR
 1m/M8XIwvtcCHJyETwppbTi8b1xRzfGpnS+cL8lSZ/0zBYG6656fyKl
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

The Video Companion Processor of the MT6983 (Dimensity 9000) runs the
firmware that programs the video decoder and encoder engines, which
it references.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 .../bindings/soc/mediatek/mediatek,mt6983-vcp.yaml | 99 ++++++++++++++++++++++
 1 file changed, 99 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/mediatek/mediatek,mt6983-vcp.yaml b/Documentation/devicetree/bindings/soc/mediatek/mediatek,mt6983-vcp.yaml
new file mode 100644
index 000000000000..894c9798cbb6
--- /dev/null
+++ b/Documentation/devicetree/bindings/soc/mediatek/mediatek,mt6983-vcp.yaml
@@ -0,0 +1,99 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/soc/mediatek/mediatek,mt6983-vcp.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: MediaTek MT6983 Video Control Processor
+
+maintainers:
+  - Venkat Yadlapati <venkat.yadlapati@yahoo.com>
+
+description:
+  The Video Control Processor runs firmware for video decode and encode. The
+  boot chain loads its firmware. Linux supplies a shared DMA window and uses
+  the VCP mailboxes to communicate with the firmware after releasing reset.
+
+properties:
+  compatible:
+    const: mediatek,mt6983-vcp
+
+  reg:
+    items:
+      - description: VCP configuration registers
+      - description: Core configuration and status registers
+      - description: VCP tightly coupled SRAM
+
+  reg-names:
+    items:
+      - const: cfg
+      - const: core
+      - const: tcm
+
+  clocks:
+    items:
+      - description: VCP clock mux
+      - description: PLL-derived operational clock
+      - description: Reference clock for switching the mux
+
+  clock-names:
+    items:
+      - const: mmup
+      - const: pll
+      - const: ref
+
+  power-domains:
+    maxItems: 1
+
+  iommus:
+    maxItems: 1
+
+  memory-region:
+    maxItems: 1
+    description: Optional reference to the bootloader's VCP firmware reservation.
+
+  mboxes:
+    minItems: 1
+    items:
+      - description: Firmware ready mailbox
+      - description: Video decoder mailbox
+      - description: Video encoder mailbox
+
+  mbox-names:
+    minItems: 1
+    items:
+      - const: ready
+      - const: vdec
+      - const: venc
+
+  mediatek,vdec-hw:
+    $ref: /schemas/types.yaml#/definitions/phandle-array
+    description: Decoder engines controlled by the VCP firmware.
+    items:
+      - items:
+          - description: Decoder core
+      - items:
+          - description: Latency engine
+
+  mediatek,venc-hw:
+    $ref: /schemas/types.yaml#/definitions/phandle-array
+    description: Encoder engines controlled by the VCP firmware.
+    minItems: 1
+    items:
+      - items:
+          - description: Encoder engine of VENC subsystem 0
+      - items:
+          - description: Encoder engine of VENC subsystem 1
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - clocks
+  - clock-names
+  - power-domains
+  - iommus
+  - mboxes
+  - mbox-names
+
+additionalProperties: false

-- 
2.56.1


