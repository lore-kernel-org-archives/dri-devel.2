Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B7BE606A68E
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 15:59:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G9nz5O9b
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BFFB210E8B4;
	Thu, 10 Dec 2026 15:59:27 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5FC4010E8B4
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 15:59:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A870762F94;
 Thu, 10 Dec 2026 15:59:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 060F01F0092B;
 Thu, 10 Dec 2026 15:59:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796918360;
 bh=QsdFR5BmmdeJJeZyWtV4Xj5lTEh0NmsNpca8QDkBRSc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=G9nz5O9bqRt4y1BlO9FrdGUycJG1/B9gpH/VQaMO8P1qBy7NR630S6i2ATqcWzn+H
 oGE8+IkFCbXgFVD0Nb8InBuBTmReg9UUogbfTbkktF3Kl1tXpAIf3cfavSSxd8lFnI
 jVbhGSZISpkVNdVy0I3uzrjthLZhxQbrq56G/hM5uzorNoCJg1FLyKgBjPral/ZYIT
 gAYK7HfCwCJOo09tlHI4KOCMjw4DJDWgXrrnIrF88l/OguytzwSQoM9LLxuFaP19ny
 BbWS/PwcfyuM0TW2aK+HmQH7TYKSkSTtWthdKxTkKH7699DYDjoznKujpIxK9Pu0ky
 gR2s3+NKMHphA==
Message-ID: <sashiko-outbox-261530@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 05/21] phy: cadence-torrent: rename symbols to
 prepare for rewrite
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261210-phy-cadence-torrent-ng-v3-5-2ccdd4be45dd@bootlin.com>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-5-2ccdd4be45dd@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 15:59:19 +0000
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] phy: cadence-torrent: commit message contradicts diff on moved
  helpers
--

commit 8282713248a559f6715551dab3399b398bcc2861
Author: Benjamin Robin <benjamin.robin@bootlin.com>

phy: cadence-torrent: rename symbols to prepare for rewrite

This commit renames structs, fields, and functions in the Cadence Torrent
PHY driver to shorter tp_ names and adds section-header banners in
preparation for a driver rewrite.

> Move clock-provider, reset, power management, port configuration and
> DisplayPort helpers into functional groups to make subsequent changes
> easier to follow.

[Severity: Low]
Is this paragraph accurate about what the patch moves?

None of the clock-provider, reset (tp_of_get_reset()), power management
(tp_suspend_noirq(), tp_resume_noirq()), or port configuration
(tp_phy_init(), cdns_torrent_phy_configure_multilink()) helpers are
relocated in this commit.

The only code moves are relocating the three refclk struct definitions
and shifting tp_dptx_wait_pma_cmn_ready() above tp_dp_run(), alongside
inserting four section-header banners.

Later patches in the series (commit "phy: cadence-torrent: unify link
configuration in the probe" and commit "phy: cadence-torrent: rewrite
Torrent PHY driver") finish reorganizing the file, so this commit message
should describe only what this patch actually moves.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-phy-cadenc=
e-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com?part=3D5
