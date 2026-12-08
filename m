Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB3CD606A334
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 16:00:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nddWVuQa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 47E7010E79A;
	Tue,  8 Dec 2026 16:00:08 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8019710E79A
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 16:00:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BED3161B2A;
 Tue,  8 Dec 2026 16:00:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 655521F0092B;
 Tue,  8 Dec 2026 16:00:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796745601;
 bh=WlCFop7KNSCXnSuM/RXVvURoUhAxMSl6M5Hbphy6mYc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=nddWVuQangMRz7iaJjoapRsH4mbeYEXFqPCCLKoqppIQLHoa85co3PMd5ik883jFy
 rx+D7CDfCQEyhMZVm5V/bOHAValTbxy8NA/C+e0VJdJ1e51j5iSMzx4ATY8w/5rpv7
 sYHZqLlKxLvCJL8LT5Ak9ctv8EtSU511yguwOTQnZ5QY0D8niSCECX291cqlZLiaNx
 rd1chVGQqtUWY6oiJSKtogO3qCpsNj0yDIkWNmQgNsgjrd+B7owDN2nwWOXW3xoeuA
 tmgy63iimjHAiHnkVzh6VjbE3P8fHIrtNfN2MPd0L/YspKB7NSzYnj4OlHFygJpxnD
 sY+MNoevbb9mQ==
Message-ID: <sashiko-outbox-256971@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/rockchip: avoid division by zero in the scaler
 factor helpers
To: "Shirong Zhao" <shxzhaosr@163.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261205022053.19-1-shxzhaosr@163.com>
References: <20261205022053.19-1-shxzhaosr@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 16:00:00 +0000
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
- [Low] drm/rockchip: missing Fixes trailer for commit introducing
  scl_cal_scale2()
--

commit 0b8cd483d78c746232ce4b2dd8fe82f5f21a738c
Author: Shirong Zhao <shxzhaosr@163.com>

> drm/rockchip: avoid division by zero in the scaler factor helpers
>
> scl_cal_scale2() is called unconditionally on the non-ext VOP path
> (including when src =3D=3D dst) and scl_cal_scale() on the scale-up/-down
> path, both dividing by (dst - 1) where dst is the plane destination
> size.  Two reachable cases hit a zero divisor:
>
>  - dst =3D=3D 1 is a legal one-pixel destination, so (dst - 1) is 0.  This
>    is the extreme down-scale; saturate to 0xffff, the maximum 16-bit
>    factor, like vop2_scale_factor() does for dst < 2.
>
>  - scl_cal_scale2() also runs when src =3D=3D dst.  The original formula =
then
>    evaluates to 1 << 12, the fixed-point 1.0 factor for this register
>    (scl_vop_cal_scale() uses 1 << SCL_FT_DEFAULT_FIXPOINT_SHIFT as the
>    no-scale default).  Return that value explicitly so a 1x1 plane no
>    longer computes 0 / 0.
>
> Note the VOP2 driver encodes 1:1 differently (scale factor 0 together
> with a separate SCALE_NONE mode register), so its "return 0" for
> src =3D=3D dst is not the value to use here; the non-ext VOP has no such =
mode
> register and represents 1:1 with 1 << 12.
>
> Fixes: 4c156c21c794 ("drm/rockchip: vop: support plane scale")
> Signed-off-by: Shirong Zhao <shxzhaosr@163.com>

[Severity: Low]
This patch also fixes division by zero in scl_cal_scale2(), which was
added separately from scl_cal_scale().  Should this also include:

  Fixes: 1194fffbb102 ("drm/rockchip: vop: spilt scale regsters")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205022053.19-1=
-shxzhaosr@163.com?part=3D1
