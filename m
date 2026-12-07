Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEC2D606A32D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 23:07:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=obTZo42A
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1B22510E4F2;
	Mon,  7 Dec 2026 23:07:09 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2BBFC10E4F2
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 23:07:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C340F4064A;
 Mon,  7 Dec 2026 23:07:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C403B1F00936;
 Mon,  7 Dec 2026 23:07:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796684822;
 bh=GABBpojMYSBAGfWf0DjRpJQfwOVGAZYpYaTngc5/7k4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=obTZo42AaapEh5ILrXBL56mNvwIu/Aej7UCyC0E1cG2HDDfHj8jzn4nK8VP5nxNAN
 PcSMtJAkkRVE4W0tbQyi2mZJDBUDE8PaWbNYInSGYt8SUrW8+giSP1J0SrPj18UJJY
 s12NgAwhV/BaCSilNra9+aZDY8+Fw9rlB3gFD+EIo639aRb2CQXbnMXx9JlNCzmuXC
 PioUWV6XFzCcBg2MWDPTL6Rx1Jjblg09B2uiCHmle2vNAYTUUEUa2EaBufmBhncs2u
 SzHo4L3ytY+N0LDSkcbq17Ow0GSINWuEb9vYYY9h70boXU9DpDx58LPdVNUXQnexuA
 PSud4EVFL2TEw==
Message-ID: <sashiko-outbox-255356@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 21/34] gpu: nova-core: vgpu: query VF assignments and
 properties
To: "Alok Kumar" <alkumar@nvidia.com>, dakr@kernel.org, acourbot@nvidia.com,
 kvm@vger.kernel.org, nova-gpu@lists.linux.dev, linux-pci@vger.kernel.org
Cc: alex@shazbot.org, jgg@nvidia.com, yishaih@nvidia.com,
 skolothumtho@nvidia.com, kevin.tian@intel.com, airlied@gmail.com,
 simona@ffwll.ch, ojeda@kernel.org, alex.gaynor@gmail.com, boqun.feng@gmail.com,
 gary@garyguo.net, bjorn3_gh@protonmail.com, lossin@kernel.org,
 a.hindborg@kernel.org, aliceryhl@google.com, tmgross@umich.edu,
 markus.probst@posteo.de, jhubbard@nvidia.com, apopple@nvidia.com,
 joelagnelf@nvidia.com, ecourtney@nvidia.com, cjia@nvidia.com,
 smitra@nvidia.com, kjaju@nvidia.com, ankita@nvidia.com, aniketa@nvidia.com,
 kwankhede@nvidia.com, targupta@nvidia.com, zhiwang@kernel.org, zhiw@nvidia.com,
 boqun@kernel.org, daniel.almeida@collabora.com, tamird@kernel.org,
 work@onurozkan.dev, jgg@ziepe.ca, bhelgaas@google.com, kwilczynski@kernel.org,
 dri-devel@lists.freedesktop.org, peter@colberg.org, xinmengs@nvidia.com
In-Reply-To: <680d00238288b8929c924c267bf8cbc45b025b50.1796642647.git.alkumar@nvidia.com>
References: <cover.1796642647.git.alkumar@nvidia.com>
 <680d00238288b8929c924c267bf8cbc45b025b50.1796642647.git.alkumar@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 23:07:00 +0000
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
- [Low] gpu: nova-core: stray pub(crate) widening of gsp::fw::r000_00
--

commit 3b5d14657231359e0b34fff72c48815f504060a5
Author: Zhi Wang <zhiw@nvidia.com>

gpu: nova-core: vgpu: query VF assignments and properties

This commit adds firmware command helpers to query the vGPU type assigned
to a VF by DBDF and to fetch and NVKV-decode the corresponding vGPU
properties.

> diff --git a/drivers/gpu/nova-core/gsp/fw.rs b/drivers/gpu/nova-core/gsp/=
fw.rs
> index 7a2a45192c9a2..0ea27cb547b48 100644
> --- a/drivers/gpu/nova-core/gsp/fw.rs
> +++ b/drivers/gpu/nova-core/gsp/fw.rs
> @@ -2,7 +2,7 @@
>  // SPDX-FileCopyrightText: Copyright (c) 2025-2026 NVIDIA CORPORATION & =
AFFILIATES. All rights reserved.
> =20
>  pub(crate) mod commands;
> -mod r000_00;
> +pub(crate) mod r000_00;
> =20
>  // Alias to avoid repeating the version number with every use.
>  use r000_00 as bindings;

[Severity: Low]
Is widening r000_00 to pub(crate) needed here?  No code outside
drivers/gpu/nova-core/gsp/fw.rs references gsp::fw::r000_00, and gsp::fw
itself remains private to crate::gsp so vgpu cannot access it anyway.

drivers/gpu/nova-core/gsp/fw/r000_00.rs documents that the raw bindgen
bindings must only be used through the parent gsp::fw module, so this
looks like a stray change that breaks that encapsulation boundary.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796642647.gi=
t.alkumar@nvidia.com?part=3D21
