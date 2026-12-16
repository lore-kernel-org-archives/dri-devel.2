Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1076606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:47:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=U9sORPxl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3146310E398;
	Wed, 16 Dec 2026 16:47:51 +0000 (UTC)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6220010E398
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 16:47:44 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 2D4614E419E7
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 16:47:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 022FC60887;
 Wed, 16 Dec 2026 16:47:43 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id F20DD103C105B; Wed, 16 Dec 2026 17:47:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797439662; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=HcoH5dM2xgB9ePFTMVZo9E93W9NDL4byTl0kKLUFDLI=;
 b=U9sORPxlOaUga+IiAhp9nYU8q6B+vg2RipBmjo7y3ggERgR2oBg89k1Fm/Q9jpTCbXDHOo
 RwaB8KJsusDWhujJcNaQHNGqrXPldNc2bzd+OHH1B/3XzMV3L0dOEVudqONTIHL95yMw5B
 0ZqluzYfHIfLpAcrxlbbN5t557EeVicZJgkvxcRvJ1d9ahirKO7xNRCer90L9C0MgStVto
 ZuBvO+BGPIW0mryUxkceceKrZABaB9lQGUBK3IlvjBnxjJUrZgkOkQrNbdbmVl8oYedIom
 Ls9TquFAvEVKOZ72+XSzZWptxTdQtLl2nDTtDWEyF6LEF5Lc7BXZMsN0YB4iYg==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
Subject: Re: [PATCH v3 05/21] phy: cadence-torrent: rename symbols to prepare
 for rewrite
Date: Wed, 16 Dec 2026 17:47:39 +0100
Message-ID: <RmRrup0ISyGd-U5bPpaLvw@bootlin.com>
In-Reply-To: <sashiko-outbox-261530@kernel.org>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-5-2ccdd4be45dd@bootlin.com>
 <sashiko-outbox-261530@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-Last-TLS-Session-Version: TLSv1.3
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thursday, December 10, 2026 at 4:59=E2=80=AFPM, sashiko-bot@kernel.org w=
rote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] phy: cadence-torrent: commit message contradicts diff on moved
>   helpers
> --
>=20
> commit 8282713248a559f6715551dab3399b398bcc2861
> Author: Benjamin Robin <benjamin.robin@bootlin.com>
>=20
> phy: cadence-torrent: rename symbols to prepare for rewrite
>=20
> This commit renames structs, fields, and functions in the Cadence Torrent
> PHY driver to shorter tp_ names and adds section-header banners in
> preparation for a driver rewrite.
>=20
> > Move clock-provider, reset, power management, port configuration and
> > DisplayPort helpers into functional groups to make subsequent changes
> > easier to follow.
>=20
> [Severity: Low]
> Is this paragraph accurate about what the patch moves?

The commit message is indeed no longer accurate.

> None of the clock-provider, reset (tp_of_get_reset()), power management
> (tp_suspend_noirq(), tp_resume_noirq()), or port configuration
> (tp_phy_init(), cdns_torrent_phy_configure_multilink()) helpers are
> relocated in this commit.
>=20
> The only code moves are relocating the three refclk struct definitions
> and shifting tp_dptx_wait_pma_cmn_ready() above tp_dp_run(), alongside
> inserting four section-header banners.
>=20
> Later patches in the series (commit "phy: cadence-torrent: unify link
> configuration in the probe" and commit "phy: cadence-torrent: rewrite
> Torrent PHY driver") finish reorganizing the file, so this commit message
> should describe only what this patch actually moves.

This will be fixed in v4

=2D-=20
Benjamin Robin, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com



