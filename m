Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C891606A31D
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 21:27:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mx+P15bj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 997A810E176;
	Sun, 13 Dec 2026 21:27:27 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9EAFD10E176
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 21:27:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D41DA600E9;
 Sun, 13 Dec 2026 21:27:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A8EF1F00936;
 Sun, 13 Dec 2026 21:27:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797197240;
 bh=P0anwq1KBP13C1uYH15xhLWd2XtghUG9COkZMFtx63w=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=mx+P15bjTWPL/iAnxn2tibUN+/TJ9k3+lx+XDN9tkMjz/XS5x0skFSCs5dNzx6B+k
 ncfhHcOMXeQSCSvAks+jbf9ENPsPA7YHCTdBui1Oq/1E3aOu7a1R+BX5mLD9tgO9YX
 RyVWNLRYjcvpMaBNgMzMtwB2qZxurC1w6KXZlJXTZGvwwt0m6B09sH8eMOiABm36hK
 NLEubei+4TS5IZYCTy+ky6S/uQPr9xDDBU/+dAVXaSUmjab3NyK04tOFUbWdXsIG9+
 lbSgOp54RJheGyHfVP0enE8zb+a7NfAckS1L6v/rVAXzSjQWScehdxy6uXHswCq3I6
 YL1pfEcMx4Obw==
Message-ID: <sashiko-outbox-267285@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/2] dt-bindings: display: panel: novatek,nt36672a:
 Add NT36525 CSOT panel
To: =?utf-8?b?QWRpbCBIw7xzcmV2IFRlcGU=?= <tadilhusrev@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-nt36525-v6-1-3f77e955d590@gmail.com>
References: <20261214-nt36525-v6-0-3f77e955d590@gmail.com>
 <20261214-nt36525-v6-1-3f77e955d590@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 21:27:19 +0000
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
- [Low] dt-bindings: panel: inaccurate active-high reset polarity for
  Tianma panel
--

commit cc12ae11d7d6b63d6a47a0ba4586d47f2c4328a5
Author: Adil H=C3=BCsrev Tepe <tadilhusrev@gmail.com>

dt-bindings: display: panel: novatek,nt36672a: Add NT36525 CSOT panel

This commit adds the Samsung Galaxy XCover5 CSOT NT36525 DSI panel to the
Novatek NT36672A binding and makes the port property required only for the
NT36672A panel.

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
Is the reset line actually active high for the Tianma panel?

The only in-tree user (sdm845-xiaomi-beryllium-common.dtsi, inherited by
sdm845-xiaomi-beryllium-tianma.dts) sets reset-gpios to GPIO_ACTIVE_LOW.
In panel-novatek-nt36672a.c, nt36672a_panel_power_on() asserts reset with
1 and releases it with 0, matching active-low semantics and panel-common.ya=
ml.

A board DTS following this description for the Tianma panel would configure
GPIO_ACTIVE_HIGH and hold reset asserted during init and normal operation.
Since both panels use an active-low reset, this description can drop the
per-panel polarity split (and the Tianma example still has GPIO_ACTIVE_HIGH=
).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-nt36525-v6=
-0-3f77e955d590@gmail.com?part=3D1
