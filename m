Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BE05606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 05:36:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hLNKLdG/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C735310E053;
	Thu, 17 Dec 2026 05:36:09 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0837310E053
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 05:36:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2712E60D81;
 Thu, 17 Dec 2026 05:36:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C04DD1F00936;
 Thu, 17 Dec 2026 05:36:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797485762;
 bh=fIUG4IAB1SY6aYcMxWt8cv70OYMDuw0ykpVv6Wx5xBc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=hLNKLdG/c3JEWclxGYJSjah4H9ABPzE5gZ5mJscS6l+mICjSkdookSGpq3NZiQybg
 wwxPahz6fOHzqigBni12dqHyk45oxeLgRuY12k8yiHncpIrKNAwG+eEwqWW5zX2v9o
 ypEP/f4pBf2kXf0XMcZuoUdWcL4Mrndz9mYgfBzEoYf3me2MAeb9XEzc6NG2zfBgmZ
 vdWqGb6PUOpM4u/zDWYYY747JkSt9lGp1fwj9JEfulDan99L0nxEX0fR9ww/1wl4qw
 ssjT5sDbg7usPncG+I1UeXG775K8xwCPNFxVb6jy/tQ4AEOBnRfHNh10lMKbC5RGXo
 6TfsoEtAK8nYw==
Message-ID: <sashiko-outbox-274515@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 2/6] drm/imagination: Fix size of FW header members
To: "Alexandru Dadu" <alexandru.dadu@imgtec.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261217-b4-commonize-fw-segment-loading-v7-2-c114f4b61724@imgtec.com>
References: <20261217-b4-commonize-fw-segment-loading-v7-0-c114f4b61724@imgtec.com>
 <20261217-b4-commonize-fw-segment-loading-v7-2-c114f4b61724@imgtec.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 05:36:02 +0000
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
- [Low] drm/imagination: missing Fixes trailer for FW header member size
  fix
--

commit e3e500370084da0da084cb85bd97ce442966e8e4
Author: Alexandru Dadu <alexandru.dadu@imgtec.com>

> drm/imagination: Fix size of FW header members
>
> Don't use enum types directly in the FW header structures, since these are
> not guaranteed to be the required 32-bits.
>
> Signed-off-by: Matt Coster <matt.coster@imgtec.com>
> Signed-off-by: Alexandru Dadu <alexandru.dadu@imgtec.com>

[Severity: Low]
This looks like a bug fix for the firmware layout entry structure.
Should this include:

  Fixes: f99f5f3ea7ef ("drm/imagination: Add GPU ID parsing and firmware lo=
ading")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-b4-commoni=
ze-fw-segment-loading-v7-0-c114f4b61724@imgtec.com?part=3D2
