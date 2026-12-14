Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F1C7606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:28:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kVQ30N+P
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 03AFF10F8E0;
	Mon, 14 Dec 2026 17:28:34 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5351210F8DE
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 17:28:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 67C4D6053D;
 Mon, 14 Dec 2026 17:28:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08F4D1F00936;
 Mon, 14 Dec 2026 17:28:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797269296;
 bh=MvmsDSDkr1GaNBlhLhdezF/DoVSh7ikcUQwwjhOn44U=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=kVQ30N+P62GVd7mFedrZDcUGmBqMpqy3XMyQGLKhgi8YNhKEY06NCPoTC9gklDhbW
 E1YvQrlJ3K6tYr/3nAKtoS1ZoazPpvxsomQLgcGA4y7TjYz0msVhq1HjWYT+SYBW0y
 YUWcvJGkqkXdd0LKk5bVLjeS0S0+9PvVg4NfjyiUjUpjy9bTRbWxU7p7hAEj9oqWkD
 EVVljysT76+MMJmAAXKbt3y1RJjmBy38xUSMnEyK5nIGxonSRPJKMrtp9ibwty/it7
 QlrqSAmSuwp0szKTnT4FMxsW/VZBkVWBLNhaAkFdgPtnqe6gVbyngc1DGGDSThKDeW
 SjJaF7S6A5b2w==
Message-ID: <sashiko-outbox-269147@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] backlight: qcom-wled: apply CABC config when strings
 match bootloader
To: "Devon Openheim" <devopenm@proton.me>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261214-b4-wled4-cabc-fix-v1-1-5ba88a2fd006@proton.me>
References: <20261214-b4-wled4-cabc-fix-v1-1-5ba88a2fd006@proton.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 17:28:15 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] backlight: qcom-wled: missing Fixes trailer for wled4_setup()
  bug fix
--

commit eff5c3f194d2441b143970af58173177d9a68225
Author: Devon Openheim <devopenm@proton.me>

> backlight: qcom-wled: apply CABC config when strings match bootloader
>
> In wled4_setup(), when sink_cfg =3D=3D sink_en (because the bootloader
> already enabled the same LED strings), the function returns early after
> wled_auto_detection_at_init() without calling wled4_cabc_config() or
> toggling the sync bit.
>
> Call wled4_cabc_config(wled, wled->cfg.cabc) and
> wled->wled_sync_toggle(wled) before the early return so DT CABC
> configuration takes effect even when the bootloader pre-configured the
> same strings.
>
> Signed-off-by: Devon Openheim <devopenm@proton.me>

[Severity: Low]
This looks like a bug fix for the early return in wled4_setup() skipping
CABC configuration and sync toggling.  Should this include:

Fixes: 03b2b5e86986 ("backlight: qcom-wled: Add support for WLED4 periphera=
l")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-b4-wled4-c=
abc-fix-v1-1-5ba88a2fd006@proton.me?part=3D1
