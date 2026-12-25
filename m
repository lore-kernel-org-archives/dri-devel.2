Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C946606A31F
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 07:30:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bSM42D6b
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7275310E267;
	Fri, 25 Dec 2026 07:30:17 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B3A5610E267
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 07:30:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5687443BCF;
 Fri, 25 Dec 2026 07:30:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDA961F000DA;
 Fri, 25 Dec 2026 07:30:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798183811;
 bh=wywnpu0RMbv7zviq+07qZKOpIVFMuzvdUV+HNJi+8iE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=bSM42D6bd6K+mYzWO9ohxwpyFgOAg5OK9WEiiQ77XgHQziMICyURfZp7o9GLTO/sK
 X4YCNjEM7b8DAcSnOG6ucC6vLi5m/7ENWGw/50eVjzGKlnPAh3Jkc78WZ/hgeo+x2I
 GMBh/l4xtQuLEJMGD+ktsLolFIu5LWJz81Pth4fTGt07T7V+1qt4prB6IcbPpJKW2O
 uSFLz+MMGGAl8KHbLy+B8GQlZmGCuHuXK/80i9JsyvrCknIx8HGGWuirEhG5X8erdK
 rsQSDz/Mu05V36olPIvGkJZ7lbhuQMEYq4nf66t8HtxNPhc1R79phHgi69hEXLUBrN
 80Dll6esyElHQ==
Message-ID: <sashiko-outbox-287982@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/4] dt-bindings: display: panel: Document LG
 LH500WX1-SD03 properly
To: "Alexandre Hamamdjian" <azkali.limited@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-tegra@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261225-lg-lh500wx1-panel-v3-1-bba2e4f7432e@gmail.com>
References: <20261225-lg-lh500wx1-panel-v3-0-bba2e4f7432e@gmail.com>
 <20261225-lg-lh500wx1-panel-v3-1-bba2e4f7432e@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 07:30:10 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: display: panel: missing reg in required for
  lg,lh500wx1-sd03
--

commit e93b1e9f645ebdd1fb22927ff1744c63cf68543a
Author: Alexandre Hamamdjian <azkali.limited@gmail.com>

dt-bindings: display: panel: Document LG LH500WX1-SD03 properly

This commit moves the LG LH500WX1-SD03 DSI panel out of
panel-simple-dsi.yaml into its own DT binding schema with separate
vdd-supply and vcc-supply regulators and an optional reset-gpios
property.

> diff --git a/Documentation/devicetree/bindings/display/panel/lg,lh500wx1-=
sd03.yaml b/Documentation/devicetree/bindings/display/panel/lg,lh500wx1-sd0=
3.yaml
> new file mode 100644
> index 0000000000000..ab56fbab63665
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/display/panel/lg,lh500wx1-sd03.ya=
ml

[ ... ]

> +required:
> +  - compatible
> +  - vdd-supply
> +  - vcc-supply

[Severity: Low]
Should reg be listed in required right after compatible?

panel-simple-dsi.yaml previously required reg for lg,lh500wx1-sd03, and
mipi_dsi_host_register() skips DSI child nodes that lack a reg property.
Omitting reg from required lets an invalid panel node without a DSI virtual
channel pass schema validation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-lg-lh500wx=
1-panel-v3-0-bba2e4f7432e@gmail.com?part=3D1
