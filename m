Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F855606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 21:59:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F3gTVfCx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8636910EDE9;
	Thu, 10 Dec 2026 21:59:33 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A8C6D10EDDA
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 21:59:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6F816403F1;
 Thu, 10 Dec 2026 21:59:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 402271F0092B;
 Thu, 10 Dec 2026 21:59:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796939966;
 bh=2w+Jev5uzAMFFcz/8W4Y2mqBzoNJarnu0hwfsaQw4+A=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=F3gTVfCxMzzsQUscjZKnmwWx97q2HSbmSJ4vxy1Xw+PMsEveLoGXhqYv8RB1wY4d6
 0BnGD8VgLKPKHGlbtTTQL9mn2VV1b9tSsBbL8ivj6RTq4yluzApUG9g/h84VEUGJos
 guwdJkwoXQnDwMkdvDfq4+huKzEld5PCv+s6UmgyHOh9EsgcoLNSwLWqRTg3/8LOAm
 B1fgLH+O+exBf+DhPJ23OKZD5tYRQq6Rtm5RfE+VGv7DYMeaJmQT7G0BYk9MmJYf8D
 ferRBRL6jldABbvGQM34Obk4hfQe24NhMsh3rADg73F4Ne5RIIANfnpQPxu+zdhpI5
 C74kpG4wqJ7+Q==
Message-ID: <sashiko-outbox-262133@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/4] drm/bridge: ite-it66121: check for read errors
 reading IDs
To: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261210-drm-ite-it66121-log-probe-errors-v3-1-aa52866e5416@bootlin.com>
References: <20261210-drm-ite-it66121-log-probe-errors-v3-0-aa52866e5416@bootlin.com>
 <20261210-drm-ite-it66121-log-probe-errors-v3-1-aa52866e5416@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 21:59:25 +0000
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/bridge: ite-it66121: missing Fixes trailer on bug-fix commit
--

commit d093eabd98b017fd0ea0a4aef3c7d8bd5c7c9eab
Author: Luca Ceresoli <luca.ceresoli@bootlin.com>

> drm/bridge: ite-it66121: check for read errors reading IDs
>
> it66121_probe() calls regmap_read() four times to read the vendor and
> device ID registers, without error checking. This leads to silently
> continuing using invalid ID values when any of the reads fail (which has
> happened and is being fixed [0]).
>
> Adding error checking on all 4 regmap_read()s would be annoying, so switch
> to regmap_bulk_read().
>
> [0] https://lore.kernel.org/lkml/20261105-drm-ite-it66121-fix-reset-v2-1-=
02039d66af29@bootlin.com/
>
> Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

[Severity: Low]
This fixes the unchecked regmap_read() calls in it66121_probe() that were
introduced with the driver.  Should this include:

  Fixes: 988156dc2fc9 ("drm: bridge: add it66121 driver")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-drm-ite-it=
66121-log-probe-errors-v3-0-aa52866e5416@bootlin.com?part=3D1
