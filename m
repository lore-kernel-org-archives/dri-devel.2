Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69FD8606A6AB
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 10:12:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XnQfwclA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D1CD210E2E6;
	Sun, 13 Dec 2026 10:12:02 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D68C910E2E6
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 10:11:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2B97260C9E;
 Sun, 13 Dec 2026 10:11:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A9311F01562;
 Sun, 13 Dec 2026 10:11:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797156715;
 bh=JvmkqU/nsUQ+2DBUEKIAbMggI4ONEsF1fr48Toxdd9E=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=XnQfwclAEFWwUSoFwL1Oh/5GfzD0tLBp1QotigFN5vv+osMJpaPNNitopSo/DR6ul
 5cK+8C3ge3AuiTj5DHCJOHISrmiMq52zLJZZThOgBbRy1FasFaoo21U1d4JJDJR7TK
 RJdzr1XT4fdCXOlFaGWZT8JE8xy96F17an4wFBV36YeP2kuJUWe9aXDp8efjpRf2og
 s+DzKxOcvjD711Aq2ryHDtRyEMglK3hZzvMvyJZ6o0oa0IRrDvHxnLTgNjTqRVc2Aa
 UQDaox8jddUyKVjrIdzwJlNY+rToNjsBeOJWTVAXI+6yuIZYzfMbaX4PUv4hpiUTpI
 ZRq94CH0Ea2eA==
Message-ID: <sashiko-outbox-266610@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 13/22] dt-bindings: display: amlogic: add the T7 VPU
 and HDMI TX
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 mfd@lists.linux.dev, linux-phy@lists.infradead.org, robh@kernel.org,
 conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org,
 olteanv@gmail.com, lee@kernel.org
In-Reply-To: <20261213100421.907799-14-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
 <20261213100421.907799-14-tanure@linux.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 10:11:54 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dt-bindings: display: monolithic T7 VPU/HDMI node straddles
  apb4, omits ports
- [Medium] dt-bindings: display: amlogic,secure-monitor conflicts with
  thermal schema
- [Low] dt-bindings: display: interrupts listed before clocks in
  amlogic,t7-vpu-hdmi
--

commit 5a1ca2ff89597ef0397fbafcf367a39cecc0d462
Author: Lucas Tanure <tanure@linux.com>

dt-bindings: display: amlogic: add the T7 VPU and HDMI TX

This patch adds a Device Tree binding schema for the Amlogic T7 Video
Processing Unit and HDMI transmitter in a single node, and registers the
file in MAINTAINERS.

> diff --git a/Documentation/devicetree/bindings/display/amlogic,t7-vpu-hdm=
i.yaml b/Documentation/devicetree/bindings/display/amlogic,t7-vpu-hdmi.yaml
> new file mode 100644
> index 0000000000000..748614e7fa2ae
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/display/amlogic,t7-vpu-hdmi.yaml
> @@ -0,0 +1,179 @@

[ ... ]

> +properties:
> +  compatible:
> +    const: amlogic,t7-vpu-hdmi
> +
> +  reg:
> +    items:
> +      - description: VPU registers
> +      - description: HDMI transmitter top registers
> +      - description: HDMI transmitter core registers
> +
> +  reg-names:
> +    items:
> +      - const: vpu
> +      - const: hdmitx_top
> +      - const: hdmitx_cor

[Severity: Medium]
Should the VPU and HDMI transmitter be split into separate nodes connected
by OF graph ports rather than combined into one node?

In arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi, apb4: bus@fe000000 owns
0xfe000000..0xfe480000.  Placing hdmitx_top (0xfe300000) and hdmitx_cor
(0xfe380000) in a soc child node alongside vpu (0xff000000) overlaps apb4
from outside the bus.

The two blocks also have separate clocks, interrupts, resets, and an
HDMI-only PHY and audio DAI, while amlogic,t7-pwrc.h defines MIPI-DSI and
eDP power domains for other VPU outputs.

Finally, unevaluatedProperties: false with no port or ports properties
rejects board DTS nodes linking the output to an hdmi-connector or bridge.
Splitting VPU and HDMI TX onto their respective buses with OF graph ports,
matching amlogic,meson-vpu.yaml, avoids locking in a broken DT ABI.

> +
> +  interrupts:
> +    items:
> +      - description: ENCP vsync
> +      - description: HDMI transmitter hot plug
> +
> +  interrupt-names:
> +    items:
> +      - const: vsync
> +      - const: hpd
> +
> +  clocks:

[Severity: Low]
DT bindings follow the canonical property order with clocks and clock-names
before interrupts and interrupt-names.  Here interrupts and interrupt-names
precede clocks and clock-names in properties, required, and the example
node.

[ ... ]

> +  amlogic,secure-monitor:
> +    $ref: /schemas/types.yaml#/definitions/phandle
> +    description:
> +      Secure monitor that selects the video encoder of the HDMI
> +      transmitter.

[Severity: Medium]
Does redefining amlogic,secure-monitor as a bare phandle conflict with
Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml?

That schema defines amlogic,secure-monitor as a 2-cell phandle-array (used
as <&sm 1> in amlogic-t7.dtsi), so defining it as a phandle here causes a
global dtschema type conflict that breaks dt_binding_check.  Using
secure-monitor, as in nvmem/amlogic,meson-gxbb-efuse.yaml, avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213100421.9077=
99-1-tanure@linux.com?part=3D13
