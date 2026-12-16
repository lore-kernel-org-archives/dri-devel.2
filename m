Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32052606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:25:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mq4pD6AL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8765210E825;
	Wed, 16 Dec 2026 07:25:09 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E69EB10E7B0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 07:25:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EDA626216C;
 Wed, 16 Dec 2026 07:25:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92FC11F00936;
 Wed, 16 Dec 2026 07:25:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797405901;
 bh=ywv96bAY3c90hhzX0j7ukzOqrk6U2zX7BxwD5z+lbjQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=mq4pD6ALpQ6J2XfGYjGXJBD5JVUpJDU6LcvjTmhAU5jeYKUkw7q5qFtrcJnL3uQcp
 F0x/+fgFaYERF3S91HUJilxjxNOuFs1eff4Li7DgyEU5ADhQtU54Tzj4xEEhFQc3fR
 OpjZ98eE+r+6Oygavwo0qkmIsdplxeZX+E7NJwmtTZ9Pe0rtL9JrOR06YTXggRUJzN
 Kn24idvHXglMKIZs02VB3nJoUwn4pah4udvVhcMrH3wJFpL8CGqiJVbk8U4DaIZG3S
 bK0Veqda+pKZQWZ5gwG8Rm4qvxP0XoNuMEOBwFuZQ927c0Jb4J4qBlD0il77oFxYNe
 85cndAy9i7CAw==
Message-ID: <sashiko-outbox-272369@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 02/10] drm/bridge: sii902x: Retry enabling TPI mode
 after reset
To: "Sen Wang" <sen@ti.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261216071555.3538537-3-sen@ti.com>
References: <20261216071555.3538537-1-sen@ti.com>
 <20261216071555.3538537-3-sen@ti.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 07:25:01 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/bridge: sii902x: missing Fixes trailer for post-reset TPI
  retry
--

commit 54942764c69f11ae4dfa4ec8b7953dd778e6ee99
Author: Sen Wang <sen@ti.com>

> drm/bridge: sii902x: Retry enabling TPI mode after reset
>
> In certain combinations and spurious conditions, after RESET# goes high,
> sil902x may not recognize a start condition until SCL has cycled through
> a bit (six cycles in testing). Which meant that the first transfer after
>  reset could get NACKed in the meantime.
>
> Therefore add an additional TPI enable write retry if the first fails, as
> it guarantees that the device has become stable after the subsequent data
> propagation, without needing a timer.
>
> Signed-off-by: Sen Wang <sen@ti.com>

[Severity: Low]
This fixes a bug where sii902x_init() can fail during probe if the first
TPI enable write after reset is NACKed.  Should this include:

  Fixes: 675605c1c8e6 ("drm/bridge: Add sii902x driver")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216071555.3538=
537-1-sen@ti.com?part=3D2
