Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44A72606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 16:00:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R53p1GC7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9F94B10FC89;
	Tue,  8 Dec 2026 16:00:46 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CC58910FC91
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 16:00:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8794F43ECA;
 Tue,  8 Dec 2026 16:00:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 595B71F00936;
 Tue,  8 Dec 2026 16:00:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796745640;
 bh=xNzPR1EK26/Pzt/y9FW6dm87SWqz0Do4oy2L/8lfpRc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=R53p1GC7WhH2Dnq7HjFcoPOVP83n26OGBt3S/OH00OHixc4ROax/jslIKk50hwIvk
 RgAIMpDIUooc5NYfyrsR9WoBFxvy+H3KqrsBzav3DFx4rZ2wq1DCGlJfl3R+x8R4ni
 aINt5h7127HZquSy6IPb3hD0eOwbyEPgpTLqoxQEZizyhzNSEO37TY5hg7eM8NNNYy
 0nYvoh3Ri/rf/TOrRp4N3gZareAfPCvFy3KRAo2dV/q3K08SYj8to1U5/8yxXiRo9C
 OuCS5kOPoQaNRcBjKyCyFHUxPRBn6uXZ6kh9UZt44AKrcZ84cQ9JRjUze4h1SRldkl
 3n1l2HYnVz5xQ==
Message-ID: <sashiko-outbox-256973@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/nouveau: reject zero/one-sized overlay destinations
To: "Shirong Zhao" <shxzhaosr@163.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261206042755.38-1-shxzhaosr@163.com>
References: <20261206042755.38-1-shxzhaosr@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 16:00:38 +0000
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/nouveau: missing Fixes trailer for nv04_update_plane()
  commit
--

commit 107c7670b2e1992a6cd627fdcada301f4826dd4c
Author: Shirong Zhao <shxzhaosr@163.com>

> drm/nouveau: reject zero/one-sized overlay destinations
>
> The pre-nv50 overlay planes compute
>
>         nv10: NV_PVIDEO_DS_DX =3D (src_w << 20) / crtc_w;
>         nv04: NV_PVIDEO_STEP_SIZE =3D ((src_w - 1) << 11) / (crtc_w - 1);
>
> crtc_w/crtc_h come from the legacy SETPLANE ioctl.  __setplane_check()
> only bounds crtc_w/crtc_h from above, and verify_scaling() compares with a
> strict '<', so crtc_w =3D=3D 0 (nv10: 0/0) and crtc_w =3D=3D 1 (nv04: x/0=
) reach
> the divisions.
>
> Reject a zero destination size in verify_scaling() and a destination
> smaller than 2 pixels in nv04_update_plane().
>
> Fixes: 515de6b27f96 ("drm/nv10/kms: add plane support for nv10-nv40")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shirong Zhao <shxzhaosr@163.com>

[Severity: Low]
Commit 515de6b27f96 ("drm/nv10/kms: add plane support for nv10-nv40") only
introduced nv10_update_plane(), while nv04_update_plane() was added
separately.  Should this also include:

  Fixes: ab9b18a6a13c ("drm/nv04/plane: add support for nv04/nv05 video ove=
rlay")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206042755.38-1=
-shxzhaosr@163.com?part=3D1
