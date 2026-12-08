Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FE8E606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 06:39:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=obOjngPV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6E92F10F127;
	Tue,  8 Dec 2026 06:39:46 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2F5EB10F127
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 06:39:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1FF7E61FEC;
 Tue,  8 Dec 2026 06:39:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9FC81F00A12;
 Tue,  8 Dec 2026 06:39:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796711978;
 bh=nX9q215QLEZzPHePenJFfkmSn0OTvmjW2NWZKsAaRVQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=obOjngPVzf6eBtXlxMjPNCE0aVE/xKqIS68Ry+vsELUcFkjQ1mwLVM4xtbNBl3dlp
 VlnwWIdU/zCVbbsvt3mXz7tUl7a4dQrbNwtgoerLLDZociP+Js6AhAG0hLXRAZWPVA
 f0yWaxn2jgIIFJqEBYb9U2LKnfhFti3DWR9FsmKy0WjoY6T7g3RU5X5p730rRArdl9
 0x14lThwJS83P864ehl4IyiPnoHQVHKIKqHbcBhCyByj6HmafytvtlEMSh5DjDr+49
 RLV5/wIELj4BxhcHS08i6mhmdWKk8dwL5Ow5/cQntSqR6HZeB0Mow/lMrlLpmtae+4
 5YhNAQcoOuFig==
Message-ID: <sashiko-outbox-255875@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] drm/msm/dpu: start only the master INTF timing
 engine for C-PHY dual-DSI
To: "Jiekai He" <i@seaslug.moe>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <010601a254508f78-fd031936-b165-4b2a-ad35-7163b036d753-000000@ap-northeast-1.amazonses.com>
References: <010601a253b3b57c-f55727b2-0937-438c-be4f-fe6ee602b16b-000000@ap-northeast-1.amazonses.com>
 <010601a254508f78-fd031936-b165-4b2a-ad35-7163b036d753-000000@ap-northeast-1.amazonses.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 06:39:38 +0000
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/msm/dpu: commit message misstates slave
  wait_for_commit_done() behavior
- [Low] drm/msm/dpu: missing Fixes trailer for C-PHY dual-DSI
  timing-engine bug fix
--

commit 4237421f9a02fb8585b829b81fca3cc9b403396a
Author: Jiekai He <i@seaslug.moe>

> drm/msm/dpu: start only the master INTF timing engine for C-PHY dual-DSI
>
> The DPU starts one INTF timing engine per physical encoder in
> dpu_encoder_kickoff(). For a bonded dual-DSI display that gives the
> slave INTF a start of its own, although the two INTFs are driven as a
> single split display: dpu_encoder_helper_split_config() already programs
> the split-display registers, and the commit is confirmed through the
> master's vblank only, since dpu_encoder_phys_vid_wait_for_commit_done()
> returns early for the slave. The downstream implementation enables the
> timing engine on the master only.

[Severity: Low]
Does dpu_encoder_phys_vid_wait_for_commit_done() actually return early for
the slave?

It has no master/slave check and unconditionally waits on pending_kickoff_wq
until the CTL flush register clears.  The functions that return early for
the slave are dpu_encoder_phys_vid_wait_for_tx_complete() and
dpu_encoder_phys_vid_control_vblank_irq().

> On C-PHY this difference matters. There is no forwarded clock lane: each
> receiver recovers its clock from its own data stream, so the two links
> share no receiver-side timebase and the phase between them is set by
> when each stream starts. Starting both engines independently leaves that
> phase to chance on every start. On the panel used here the symptom is
> one half vertically blurred while still live and the other stuck on a
> stale frame, consistent with a phase error between the two links.
>
> Enable the timing engine on the master only, and only for a C-PHY bonded
> dual-DSI display in video mode, the configuration where the problem was
> observed and the only one that could be tested here: no D-PHY dual-DSI
> hardware was available. D-PHY dual-DSI and the single-link case keep
> starting both engines as before.
>
> Tested on a Lenovo TB-9707F (SM8250) with a Novatek NT36523 C-PHY bonded
> dual-DSI panel in video mode: both halves render correctly, the CRTC
> reports two 800x2560 mixers and a rising frame count, dmesg shows no DPU
> errors, and the trace shows a single INTF timing-engine enable per
> cycle, on the master. The slave half keeps rendering although its timing
> engine is never enabled. The intermittent corruption that motivated this
> change did not reproduce during the test window.
>
> Link: https://github.com/LineageOS/android_kernel_samsung_sm8250/blob/lin=
eage-24.0/techpack/display/msm/sde/sde_encoder_phys_vid.c#L1179-L1190
> Signed-off-by: Jiekai He <i@seaslug.moe>

[Severity: Low]
This looks like a bug fix for C-PHY bonded dual-DSI panels.  Should it
include a Fixes tag, such as:

  Fixes: 5ac178381d26 ("drm/msm/dsi: support CPHY mode for 7nm pll/phy")

or 25fdd5933e4c ("drm/msm: Add SDM845 DPU support") if the underlying bug
goes back to the original DPU timing-engine enable?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/010601a254508f78-fd=
031936-b165-4b2a-ad35-7163b036d753-000000@ap-northeast-1.amazonses.com?part=
=3D1
