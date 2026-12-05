Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86244606A32D
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 03:32:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DzcYtI/v
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EF90310E12A;
	Sat,  5 Dec 2026 03:32:33 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CA8CD10E1EB
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 03:32:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9449960A06;
 Sat,  5 Dec 2026 03:32:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D0E41F0092B;
 Sat,  5 Dec 2026 03:32:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796441546;
 bh=Vyu4cAUGX1X3aoxyofHsQHr4eqpxhVlQGSwv0ZookeE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=DzcYtI/vCCsU2SKdP2AbTSv3+z//zI3Z52nrZrQNvDzahffCUopKlI3EiWh1we3gv
 mFig64zMsDEaJ3OzHXkXbBQIk2lOEPXYnf+QpfiS58jHgpnits0R5M84iVrCIUWUvW
 DnF19tfIqwPGJPaV8o4GQXQD65f+QxzuV2inQS92q/fbGHVXhQRtgclREfBcRNI+bI
 LhHe6NGLkZZ918kbM0J3YGtUgRGKtypMIFav+i6PbV7hmh2bNfF5CjMxhQd2JyjCdn
 U+7K41bgq2rMppuzWbRVWUajqip2XgjHO7V9YwIL/UaCN0jsFM0odf7k120c0TbW9+
 OSLicpXW+s30w==
Message-ID: <sashiko-outbox-250984@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/2] dt-bindings: display: panel: novatek,nt36672a:
 Add NT36525 CSOT panel
To: =?utf-8?b?QWRpbCBIw7xzcmV2IFRlcGU=?= <tadilhusrev@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261205-nt36525-v5-1-8c3f07ee3311@gmail.com>
References: <20261205-nt36525-v5-0-8c3f07ee3311@gmail.com>
 <20261205-nt36525-v5-1-8c3f07ee3311@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 03:32:25 +0000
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: panel: inaccurate active-high reset polarity for
  Tianma panel
--

commit be90f8e4429d4afbd5be8d48dedae0be27654ffe
Author: Adil H=C3=BCsrev Tepe <tadilhusrev@gmail.com>

dt-bindings: display: panel: novatek,nt36672a: Add NT36525 CSOT panel

This commit extends the Novatek NT36672A panel DT binding to also cover
the NT36525-based CSOT panel used in the Samsung Galaxy XCover5, making
the port property required only for NT36672A.

> diff --git a/Documentation/devicetree/bindings/display/panel/novatek,nt36=
672a.yaml b/Documentation/devicetree/bindings/display/panel/novatek,nt36672=
a.yaml
> index 5d16d85117254..b7e077e0f4835 100644
> --- a/Documentation/devicetree/bindings/display/panel/novatek,nt36672a.ya=
ml
> +++ b/Documentation/devicetree/bindings/display/panel/novatek,nt36672a.ya=
ml

[ ... ]

> @@ -35,7 +39,8 @@ properties:
>    reset-gpios:
>      maxItems: 1
>      description: phandle of gpio for reset line - This should be 8mA, gp=
io
> -      can be configured using mux, pinctrl, pinctrl-names (active high)
> +      can be configured using mux, pinctrl, pinctrl-names. Active high f=
or the
> +      Tianma panel, active low for the Samsung Galaxy XCover5 panel.

[Severity: Low]
Is the reset-gpios polarity for the Tianma panel actually active high?

The only in-tree user of tianma,fhd-video
(sdm845-xiaomi-beryllium-common.dtsi) specifies GPIO_ACTIVE_LOW.  In
panel-novatek-nt36672a.c, nt36672a_panel_power_on() asserts reset with 1
and releases it with 0 before init, matching active-low reset semantics.

Following the documented active-high polarity would leave the Tianma
panel held in reset during initialization.  Since panel-common.yaml
already defines reset-gpios as active low, both panels share the same
polarity and this distinction can be dropped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205-nt36525-v5=
-0-8c3f07ee3311@gmail.com?part=3D1
