Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BC42606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 11:05:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mzKwDBqM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A474710EBD2;
	Thu, 24 Dec 2026 11:05:50 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EDDB310EBD2
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 11:05:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7617A429C5;
 Thu, 24 Dec 2026 11:05:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C6951F000DA;
 Thu, 24 Dec 2026 11:05:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798110337;
 bh=XGU8pPyENasBWaP7fAZVZq8qpRISccyZCSLcZVVN8s8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=mzKwDBqMJxr2ccy/6tdsNFber5Fs/vf8i24ZcE4dUgFt/qvanwAa6e9xc3tha4w3s
 zRgU11oqIuhoyYubWSw9xLCFljrNO4g33kOeXBT31OAGa1s6Ut10tvVZgxopXOWiLG
 PlVgSe9YLTdWlDpO5RJsjlLWzoot62QwCCzX9Xu1/SA1ipO841Fr6Pj+BnFAo8Uua4
 BecWWA3mJ5RXcvEGVPFcXPxRtCaXzpu3XksyQ+pAjNsYnTraJsQHhliRzKotmJcAZu
 eMFcVrgvTjTrsbB/VrC6Z6i810+gVEPjaYKNf28K9mOSo8/WFtxVEiVMdBBlWYwgf2
 pvTlm0S/yyLdQ==
Message-ID: <sashiko-outbox-287220@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] dt-bindings: display: panel: add optional
 wled-supply
To: "Arpit Saini" <arpit.saini@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261224-wled-supply-series-v3-1-4ba7851bb5b0@oss.qualcomm.com>
References: <20261224-wled-supply-series-v3-0-4ba7851bb5b0@oss.qualcomm.com>
 <20261224-wled-supply-series-v3-1-4ba7851bb5b0@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 11:05:36 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: ili7807s: inverted wled-supply description and
  ABI name
- [Medium] dt-bindings: ili7807s: wled-supply models WLED enable GPIO
  despite v1 NAK
--

commit badb0ca239241ac83b28daf389932e81fa506241
Author: Arpit Saini <arpit.saini@oss.qualcomm.com>

dt-bindings: display: panel: add optional wled-supply

This commit documents an optional wled-supply regulator property in the
Ilitek ILI7807S DSI panel binding to gate an external WLED backlight
driver when brightness is controlled over MIPI DCS.

> diff --git a/Documentation/devicetree/bindings/display/panel/ilitek,ili78=
07s.yaml b/Documentation/devicetree/bindings/display/panel/ilitek,ili7807s.=
yaml
> index ba8c5bbf8ffc4..eeb15da4895d5 100644
> --- a/Documentation/devicetree/bindings/display/panel/ilitek,ili7807s.yaml
> +++ b/Documentation/devicetree/bindings/display/panel/ilitek,ili7807s.yaml
> @@ -34,6 +34,10 @@ properties:
>      description: Negative LCD bias supply (AVEE), typically -5.5V
>        (range -6.3V to -4.5V)
> =20
> +  wled-supply:
> +    description: Supply for the external WLED driver that powers the pan=
el
> +      backlight, in case brightness is managed over DCS
> +
>  required:
>    - compatible
>    - reg

[Severity: Medium]
As reported by Krzysztof Kozlowski on v1 [1], should the external WLED
driver's enable GPIO (LCD_BKLT_EN) be modeled as a regulator supply on the
ILI7807S panel binding at all?

This enable pin belongs to a separate external backlight IC rather than a
supply pin on the panel controller, so encoding it as wled-supply bakes a
board-level workaround into permanent DT ABI.

The external backlight IC can instead be modeled as a backlight device
referenced via the backlight phandle inherited from panel-common.yaml, with
driver or framework changes to pair it with DCS brightness.

[Severity: Medium]
Does the description of wled-supply invert the supply topology?

Panel *-supply properties describe power rails entering the panel itself,
whereas "Supply for the external WLED driver" describes the input rail
feeding the external IC rather than the backlight power rail delivered to
the panel.

In addition, the name wled-supply bakes a board-specific external component
name into permanent DT ABI instead of a panel-centric name such as
bl-supply (as used in himax,hx83121a.yaml).

The schema also allows wled-supply alongside the backlight phandle
inherited from panel-common.yaml without stating their relationship, even
though ili7807s_probe() only uses the DCS backlight path when backlight is
absent.

[1] https://lore.kernel.org/r/20261001-private-wooden-chachalaca-51aa57@quo=
ll

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-wled-suppl=
y-series-v3-0-4ba7851bb5b0@oss.qualcomm.com?part=3D1
