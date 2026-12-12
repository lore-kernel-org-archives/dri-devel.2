Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18166606A31D
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 20:47:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PAo5DGzR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6E9FC10F0AD;
	Sat, 12 Dec 2026 20:46:58 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9CD3510F088
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 20:45:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 84433446B4;
 Sat, 12 Dec 2026 20:45:58 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797108358;
 b=i50XH8U33ZirwH5dEF6jOeiNZpvAWhQwViOnOJkFxY4RfHkcmBQw1pI5harnrSklOD1Z
 4x23JYZKvj03rSVA21UCtFZK8WQAHKJaf+OjtWD07h+J+ExhJSpHdhOHaHLM0DK9069IQ
 z/aiJlaQy3oIfg3cCxKoUAz3TcJ2q+M6rQOAFoftneqLSZDr61cwtgmB2x85qq1FgdLrp
 l21ocP91lnRI9mVRwFwgnJTeGzZOJRzz0evuOgk0JLnwTEuht/v1IMAMTF8hQkUfO8kNO
 HCph+gudgPd6tUom1SFzuQbDFFjg2lJN9Z9ioRyzE2mfjpS72ZJfOzdxrPL6tVt3fTw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797108358;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=xYiZ+I1d9dGwSolg6MG7cKf7EsbUygOH0GNnDxtX4U0=;
 b=ZNHuonoxX9d2qqEYB7aqPQNEEFL18GUcQcM0MLOwaZxsOWpVHWCL8j36QOGssNCgMoJw
 k2v3C7QgpXqZSihE+ParJCMqGOsAiItACMcD6lO8pN7p+9aJ0Ie6rnIMewamKdMEJjras
 yv+R3L5W1r2li/Xc8q8gz+nGUa9vEKbuZCcotzQmk/PCC4ocpRlxHCyhOpAz6LQ7vybpC
 k5T3paUU/SuJnSB/w4KI27hF9zSQrDkm0akbQx8HXhKUMepB1ugRta6+JQiyVQpytLQTh
 o16dAPz10sLCL5zgGVdMxSWg5qMJSjmvOd10XZZCI4hLfx0hpj9hMcPQ+iiXPuLneKw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 40E911F01562;
 Sat, 12 Dec 2026 20:45:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797108358;
 bh=xYiZ+I1d9dGwSolg6MG7cKf7EsbUygOH0GNnDxtX4U0=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=PAo5DGzRqYIZkHGzKHiNUCC5iqAXT4fB1VPUcg2ssiHlXoe3emPJ3ZQpqrMePA5ka
 qXOX9lq8yyPN8hmO9SuC7yOvAe8703THf5Agzwt0SzPUo/hfs1IpVXGto7lYdaElWG
 OJ9xtxyiyzKTH9ZE6qlImAMILkNq0FQ8HOoF/gO3hi72AncaLRS03+q5mLWCyieSpK
 LcMoHzj4VIBX9sEga4xY1L5f8tgpOwJOm1XguAxV01DZkYP3mJCuvzMiwLtAfQYc15
 P1BwsnGcystEr7H5Muc6zv4/Ho9G0pGokiCkqIMdMWz6Nnj4XWwgUUnuQl9mkcF2TH
 l823Zz8SqsSwQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 6AF235309B;
 Sat, 12 Dec 2026 20:45:55 +0000 (UTC)
From: Ronald Claveau via B4 Relay
 <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Sat, 12 Dec 2026 21:45:08 +0100
Subject: [PATCH RFC/RFT v2 11/18] dt-bindings: display: amlogic,meson-vpu:
 add clocks and clock-names
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-aml_pll_clock-v2-11-e23b60e8a3d8@aliel.fr>
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
In-Reply-To: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jian Hu <jian.hu@amlogic.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3881;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=t01ixxFQfzgIyk+n+AFSk6Y8eiRu8T7l3nxFdVUwrKI=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bsptL9s3s83jI9cP2z++bW2M+L9fmX7K/iqXzto3Uno
 riBqyC0o4SFQYyLQVZMkaV/ruWJd5ePnvm6Rz0FZg4rE8gQBi5OAZjIvFiG7xlRT7JDplxa/2fT
 Y1uxDIX79s396jt5J5oUC3Y+dSxsZvgrL5DHey/eMl8gyXrdSz/2lhcMnPO9Ck/ZplnfaLkRI8A
 IAA==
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Add the "clocks" and "clock-names" properties describing the 25 clocks
the driver selects, reparents and gates depending on the output (CVBS
or HDMI) and the video mode, and make them required since the hardware
always has them.

