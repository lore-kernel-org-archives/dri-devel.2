Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D0D2606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 10:07:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IiKLXWum
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C764510E460;
	Mon,  7 Dec 2026 10:07:15 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D011910E460
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 10:07:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9E272405CA;
 Mon,  7 Dec 2026 10:07:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 722B51F00936;
 Mon,  7 Dec 2026 10:07:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796638029;
 bh=19snFmdxACFg/4Ti0G5ocH4cMkrYHNDlrzAF4k6QI1A=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=IiKLXWuml7MlcQ8HVJ+0awuuGnv+65183p4TdpzV9oqFOnePEcRPaOyFg0qCaD3LW
 mWw9RVgI4+8az9mxZDp/4HzzDvjqadGvE8W7buAFV6puFFO8UhPovMBJsZIu4efF9o
 j2k/rmu+YvhQvXFmNTdIf2LnDKYV5mfs+5PvdwSH8HFgfUaksBHD1v5eL6JeE8GQx/
 +Z0BxtLD9WRavhREyU7Gq6XV7wREuwcJxyri0UFiLrfBCHP1ZUVYT0YQHDZdOS5Ybv
 mNP+UpEp5pj2RLCbxJEtHDlxDRfty/cn9QClgRC2lOhjHaXW9VcCmri27UY7gC/7eL
 +lUa+0rvjWIRg==
Message-ID: <sashiko-outbox-253762@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 5/6] drm/imagination: Generalize FW segment loading
To: "Alexandru Dadu" <alexandru.dadu@imgtec.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261207-b4-commonize-fw-segment-loading-v4-5-54f2b4e114f2@imgtec.com>
References: <20261207-b4-commonize-fw-segment-loading-v4-0-54f2b4e114f2@imgtec.com>
 <20261207-b4-commonize-fw-segment-loading-v4-5-54f2b4e114f2@imgtec.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 10:07:09 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/imagination: unused export of pvr_fw_segment_descs and
  array_size.h
--

commit e2838690cd32476a522296760b7e29cf03a91184
Author: Matt Coster <opensource@mtcoster.net>

drm/imagination: Generalize FW segment loading

This commit replaces the per-segment firmware loading fields and code paths
with a segment array and descriptor table iterated across the firmware
loader.

> diff --git a/drivers/gpu/drm/imagination/pvr_fw.h b/drivers/gpu/drm/imagi=
nation/pvr_fw.h
> index 45b38d9072a1f..378f26ed89ea3 100644
> --- a/drivers/gpu/drm/imagination/pvr_fw.h
> +++ b/drivers/gpu/drm/imagination/pvr_fw.h
> @@ -9,6 +9,7 @@
> =20
>  #include <drm/drm_mm.h>
> =20
> +#include <linux/array_size.h>
>  #include <linux/types.h>
> =20
>  /* Forward declarations from "pvr_device.h". */
> @@ -136,6 +137,22 @@ struct pvr_fw_metadata {
>  	struct pvr_fw_section_desc sections[] __counted_by(num_sections);
>  };
> =20
> +struct pvr_fw_segment {
> +	u32 size;
> +	struct pvr_fw_object *obj;
> +	void *host_copy;
> +};
> +
> +struct pvr_fw_segment_desc {
> +	const char *name;
> +	bool required;
> +	void *(*create_and_map)(struct pvr_device *pvr_dev,
> +				struct pvr_fw_segment *segment,
> +				u32 fixed_data_addr);
> +};
> +
> +extern const struct pvr_fw_segment_desc pvr_fw_segment_descs[PVR_FW_SEGM=
ENT_COUNT];
> +

[Severity: Low]
Can pvr_fw_segment_descs and struct pvr_fw_segment_desc be made static and
moved into pvr_fw.c?  Neither is referenced outside pvr_fw_process() in
pvr_fw.c, so exporting them in pvr_fw.h is unnecessary.

Also, the new #include <linux/array_size.h> in pvr_fw.h appears unused.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-b4-commoni=
ze-fw-segment-loading-v4-0-54f2b4e114f2@imgtec.com?part=3D5
