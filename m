Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ED42606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 03:50:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bZJZLTU7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C7CB710E066;
	Mon,  7 Dec 2026 03:50:08 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C035A10E066
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 03:50:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D813960F30;
 Mon,  7 Dec 2026 03:50:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F3441F00936;
 Mon,  7 Dec 2026 03:50:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796615401;
 bh=PWre9ZW7ctrvKXDOP/yC2G15woqPpUtxgFoUjwD/+KI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=bZJZLTU7/aeQNicX4nvjTLnECw5jDpZhYQouItT1n0FYhtjuIU/ReS8AWlpAPR+/6
 2uVmDGxQwsQGVFeOJqBTN3sRYvRycWm2szbclFNfMCdCkoaHI+H4QnuE5uDrX1sRya
 q89FKBrrq2UZbB9hqFqMQjHLZN9OGq5aCiJtEVGZKL/I4v8/lXXXq7zkeiLEQf2/at
 jya+ZhitylmIS/Qrxnj4nZxec7MCURpv4OWhfYnDC4u8Z8ciu6l3/r3FCliQrs7V0u
 BGW5l0/eHil65EchMnJGoAEHWGhQnylQmIzVtLP8xjKkP9ZU6CCK5Y0GeW3346pCzt
 u7sJy4JOFjN9g==
Message-ID: <sashiko-outbox-253241@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7/8] nouveau/nvkm: move mctp definitions to a shared file.
To: "Dave Airlie" <airlied@redhat.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261207-nouveau-cleanups-v1-7-8f214108993f@redhat.com>
References: <20261207-nouveau-cleanups-v1-0-8f214108993f@redhat.com>
 <20261207-nouveau-cleanups-v1-7-8f214108993f@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 03:50:01 +0000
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
- [Low] drm/nouveau: nvkm/core/mctp.h lacks required nvrm/nvtypes.h
  include
--

commit b85e870fc46fb539d31a3f72d60d350aab010809
Author: Dave Airlie <airlied@redhat.com>

nouveau/nvkm: move mctp definitions to a shared file.

This commit moves the MCTP and NVDM header definitions and payload structs
out of gh100.c into a new shared header nvkm/core/mctp.h.

> diff --git a/drivers/gpu/drm/nouveau/include/nvkm/core/mctp.h b/drivers/g=
pu/drm/nouveau/include/nvkm/core/mctp.h
> new file mode 100644
> index 0000000000000..90c3262d516a3
> --- /dev/null
> +++ b/drivers/gpu/drm/nouveau/include/nvkm/core/mctp.h
> @@ -0,0 +1,60 @@
> +/* SPDX-License-Identifier: MIT */
> +#ifndef NVKM_MCTP_H
> +#define NVKM_MCTP_H

[ ... ]

> +#pragma pack(1)
> +typedef struct nvdm_payload_cot
> +{
> +    NvU16 version;
> +    NvU16 size;
> +    NvU64 gspFmcSysmemOffset;
> +    NvU64 frtsSysmemOffset;
> +    NvU32 frtsSysmemSize;

[Severity: Low]
Should nvkm/core/mctp.h include nvrm/nvtypes.h and linux/types.h (or
core/os.h) to stay self-contained?

The payload structs here use NvU16, NvU32, and NvU64, which nvrm/nvtypes.h
defines in terms of u16, u32, and u64 without including linux/types.h
itself.  Any future caller that includes nvkm/core/mctp.h directly without
pre-including those headers will fail to build.

gh100.c currently hides this by keeping #include <nvrm/nvtypes.h> right
before #include <nvkm/core/mctp.h>, which can be dropped once mctp.h
includes it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-nouveau-cl=
eanups-v1-0-8f214108993f@redhat.com?part=3D7
