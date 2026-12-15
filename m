Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0C9E606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 06:23:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KuaT8GWE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0878B10E69F;
	Tue, 15 Dec 2026 06:23:09 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E1FE110E69F
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 06:23:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8753F449A1;
 Tue, 15 Dec 2026 06:23:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5806B1F00936;
 Tue, 15 Dec 2026 06:23:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797315782;
 bh=SnESYuC5cgMdpz88rIvjRQdY6JaknbTyNM9GTqlNIws=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=KuaT8GWEz92P6b4HIm3X3Xlr46IZMt9geIfncdL+wLQCPGWg/2the28OlbUkd3I//
 OIS4bvzJhHZXV1ia3rxB6Dz6WJF8BeZ2MdtxN56q6QQ6WQ+7yN0LSsyCLSt7sJ50gn
 /LbVKk5+ehs5oyu7MR5iVli8cyu7bHv2xHFkwDIYRzLkQh1CTUZr25hw1TEiysZysd
 lufRTILn7e6VVgTzYeWRLuY7sueJyeAsm7CgLeyBDYmIcRgzDQ4+BDdmO/UqgoZJdj
 GpPljFf3X4abHJ064BV+ASJ/4rNIXyxm5btyE7Uype7lJL1ZEBvo0GAcEhbY9W7Blo
 5FKFl3HHE8SlA==
Message-ID: <sashiko-outbox-270049@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] drm/nouveau: add a separate lock class for internal
 drm client.
To: "Dave Airlie" <airlied@redhat.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261215-nouveau-no-wake-v1-3-f498cc90a688@redhat.com>
References: <20261215-nouveau-no-wake-v1-0-f498cc90a688@redhat.com>
 <20261215-nouveau-no-wake-v1-3-f498cc90a688@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 06:23:01 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/nouveau: missing Fixes trailer for commit 551620f2a381
--

commit 5d9c60e4ad56df1bd18f3bb5a8c56daf46b61a52
Author: Dave Airlie <airlied@redhat.com>

> drm/nouveau: add a separate lock class for internal drm client.
>
> The internal drm client needs to take locks in an order that
> normal userspace clients will never do, this is due to drm client
> being responsible for handling the copy engine channel used for
> eviction.
>
> Signed-off-by: Dave Airlie <airlied@redhat.com>

[Severity: Low]
This fixes the lockdep regression introduced when commit 551620f2a381
("drm/nouveau: Drop mutex_lock_nested for atomic") switched
nouveau_bo_move_m2mf() to plain mutex_lock() on atomic modeset devices
without giving drm->client.mutex its own lockdep class.  Should this includ=
e:

  Fixes: 551620f2a381 ("drm/nouveau: Drop mutex_lock_nested for atomic")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-nouveau-no=
-wake-v1-0-f498cc90a688@redhat.com?part=3D3
