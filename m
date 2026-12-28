Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 652F0606A69B
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 17:29:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BSGPPLm3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CA3F810F07B;
	Mon, 28 Dec 2026 17:29:43 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A1A6E10F06F
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 17:29:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8A1324089D;
 Mon, 28 Dec 2026 17:29:37 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798478977;
 b=d9yfdkQoJGcsmvqOIFyVfy3LAlEtGDpATnBhunN/y7cN02Pac8MUPY5HnVf0v0f9fjMR
 A6xp5Zc2G3lEo93Pso8X6WIADngHZp2e4kqFWOSDHvKQV8zPrgFOcxT3v9Qfk0fmascwf
 kMnxOd5aw6zeeFLLu4SvyLWlasb1E7RRVXllWzjcTpgBW5S9LRRiQLPZMKtcbMHydSM9m
 UDIV0WVd0h+ZoOQ4IAmEYj9srDuV/aM4u8M8vd+0NZnc9uIj8t3RinAawYCWthQKnljh6
 CGXmuM7iJ3IOwinkJIWQftWsPY9m/Hfgst9H+0Wz2ownhkbVsQJZBKy1F0xGbJ0YB9w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798478977;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=NiSCRnKXERc4VkRu2HGWG2t4+6p90bhFOoTz9x/Mn48=;
 b=Xk1tulIMmB6HMQFQK+qK7vJCUjtlfpodD4qjbzCOzP+veGiv61D/q34bk0So9VtfOKao
 SFpy7GscMMlXpsfmtCwHdfQZd+Z460C7bKr4Ifsop8s9sDSwnlLvlQuGt1K9l7/8C/p6r
 N+hwkH4XJ25tt+TD7rRDTb1uEy3fBgqVlY1DqNKWOPR56tSAxOQ+AEG0Vjp9WV3QAO8W6
 TBkadTiPN9U6ar/1s/J9Q88pFqAOqQEcvO5+JePdsdEpLSdcopRfIqir9OF4vvFFr6yYm
 +egYfQ787rEmTh/McrEZMRD8/khMEj+ytQIsqKhVlSQtED+wbMNxR1KBAush0FIxvUw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 863651F000DB;
 Mon, 28 Dec 2026 17:29:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798478977;
 bh=NiSCRnKXERc4VkRu2HGWG2t4+6p90bhFOoTz9x/Mn48=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=BSGPPLm3vPKpIprSQKPRFck7wurSaGI2LUDCt8ICFFRpPeloPSEULl5aXcJfbUvLo
 hHRAHTpMrcYAjhzBgBXs5cbon6unzRkYvREZnSZTigGuer/wOoVKuxYkiQLZD2l+MY
 17OYX/CS98pi8QapEHCk/w1p/ycWrO063w7DAkBBpsH2XkxvxZ/aI8yVAG5nUEPejg
 47+nzE9vZMfNVZPPJRaHoslm7nDGig1XX3R0mIStxd5iXl2y0nFjAZwgWTot0RGf9z
 fkefPNkGzhFpP463g0Jr9RYzw1Fy2XoOQXxS7PAV+ADEn6mP6TufnEFPsWcarPjPpb
 +xASBcagj5pgg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 11D4C5841A;
 Mon, 28 Dec 2026 17:29:36 +0000 (UTC)
From: Ronald Claveau via B4 Relay
 <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Mon, 28 Dec 2026 18:28:39 +0100
Subject: [PATCH v7 02/11] dt-bindings: phy: amlogic: add GXBB, GXL and G12A
 HDMI TX PHY
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261228-meson-drm-create-hdmitx-phy-v7-2-69cab331c28c@aliel.fr>
References: <20261228-meson-drm-create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr>
In-Reply-To: <20261228-meson-drm-create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2730;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=x6S+I3RKSDKAUQgyWZrDEx1N3ZwHPMh0WfhWDcYGhWw=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bRnPLwTAah0IjN3hN2T18cv79bONP669uatr52iUMzL
 q8U+VrUUcrCIMbFICumyNI/1/LEu8tHz3zdo54CM4eVCWQIAxenAExk8kuG/6kck6od/pjV3dmm
 KNHIW127uG7XQfYdNosL9jBmRIuHJTMyTMpT5FX+lcIeW/Rgs8X1+wHlz+9JZ/rdMNFjbvdb9DS
 GEQA=
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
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
Reply-To: linux-kernel-dev@aliel.fr
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

Extend the existing Meson8 HDMI TX PHY binding to also cover the PHY
found on the GXBB, GXL and G12A SoCs, using the following compatible
strings:

  - amlogic,meson-gxbb-hdmi-tx-phy
  - amlogic,meson-gxl-hdmi-tx-phy
  - amlogic,meson-g12a-hdmi-tx-phy

The PHY is a child of the HHI system controller.

Since the binding is no longer specific to the Meson8 family, rename it
to amlogic,meson-hdmi-tx-phy.yaml and update its title accordingly.

Also remove the "clocks" property and drop it from the examples as it is
managed by the VPU.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 ...-hdmi-tx-phy.yaml => amlogic,meson-hdmi-tx-phy.yaml} | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/amlogic,meson8-hdmi-tx-phy.yaml b/Documentation/devicetree/bindings/phy/amlogic,meson-hdmi-tx-phy.yaml
similarity index 79%
rename from Documentation/devicetree/bindings/phy/amlogic,meson8-hdmi-tx-phy.yaml
rename to Documentation/devicetree/bindings/phy/amlogic,meson-hdmi-tx-phy.yaml
index 6f9fd1c953f0..0c9c5d810905 100644
--- a/Documentation/devicetree/bindings/phy/amlogic,meson8-hdmi-tx-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/amlogic,meson-hdmi-tx-phy.yaml
@@ -1,10 +1,10 @@
 # SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
 %YAML 1.2
 ---
-$id: http://devicetree.org/schemas/phy/amlogic,meson8-hdmi-tx-phy.yaml#
+$id: http://devicetree.org/schemas/phy/amlogic,meson-hdmi-tx-phy.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Amlogic Meson8, Meson8b and Meson8m2 HDMI TX PHY
+title: Amlogic Meson HDMI TX PHY
 
 maintainers:
   - Martin Blumenstingl <martin.blumenstingl@googlemail.com>
@@ -29,16 +29,15 @@ properties:
               - amlogic,meson8b-hdmi-tx-phy
               - amlogic,meson8m2-hdmi-tx-phy
           - const: amlogic,meson8-hdmi-tx-phy
-      - const: amlogic,meson8-hdmi-tx-phy
+      - enum:
+          - amlogic,meson-gxbb-hdmi-tx-phy
+          - amlogic,meson-gxl-hdmi-tx-phy
+          - amlogic,meson-g12a-hdmi-tx-phy
+          - amlogic,meson8-hdmi-tx-phy
 
   reg:
     maxItems: 1
 
-  clocks:
-    minItems: 1
-    description:
-      HDMI TMDS clock
-
   "#phy-cells":
     const: 0
 
@@ -53,13 +52,11 @@ examples:
     hdmi-phy@3a0 {
       compatible = "amlogic,meson8-hdmi-tx-phy";
       reg = <0x3a0 0xc>;
-      clocks = <&tmds_clock>;
       #phy-cells = <0>;
     };
   - |
     hdmi-phy@3a0 {
       compatible = "amlogic,meson8b-hdmi-tx-phy", "amlogic,meson8-hdmi-tx-phy";
       reg = <0x3a0 0xc>;
-      clocks = <&tmds_clock>;
       #phy-cells = <0>;
     };

-- 
2.56.1


