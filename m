Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B3CA606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 22:32:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OM9n/c2g
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 309A110F05B;
	Tue, 22 Dec 2026 22:32:37 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 602C310F05B
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 22:32:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 42FE8404F9;
 Tue, 22 Dec 2026 22:32:31 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797978751;
 b=XjgaU9umZj+0BdGLvfvijgQV6sf/sx8BKaKU1asJcY+w94VZ27SYQPR2nfvtSXXFRBNO
 Fc+f4PyxODGkmKu3Df1B/lVzxZkc/145+QGuJvA+EQK19koIL5f8kGvHTiuQwQEhqwmnD
 L60WB21RQG3ddAkywuGlI5FIvAbagKAfSuGBPfoWxfuF1HskNIzkYDRvtgArpTwRr7g1c
 d2nIDdpo0fB6lYrQ9ToMsYHxfLzmU8lFPYKW/xZEolPsQ2qG/yZErJpFTVbAjwIu4nW2z
 tbH+qGuayhQknv4yeZQgag0SA2hEwhTBXwAjcTR7H4XJXYuqlpmAkdiMTRMA98nYHZg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797978751;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=N7pl/fYekjZ8kz/pVUlECTbiOLQaSo9EJcMPxklh6lw=;
 b=PeRl31X6XvoyB5LPMr5/aBUzRPaCyiG2u9hOaH2DItv9FIkIbo8WAnrXT1Fajq9ZlMAR
 VQc3ztsMT1U+sBrbD4huen011NcuB8oLsyHzMDoe0ej9a28y87EL7ZkaBy55qcx6SKFFt
 kibOhej4AW9A5GQZO9eioLIkC98DUqo6qY3BJSNfw36z78Tkm3SZXdLBCaqlCNklEczMl
 2HJDu3zPhI/3uxs52CYLeQcGPbqvgaxTdeZYZZLAsW0YLiYHWwsPVKBsoErAgEijiCeou
 efJ4OSzqJVW2s3KwCaIQe6YUN4KpSJonzmP0IQ8MCvGhmtAm+Nw9+AgY7kkcGnXTcuw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 8DDBF1F000DA;
 Tue, 22 Dec 2026 22:32:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797978751;
 bh=N7pl/fYekjZ8kz/pVUlECTbiOLQaSo9EJcMPxklh6lw=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=OM9n/c2g0ivGgb9FkJ1Q/EYMWU3Sg9/DtszPD2OwmW94otLjJBhe+j9gc8Z+B5O41
 D8Bigpri8YhoZJjl762OyBE1Xot0fsGGje4bG/3TXF48LxS+n2uiY74Ytc1fCFDVRl
 ZEbtDxzEAPhym3lr+Jb2hh7BmN2GCOlil7/ZZbIKhmbdZxLWS9v/0L2S9Tg1XOIXm5
 Oi1j79vRkxm7TbX4VjCPnd00WpJFcXnTgo9MpSeZaWQrtRXfVW6BRbjkDcMarIVm8i
 Y05iUYC9OVWCR+dCr85ge2Gh9V5kGWd9yGfnzRLG9VzKFOuBOINHtv9KoOGIh2S0ky
 bmrEWg5maPhzw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 13A0456B63;
 Tue, 22 Dec 2026 22:32:30 +0000 (UTC)
From: Ronald Claveau via B4 Relay
 <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Tue, 22 Dec 2026 23:29:50 +0100
Subject: [PATCH RFT 1/7] dt-bindings: display: amlogic,meson-vpu: add
 clocks and clock-names
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261222-aml-drm-to-ccf-v1-1-da0a6effd5ab@aliel.fr>
References: <20261222-aml-drm-to-ccf-v1-0-da0a6effd5ab@aliel.fr>
In-Reply-To: <20261222-aml-drm-to-ccf-v1-0-da0a6effd5ab@aliel.fr>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Lucas Tanure <tanure@linux.com>, dri-devel@lists.freedesktop.org, 
 linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3628;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=GN0AFafFdoOGC+nKwFTA7PDI2pIAJu5JkrneEEJ/fx8=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bWr5IuY0/mTdXd+0OZ5lRV9szJzvl45HVXTOAiL5Zra
 aeusqzpKGVhEONikBVTZOmfa3ni3eWjZ77uUU+BmcPKBDKEgYtTACZS0crw33mupTtz7Mv9KzcL
 Mc/P1d+rb/tYICegfOkqsavO+4wMdRgZJoVwvrUIvTuPK0ctiak4SJXTU+S/teQXaaWVz24e22/
 LBgA=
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

