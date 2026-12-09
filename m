Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3C2C606A68E
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:06:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GC66Kdgm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1D20A1123F3;
	Wed,  9 Dec 2026 16:06:23 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 884441123F3
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:06:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B4859623A0;
 Wed,  9 Dec 2026 16:06:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C73C1F0092B;
 Wed,  9 Dec 2026 16:06:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796832376;
 bh=BjQUk8IR3DAuSllMJeqmmM9To6JN3VEy+eNchTeHVEA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=GC66KdgmUdMYlesMeMgoWUaI4Y8pt2iZcLZbUM7HTo7Rn1S4zbRqynsfHt5aUIoA7
 fu7VGguVucfvAj2YLvqdF2aB3lYrqrotmZAEqu9JuTrJoOM0opXY4oCQdLLKU0xdX2
 sMsHCWlbCMAVCEAqOpc5vKmCKm/SpWadxtg9O9TK5b1diOs8ZLPkoNAYzJtZ0EOgBk
 IAsUd1z5JGvX4DwiSW/xx02pCek+lsIkxlakOSvQQLC0m0EWeJEhmMwEo6iRVgSZcb
 aDz2S2XMxXIfRMRLqQH34P6NFXJkb/Bg8U1p3PL71bR/VxUDyTHH9rDwQTHpMBb3kS
 ZdS8yFR6CjGew==
Message-ID: <sashiko-outbox-259136@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/nouveau/kms/nv50-: don't truncate the cursor offset
 to 32 bits
To: "Thomas H.P. Andersen" <phomes@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261209024615.80090-1-phomes@gmail.com>
References: <20261209024615.80090-1-phomes@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 16:06:15 +0000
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
- [Low] drm/nouveau: missing Fixes trailer for curs507a_prepare() bug
  fix
--

commit 2dfbfaef49dbd454909ecb7ae64d7446c1c6b976
Author: Thomas H.P. Andersen <phomes@gmail.com>

> drm/nouveau/kms/nv50-: don't truncate the cursor offset to 32 bits
>
> curs507a_prepare() stores the cursor surface offset in a u32. When the
> cursor buffer is placed above 4 GiB in VRAM the cursor is scanned out
> from the wrong address, and shows a 256x256 square of whatever other
> buffer is there.
>
> This happens in games that fill up VRAM.
>
> Use a u64, like the rest of the offset handling.
>
> Signed-off-by: Thomas H.P. Andersen <phomes@gmail.com>

[Severity: Low]
This fixes a 32-bit truncation introduced when nv50_curs_prepare()
(later split into curs507a_prepare()) stored the cursor offset in a
local u32.  Should this include:

  Fixes: e6db95799b1b ("drm/nouveau/kms/nv50: skip core channel cursor upda=
te on position-only changes")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209024615.8009=
0-1-phomes@gmail.com?part=3D1
