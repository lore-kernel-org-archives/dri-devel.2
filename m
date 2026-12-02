Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F59D606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:23:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nKalYxQV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BE5471120A0;
	Wed,  2 Dec 2026 10:23:01 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 11F001120A0
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 10:22:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D617245110;
 Wed,  2 Dec 2026 10:22:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A48BC1F00893;
 Wed,  2 Dec 2026 10:22:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796206975;
 bh=w0tSORU+MFKfcL5D27Oqa1e24f/0gLZYKYZKkIEilMw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=nKalYxQVLbTtgOgHrHSwSGaZnKGjz1Y4K6ptZGck2KSD1c42H9MiMCObhIcRgTY4v
 zo2Rgm9pMldxsAGJMLvN0PyrfpoHW49mcd2koxL/6DiCChTdR/9jEsrBSUr2fROpf1
 hkh7hUnTC8SqDrsj4QlIkj9mpV9xCggNGf2iRVQ3+njftOilM+podf8ON7CGVK80hu
 Ql724xqtuY2goFddX0f81MNBCr9LhMbAPYz0HsMewCQxxOlQ3q/f967jXLpJb8KCdu
 Nb20SjxKZ/+q4nzMHZmI90kqwXaIko4tBSF7izw+SwLp7XWuuXed5JHGFYdwgMhaLI
 RqUOmBrtpbvyg==
Message-ID: <sashiko-outbox-245443@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/ci: re-enable the vkms cursor CRC tests
To: "Oarora Etimis" <oaroraetimis@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261202-vkms-cursor-ci-v1-1-ff0140820268@gmail.com>
References: <20261202-vkms-cursor-ci-v1-0-ff0140820268@gmail.com>
 <20261202-vkms-cursor-ci-v1-1-ff0140820268@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 10:22:55 +0000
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/ci: orphaned kms_cursor_crc panic comments and incomplete
  commit message
--

commit f767573b4b23c9fa9bb31fad98833d5c568b1a0e
Author: Oarora Etimis <oaroraetimis@gmail.com>

drm/ci: re-enable the vkms cursor CRC tests

This commit removes the kms_cursor_crc.* skip and three kms_cursor_crc
expected failures for vkms CI.

> diff --git a/drivers/gpu/drm/ci/xfails/vkms-none-skips.txt b/drivers/gpu/=
drm/ci/xfails/vkms-none-skips.txt
> index afcc09d1683d8..e44157445276e 100644
> --- a/drivers/gpu/drm/ci/xfails/vkms-none-skips.txt
> +++ b/drivers/gpu/drm/ci/xfails/vkms-none-skips.txt
> @@ -3,7 +3,6 @@ kms_invalid_mode@int-max-clock
>  kms_invalid_mode@overflow-vrefresh
> =20
>  # kernel panic seen with kms_cursor_crc tests
> -kms_cursor_crc.*
>  # kms_cursor_crc@cursor-rapid-movement-32x10
>  # Oops: 0000 [#1] PREEMPT SMP NOPTI
>  # CPU: 0 PID: 2635 Comm: kworker/u8:13 Not tainted 6.9.0-rc7-g40935263a1=
fd #1

[Severity: Low]
Should the commented-out kms_cursor_crc kernel panic traces in
vkms-none-skips.txt also be removed?  Deleting only kms_cursor_crc.* leaves
this panic comment block attached to kms_cursor_edge_walk@128x128-right-edge
below it, as well as the second kms_cursor_crc panic block added by
69c0d83f0eea ("drm/ci: uprev IGT") further down in the file.

Also, the commit message mentions that the three subtests pass now, but
dropping kms_cursor_crc.* re-enables the entire kms_cursor_crc suite
(including subtests such as cursor-onscreen-256x256 and
cursor-rapid-movement-128x42 that triggered the recorded panics).  Could the
commit message clarify whether the full kms_cursor_crc suite passes now and
what resolved those panics?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202-vkms-curso=
r-ci-v1-0-ff0140820268@gmail.com?part=3D1