The VPU driver currently programs the video clock tree (HDMI PLL,
vid_pll, VCLK/VCLK2 dividers, ENCI/ENCP/VDAC/HDMI-TX muxes and gates)
through raw HHI register accesses. Converting it to the common clock
framework requires the VPU node to reference the clocks it configures.

Add the "clocks" and "clock-names" properties describing the 16 clocks
the driver selects, reparents and gates depending on the output (CVBS
or HDMI) and the video mode, and make them required since the hardware
always has them.

The driver keeps looking the clocks up directly in the clock controller
node when the properties are absent, so older DTs keep working.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 .../bindings/display/amlogic,meson-vpu.yaml        | 48 ++++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml b/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml
index 3ae45db85ea7..285d1b7f4887 100644
--- a/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml
+++ b/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml
@@ -74,6 +74,28 @@ properties:
       - const: vpu
       - const: hhi
 
+  clocks:
+    maxItems: 16
+
+  clock-names:
+    items:
+      - const: hdmi_pll_dco
+      - const: hdmi_pll_od
+      - const: hdmi_pll_od2
+      - const: hdmi_pll
+      - const: vid_pll_div
+      - const: vid_pll
+      - const: vclk_div
+      - const: vclk2_div
+      - const: vclk_div1
+      - const: vclk2_div1
+      - const: cts_enci_sel
+      - const: cts_enci
+      - const: cts_encp
+      - const: cts_vdac
+      - const: hdmi_tx
+      - const: vsync
+
   interrupts:
     maxItems: 1
 
@@ -109,6 +131,8 @@ properties:
 required:
   - compatible
   - reg
+  - clocks
+  - clock-names
   - interrupts
   - port@0
   - port@1
@@ -120,10 +144,34 @@ additionalProperties: false
 
 examples:
   - |
+    #include <dt-bindings/clock/gxbb-clkc.h>
+
     vpu: vpu@d0100000 {
         compatible = "amlogic,meson-gxbb-vpu", "amlogic,meson-gx-vpu";
         reg = <0xd0100000 0x100000>, <0xc883c000 0x1000>;
         reg-names = "vpu", "hhi";
+        clocks = <&clkc CLKID_HDMI_PLL_DCO>, <&clkc CLKID_HDMI_PLL_OD>, <&clkc CLKID_HDMI_PLL_OD2>,
+                 <&clkc CLKID_HDMI_PLL>,
+                 <&clkc CLKID_VID_PLL_DIV>, <&clkc CLKID_VID_PLL>,
+                 <&clkc CLKID_VCLK_DIV>, <&clkc CLKID_VCLK2_DIV>,
+                 <&clkc CLKID_VCLK_DIV1>, <&clkc CLKID_VCLK2_DIV1>,
+                 <&clkc CLKID_CTS_ENCI_SEL>,
+                 <&clkc CLKID_CTS_ENCI>, <&clkc CLKID_CTS_ENCP>, <&clkc CLKID_CTS_VDAC>,
+                 <&clkc CLKID_HDMI_TX>,
+                 <&clkc CLKID_VPU_INTR>;
+        clock-names = "hdmi_pll_dco", "hdmi_pll_od", "hdmi_pll_od2",
+                      "hdmi_pll",
+                      "vid_pll_div", "vid_pll",
+                      "vclk_div", "vclk2_div",
+                      "vclk_div1", "vclk2_div1",
+                      "cts_enci_sel",
+                      "cts_enci", "cts_encp", "cts_vdac",
+                      "hdmi_tx",
+                      "vsync";
+        assigned-clocks = <&clkc CLKID_VCLK_SEL>, <&clkc CLKID_VCLK2_SEL>,
+                          <&clkc CLKID_CTS_VDAC_SEL>;
+        assigned-clock-parents = <&clkc CLKID_VID_PLL>, <&clkc CLKID_VID_PLL>,
+                                 <&clkc CLKID_VCLK2_DIV1>;
         interrupts = <3>;
         #address-cells = <1>;
         #size-cells = <0>;

-- 
2.56.1