The driver keeps looking the clocks up directly in the clock controller
node when the properties are absent, so older DTs keep working.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 .../bindings/display/amlogic,meson-vpu.yaml        | 49 ++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml b/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml
index 3ae45db85ea7..98f955b2a9dc 100644
--- a/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml
+++ b/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml
@@ -74,6 +74,37 @@ properties:
       - const: vpu
       - const: hhi
 
+  clocks:
+    maxItems: 25
+
+  clock-names:
+    items:
+      - const: vclk_sel
+      - const: vclk_div
+      - const: vclk_div1
+      - const: vclk_div2
+      - const: vclk_div4
+      - const: vclk_div6
+      - const: vclk_div12
+      - const: vclk2_sel
+      - const: vclk2_div
+      - const: vclk2_div1
+      - const: cts_enci_sel
+      - const: cts_encp_sel
+      - const: cts_vdac_sel
+      - const: hdmi_tx_sel
+      - const: cts_enci
+      - const: cts_encp
+      - const: cts_vdac
+      - const: hdmi_tx
+      - const: hdmi_pll_dco
+      - const: hdmi_pll_od
+      - const: hdmi_pll_od2
+      - const: hdmi_pll
+      - const: vid_pll
+      - const: vid_pll_sel
+      - const: vid_pll_div
+
   interrupts:
     maxItems: 1
 
@@ -109,6 +140,8 @@ properties:
 required:
   - compatible
   - reg
+  - clocks
+  - clock-names
   - interrupts
   - port@0
   - port@1
@@ -120,10 +153,26 @@ additionalProperties: false
 
 examples:
   - |
+    #include <dt-bindings/clock/gxbb-clkc.h>
+
     vpu: vpu@d0100000 {
         compatible = "amlogic,meson-gxbb-vpu", "amlogic,meson-gx-vpu";
         reg = <0xd0100000 0x100000>, <0xc883c000 0x1000>;
         reg-names = "vpu", "hhi";
+        clocks = <&clkc CLKID_VCLK_SEL>, <&clkc CLKID_VCLK_DIV>, <&clkc CLKID_VCLK_DIV1>,
+                 <&clkc CLKID_VCLK_DIV2>, <&clkc CLKID_VCLK_DIV4>, <&clkc CLKID_VCLK_DIV6>,
+                 <&clkc CLKID_VCLK_DIV12>, <&clkc CLKID_VCLK2_SEL>, <&clkc CLKID_VCLK2_DIV>,
+                 <&clkc CLKID_VCLK2_DIV1>, <&clkc CLKID_CTS_ENCI_SEL>, <&clkc CLKID_CTS_ENCP_SEL>,
+                 <&clkc CLKID_CTS_VDAC_SEL>, <&clkc CLKID_HDMI_TX_SEL>, <&clkc CLKID_CTS_ENCI>,
+                 <&clkc CLKID_CTS_ENCP>, <&clkc CLKID_CTS_VDAC>, <&clkc CLKID_HDMI_TX>,
+                 <&clkc CLKID_HDMI_PLL_DCO>, <&clkc CLKID_HDMI_PLL_OD>, <&clkc CLKID_HDMI_PLL_OD2>,
+                 <&clkc CLKID_HDMI_PLL>, <&clkc CLKID_VID_PLL>, <&clkc CLKID_VID_PLL_SEL>,
+                 <&clkc CLKID_VID_PLL_DIV>;
+        clock-names = "vclk_sel", "vclk_div", "vclk_div1", "vclk_div2", "vclk_div4", "vclk_div6",
+                      "vclk_div12", "vclk2_sel", "vclk2_div", "vclk2_div1", "cts_enci_sel", "cts_encp_sel",
+                      "cts_vdac_sel", "hdmi_tx_sel", "cts_enci", "cts_encp", "cts_vdac", "hdmi_tx",
+                      "hdmi_pll_dco", "hdmi_pll_od", "hdmi_pll_od2", "hdmi_pll", "vid_pll", "vid_pll_sel",
+                      "vid_pll_div";
         interrupts = <3>;
         #address-cells = <1>;
         #size-cells = <0>;

-- 
2.56.1


