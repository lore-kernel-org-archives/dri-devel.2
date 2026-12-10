Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E049A606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 22:56:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J3e9+JMZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3813D112F8D;
	Thu, 10 Dec 2026 22:56:15 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D020B10E71A;
 Thu, 10 Dec 2026 22:56:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E3E09612A3;
 Thu, 10 Dec 2026 22:56:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F5171F0092B;
 Thu, 10 Dec 2026 22:56:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796943367;
 bh=nDvlHyrPoTSt4/AViG7LolabytZxxWRih8AdLBKwG2M=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=J3e9+JMZnn+QHvQPR+bxucLBV2Pm7AittKu6khtZjrdjsiA8aOaC7QzXN+TqOzxFF
 EQ9cTo+mjy/OgSvfP/JNuZbkid84Dxl1ID9tAXVW4ptJNNJP8+4V3ylYP7MAs/CduG
 yfwSHdvK2BgFk4VE9EIJq43J8DK/n2fyWXy1WbvmEHBmwmue6vA5QBjk0U3jRORIbD
 oeNwpahvQ0iUr1dCtpqHx4sZdjNkNJ37QAi7CG2sWMoqD2FPUin6aK6faVuduV+tfu
 UfkeIzQXt/owZ0NGGSi0VrcOWYrWvvp/kP4GISllgFmPb+2Evyz4OS/LrVYKaXu32E
 gLkOfk0bu5wGA==
Message-ID: <sashiko-outbox-262182@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/xe/pm: Skip flat CCS TT eviction for suspend-to-idle
To: =?utf-8?b?xYF1a2FzeiBTb2JhbGE=?= <lsobala1@gmail.com>
Cc: intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261210-xe-s2idle-no-evict-v1-1-96c43a44e590@gmail.com>
References: <20261210-xe-s2idle-no-evict-v1-1-96c43a44e590@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 22:56:07 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/xe: xe_bo_evict_all_user() skips TT eviction on SR-IOV VF
  s2idle
--

commit 11a6d60caec00c63239c6122ae48245faf36fe78
Author: =C5=81ukasz Sobala <lsobala1@gmail.com>

drm/xe/pm: Skip flat CCS TT eviction for suspend-to-idle

This commit passes an s2idle flag into xe_bo_evict_all_user() so that
integrated GPUs with flat CCS skip evicting user BOs from XE_PL_TT to
XE_PL_SYSTEM during suspend-to-idle.

> diff --git a/drivers/gpu/drm/xe/xe_bo_evict.c b/drivers/gpu/drm/xe/xe_bo_=
evict.c
> index 7661fca7f278f..24ad5e6c45221 100644
> --- a/drivers/gpu/drm/xe/xe_bo_evict.c
> +++ b/drivers/gpu/drm/xe/xe_bo_evict.c

[ ... ]

> @@ -130,8 +132,13 @@ int xe_bo_evict_all_user(struct xe_device *xe)
>  		 *
>  		 * This can be further improved by only evicting objects that we know =
have actually
>  		 * used a compression enabled PAT index.
> +		 *
> +		 * During suspend-to-idle all system memory, including stolen memory, =
keeps its
> +		 * contents, so the CCS state survives. Evicting there only costs time=
 on suspend
> +		 * and stalls userspace on resume, when every BO has to be moved back =
on next use.
>  		 */
> -		if (mem_type =3D=3D XE_PL_TT && (IS_DGFX(xe) || !xe_device_has_flat_cc=
s(xe)))
> +		if (mem_type =3D=3D XE_PL_TT &&
> +		    (IS_DGFX(xe) || !xe_device_has_flat_ccs(xe) || s2idle))
>  			continue;

[Severity: High]
Can skipping XE_PL_TT eviction during s2idle corrupt compressed user BOs
in an SR-IOV VF guest?

After xe_bo_evict_all() skips TT eviction, xe_pm_suspend() still runs
xe_gt_suspend() -> xe_uc_suspend() -> xe_guc_softreset().  On a VF,
xe_guc_softreset() sends XE_GUC_ACTION_CLIENT_SOFT_RESET, wiping GuC's
VF state and its registered CCS save/restore contexts.

If the hypervisor pauses and live-migrates the VM during guest s2idle,
GuC cannot save flat CCS metadata from host stolen memory and the driver
never evicted the BOs into guest RAM.  After resuming on the destination
host, those BOs stay in XE_PL_TT with invalid CCS metadata.

Excluding VFs from the s2idle skip (s2idle && !IS_SRIOV_VF(xe)) would
avoid this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-xe-s2idle-=
no-evict-v1-1-96c43a44e590@gmail.com?part=3D1
