Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5507C606A339
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 10:15:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YW9dSkzA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BB79B10E4B8;
	Sun, 13 Dec 2026 10:15:32 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6BE5410E4B8
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 10:15:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BD8AF60EEB;
 Sun, 13 Dec 2026 10:15:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E18531F00936;
 Sun, 13 Dec 2026 10:15:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797156925;
 bh=8foO2RX54TDb6fE4I0V4BrRbx/uIEQ0fP/Icql0jS/U=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=YW9dSkzAKM2iXJqYWzJtH3SO6Z96s8tuDd4xUTLAuN19WLP6okZpia2vCef9yg0+w
 U4/26EDlzc9yMnBFwKxCKunrm16EJq2AOVEEJALob+ucQpW1xo+cZzE4/FYyeFFPsk
 oXEQuwGRQoEJu4O3Gz/JfPdBoIbBD3+o9wsHRdzlp/1L7lTxTQ6q6SBniSlOyt5cpG
 qJrf7xcJEqifGSkCHj3er3ZQkeWCD5FrI3FOIO6rPkARyqEnWAMgR9rzUiS7pblUci
 ymMu0c/0zeJgiM1k/PHI6mak3MO7rHmwAucQetc9wM49IpHowFj9LDbY9rIcQc5dYN
 bteEjpx9XfzEA==
Message-ID: <sashiko-outbox-266618@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 05/22] dt-bindings: phy: add the Amlogic T7 HDMI TX PHY
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 mfd@lists.linux.dev, linux-phy@lists.infradead.org, robh@kernel.org,
 conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org,
 olteanv@gmail.com, lee@kernel.org
In-Reply-To: <20261213100421.907799-6-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
 <20261213100421.907799-6-tanure@linux.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 10:15:24 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: phy: amlogic,t7-hdmi-tx-phy omits resets for
  RESET_HDMITXPHY
--

commit 161ccf6905fc1cfa07f3e0f93089d16c0867c8e2
Author: Lucas Tanure <tanure@linux.com>

dt-bindings: phy: add the Amlogic T7 HDMI TX PHY

This commit adds a Device Tree binding schema for the Amlogic T7 HDMI TX
PHY as a standalone device node.

> diff --git a/Documentation/devicetree/bindings/phy/amlogic,t7-hdmi-tx-phy=
.yaml b/Documentation/devicetree/bindings/phy/amlogic,t7-hdmi-tx-phy.yaml
> new file mode 100644
> index 0000000000000..8fe27b1b31d9c
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/phy/amlogic,t7-hdmi-tx-phy.yaml
> @@ -0,0 +1,39 @@

[ ... ]

> +properties:
> +  compatible:
> +    const: amlogic,t7-hdmi-tx-phy
> +
> +  reg:
> +    maxItems: 1
> +
> +  "#phy-cells":
> +    const: 0
> +
> +required:
> +  - compatible
> +  - reg
> +  - "#phy-cells"
> +
> +additionalProperties: false

[Severity: Medium]
Should this binding include a resets property for RESET_HDMITXPHY?

arch/arm64/boot/dts/amlogic/amlogic-t7-reset.h defines RESET_HDMITXPHY
alongside RESET_HDMITX_CAPB3 and RESET_HDMITX, and on earlier Amlogic SoCs
meson_dw_hdmi_init() pulses the hdmitx_phy reset line in addition to the
internal PHY soft reset bit.

Because additionalProperties is false, T7 devicetrees cannot supply
RESET_HDMITXPHY to this node without failing dt_binding_check.  Once the
binding is merged, requiring the reset later for cold boot or
suspend/resume recovery would break compatibility with existing DTBs.

If RESET_HDMITXPHY belongs on this PHY rather than the T7 HDMI TX
controller node, it should be described here before locking down the DT
ABI.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213100421.9077=
99-1-tanure@linux.com?part=3D5
