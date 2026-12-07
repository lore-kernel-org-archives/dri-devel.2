Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0867606A697
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 21:27:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FO0qRY12
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1CF9910F69D;
	Mon,  7 Dec 2026 21:26:56 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2C18410F69D
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 21:26:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B048245465;
 Mon,  7 Dec 2026 21:26:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75F181F01559;
 Mon,  7 Dec 2026 21:26:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796678809;
 bh=1bXtMqRBzq3pMT/DTlOIStZVFCJVfEobDeP1+bs/lKc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=FO0qRY12G51eWqjOl0yUzL9SAWBfC0VLh/J2hYx7L3xPZWVOf0BW5dDJgoasDeXqK
 byhtjXHed36jWTRjitOQQjy4GFl/4iQoAmADRg0slZZlAqfZEPgZR7amfRS73tuQau
 w05Zn2OoaMIVlYhpCLCBBCO/Ne8nRfysej/Ybv+tDBVj6Cmbsfa/U76cFqIIlPaXAu
 tMY7WIolhPnmLlYaT+MGoqlndF5/eIc71RqBDZWhpcwZM1OcBa4Mxh84SHvb4k9tZY
 uXi18OCLYfTRHh7jJUscZAyk9zQZ3rLMMX5UyoTQxoUibnGcYvUyFmieumpgagR1nN
 rbtSxeg9N1FHw==
Message-ID: <sashiko-outbox-255159@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 2/2] drm/nouveau/dispnv50: read back hardware mode
 timings on probe
To: "Munique Feitoza" <muniquefeitoz4@gmail.com>,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261207195943.6803-3-muniquefeitoz4@gmail.com>
References: <20261207185448.18860-1-muniquefeitoz4@gmail.com>
 <20261207195943.6803-1-muniquefeitoz4@gmail.com>
 <20261207195943.6803-3-muniquefeitoz4@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:26:48 +0000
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
- [Low] drm/nouveau: commit message omits probe core-channel seeding and
  NVKM DP/LVDS skip
--

commit 6d838261d80c2297c26a352ae014390ea73daff0
Author: Munique Feitoza <muniquefeitoz4@gmail.com>

> drm/nouveau/dispnv50: read back hardware mode timings on probe
>
> When inheriting an active firmware display output in
> nv50_display_read_hw_or_state(), reconstruct the CRTC's mode and
> adjusted_mode from the head state reported by nvif_head_state(),
> install mode_blob via drm_atomic_set_mode_for_crtc(), initialize the
> timestamping constants and enable vblank handling. A commit that does
> not modeset and runs before the first modeset therefore no longer sees
> a zero dotclock.
>
> Fill in the private head atom the way nv50_head_atomic_check() would for
> a modeset (raster timings, view, sync polarities when reported by the
> head, OR depth and bpc), so that later commits that don't modeset don't
> push zeroed state to the hardware. The depth is taken from the head
> itself rather than from the connector, whose display_info and DP link
> parameters are not valid yet this early in probe. Interlaced rasters
> and the fixed VGA clocks are handled, and the readout is validated so
> that the timestamping constants and the vertical blanking duration
> cannot overflow.
>
> If the readout fails, warn and leave the CRTC inactive instead of
> enabling it without a mode blob. Skip the readout when
> armh->state.active is already set on cloned firmware heads.
>
> Also program HEAD_SET_HEAD_USAGE_BOUNDS for all active heads at init on
> Volta through Ada, as is already done on Blackwell. It was only pushed
> as part of a modeset, but with an inherited mode the first commit can
> use the cursor or the output LUT without one.
>
> Fixes: 1b477f42285e ("drm/nouveau/kms: Add INHERIT ioctl to nvkm/nvif for=
 reading IOR state")
> Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>

[Severity: Low]
Should the commit message mention two significant changes in
nv50_display_read_hw_or_state()?

First, bare-metal NVKM (!info.gsp) now skips inheriting DP and LVDS
outputs, changing the behavior from 1b477f42285e ("drm/nouveau/kms: Add
INHERIT ioctl to nvkm/nvif for reading IOR state"), without documenting
the restriction or the Supervisor 1/2/3 rationale.

Second, probe now seeds the core channel assembly state by calling
nv50_head_flush_set(), OR ctrl()/display_id(), and PUSH_KICK().  The
message only mentions populating the private head atom so later commits
do not push zeroed state, omitting this probe-time pushbuffer write.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207195943.6803=
-1-muniquefeitoz4@gmail.com?part=3D2
