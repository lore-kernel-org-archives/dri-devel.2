Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F339B606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 09:23:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kZt2kJfE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5F26210E491;
	Mon,  7 Dec 2026 09:23:52 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6EA5B10E491
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 09:23:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2AF69450EB;
 Mon,  7 Dec 2026 09:23:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F07981F00936;
 Mon,  7 Dec 2026 09:23:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796635425;
 bh=hyxY6nmdN2ycJZdbyqhLFvJpI9fItYuDpAw24HjINHc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=kZt2kJfEn0BURh/pOfPFQ0S8pipXZqBYWHNb2MgVnqvSMoE0I1ePe3PPjg4DJeaNP
 WB4kyPrIJc0wHtrFUmKhtjcNo8jCO/MVelOQJIlsjTBZog67Op2AbW3y6nwLEIsLXU
 AOYJDSWbuwUN7OOn/W0LsOZILSxlknmY24YZlp09kr1/9AhKsgamebgREfwKUzjCjs
 OOfb18fpZqTWvH0p1gFDGoN/kk+LQjjTIaYnqXUwSu79VSgu3yxngfN2NoiIFjXB/T
 eBLGEGEwPOgVBqQ0DjYXG4xkfrZSCPvsefIsvWl3/Uaaoa13KRDm0iBzFGT1ktBNE/
 hEEIpFcHTiOjA==
Message-ID: <sashiko-outbox-253687@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/6] drm/imagination: Fix size of FW header members
To: "Alexandru Dadu" <alexandru.dadu@imgtec.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261207-b4-commonize-fw-segment-loading-v4-2-54f2b4e114f2@imgtec.com>
References: <20261207-b4-commonize-fw-segment-loading-v4-0-54f2b4e114f2@imgtec.com>
 <20261207-b4-commonize-fw-segment-loading-v4-2-54f2b4e114f2@imgtec.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 09:23:44 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/imagination: missing Fixes trailer for FW header enum size
  fix
- [Low] drm/imagination: unrelated PVR_GPU_ID_* macros in FW header size
  fix
--

commit 8c37319a0c2773bd3043f18d47b577d8e0df9b18
Author: Alexandru Dadu <alexandru.dadu@imgtec.com>

> drm/imagination: Fix size of FW header members
>
> Don't use enum types directly in the FW header structures, since these are
> not guaranteed to be the required 32-bits.
>
> Signed-off-by: Matt Coster <matt.coster@imgtec.com>
> Signed-off-by: Alexandru Dadu <alexandru.dadu@imgtec.com>

[Severity: Low]
This looks like a bug fix for the firmware layout entry fields.  Should
this include:

  Fixes: f99f5f3ea7ef ("drm/imagination: Add GPU ID parsing and firmware lo=
ading")

> diff --git a/drivers/gpu/drm/imagination/pvr_fw_info.h b/drivers/gpu/drm/=
imagination/pvr_fw_info.h
> index c3639440610eb..10c5abc840f8a 100644
> --- a/drivers/gpu/drm/imagination/pvr_fw_info.h
> +++ b/drivers/gpu/drm/imagination/pvr_fw_info.h
> @@ -17,6 +17,12 @@
>  /* Maximum number of entries in firmware layout table. */
>  #define PVR_FW_INFO_MAX_NUM_ENTRIES 8
> =20
> +#define PVR_GPU_ID_FORMAT "%u.%u.%u.%u"
> +#define PVR_GPU_ID_ARG_B 48
> +#define PVR_GPU_ID_ARG_V 32
> +#define PVR_GPU_ID_ARG_N 16
> +#define PVR_GPU_ID_ARG_C 0
> +
>  enum pvr_fw_section_id {
>  	META_CODE =3D 0,
>  	META_PRIVATE_DATA,

[Severity: Low]
Are these PVR_GPU_ID_* macros meant to be in this commit?  They are
unrelated to fixing the enum sizes in struct pvr_fw_layout_entry, are not
mentioned in the commit message, and have no users until commit
"drm/imagination: Save metadata from firmware".

In addition, drivers/gpu/drm/imagination/pvr_device.h already unpacks the
same 48/32/16/0 bit layout in packed_bvnc_to_pvr_gpu_id().  Consider
moving these macros to commit "drm/imagination: Save metadata from
firmware" or reusing packed_bvnc_to_pvr_gpu_id() instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-b4-commoni=
ze-fw-segment-loading-v4-0-54f2b4e114f2@imgtec.com?part=3D2
