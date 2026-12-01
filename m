Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 347DC606A320
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 09:22:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CQqRS7sm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9FAA389F41;
	Tue,  1 Dec 2026 09:22:12 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4AB8F89F41
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 09:22:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E5FDD4499A;
 Tue,  1 Dec 2026 09:22:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B25A81F000C1;
 Tue,  1 Dec 2026 09:22:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796116926;
 bh=eAo6SBsHPJ3FDaqXvQeHlcgIOnqGBbWjjWLJ66JVIBg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=CQqRS7smaJusjaTkEebL6hrh+qF+fT26mJm4IpRB4Y6lrhlVWSf7OBlsTDVdKB8/V
 LnmrjTDcXDIrMbgt5qC21r3wG76X7GueVhdJOFNylXI/b13K/JTVAj4po+O60Ksm56
 CSshOxiLqJIa8h0FcegPfC2PXhQhJGDPay29KA5xzGW98lqwcpr4b0dMh2VrqwWkv4
 TjqyK+bgOVecVDUnBQEWvVfJIlybeo06I7kM9QnD3kVhQMvbTScRzznfxYkjUiiHFm
 NPkiDdXOA20UoBG8dn/Qm5cY6eOh13fnPPWi8rigOgPEsVSR6ex6EA5F5IaYM4NaCA
 ncDcd1R7Ytsww==
Message-ID: <sashiko-outbox-242967@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] drm/panel: novatek-nt36536: finish setup before
 attaching DSI devices
To: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261201091454.153619-3-xiaqinghuan@mail.ustc.edu.cn>
References: <20261201091454.153619-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261201091454.153619-3-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 09:22:06 +0000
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/panel: novatek-nt36536: missing Fixes trailer for
  novatek_probe() ordering fix
--

commit 0955a3a53c64f23f46eda5271327e507a4ffe431
Author: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

> drm/panel: novatek-nt36536: finish setup before attaching DSI devices
>
> Attaching a DSI device can bind the DRM bridge and immediately prepare
> the panel. Two things must be ready by then: the backlight device, which
> prepare() enables, and the MIPI DSI format/mode flags of every DSI device
> of a dual-DSI panel.
>
> Resolve the backlight before drm_panel_add()/attach, and configure all
> DSI devices in a separate loop before attaching any of them.
>
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

[Severity: Low]
This fixes probe ordering bugs introduced with the driver.  Should this
include:

  Fixes: 75a5dbd1f4f7 ("drm/panel: Add Novatek NT36536 panel driver")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201091454.1536=
19-1-xiaqinghuan@mail.ustc.edu.cn?part=3D2
