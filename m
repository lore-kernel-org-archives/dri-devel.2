Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13138606A31F
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 03:11:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KBBSpO5F
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1E6F488EFF;
	Mon,  7 Dec 2026 03:11:47 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E821610E242
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 03:11:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7503343E12;
 Mon,  7 Dec 2026 03:11:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45AAC1F0093B;
 Mon,  7 Dec 2026 03:11:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796613100;
 bh=4/dpe40z0qQcibT3RB6vgkGg+5sntsyA9WQQo8X1Li4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=KBBSpO5FA+voPN05wm+aa/VHcwM0BMbttQ74nYlPjXXKvbA4HKLR0t/sZUqBshsGi
 9aIN0W+aXBUzu+9E6NPC7NJHu1hxhL5/Yljy0+FB6r9Z8F3ZPQvVxaaGsre3B6aML1
 rUIGfL0h8ju2ya3Go1cLGw8E1jmip211+h90Z6nbeMLVxGhw42eccrqQGJsHPX+0cl
 BbcfYt/9DZlEbJznff5794KVN2ttXwzy4hpg7sq8sWTfkHQ7q2SfElYNqdYHlUwpc+
 ihMYgh2bJCPJQNDAtKJF+J+VAE5IXTO5iUv36mTAU+M4OCoZFNAFji9kkkq9gSve2F
 ySU0sUCMAN49Q==
Message-ID: <sashiko-outbox-253174@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/nouveau/tmr: fix the units in the PTIMER debug
 messages
To: "Matt Turner" <mattst88@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261206-nouveau-nv04-ptimer-v1-2-15ec82782c51@gmail.com>
References: <20261206-nouveau-nv04-ptimer-v1-0-15ec82782c51@gmail.com>
 <20261206-nouveau-nv04-ptimer-v1-2-15ec82782c51@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 03:11:39 +0000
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
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/nouveau: missing Fixes trailer for PTIMER debug message unit
  fix
--

commit 80d2ac27b87c107fd166130b5a9942c471e06f45
Author: Matt Turner <mattst88@gmail.com>

> drm/nouveau/tmr: fix the units in the PTIMER debug messages
>
> The input frequency comes from device->crystal or from NVPLL, both in
> kHz, but the debug messages label it and the derived timer frequency
> as Hz. A 27 MHz crystal is reported as "27000Hz".
>
> Signed-off-by: Matt Turner <mattst88@gmail.com>

[Severity: Low]
This fixes the mislabeled PTIMER debug messages introduced in commit
5a5c7432bbbd ("drm/nouveau/timer: port to subdev interfaces") and later
carried into nv40.c and nv41.c by commit 31649ecf47a4 ("drm/nouveau/tmr:
convert to new-style nvkm_subdev").  Should this include:

  Fixes: 5a5c7432bbbd ("drm/nouveau/timer: port to subdev interfaces")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-nouveau-nv=
04-ptimer-v1-0-15ec82782c51@gmail.com?part=3D2
