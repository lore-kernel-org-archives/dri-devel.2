Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09DF0606A691
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 22:12:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MQcPn/tj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5F06010F6D3;
	Mon,  7 Dec 2026 22:12:53 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 892F310F6D3
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 22:12:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 57D1244A25;
 Mon,  7 Dec 2026 22:12:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 301191F00A04;
 Mon,  7 Dec 2026 22:12:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796681566;
 bh=vLTp92DiEsxrkbOUjZsBlaTkkUdORABD8Ss++BsAAJY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=MQcPn/tj0L34PAlxxCgDz9wO6wLNG6cdlkQURe5fqgdVwPLcXLsV+SkU2vW7J+Aal
 OoWvO3aJOgfv+j83tWiemFt5BsS5CmmOlhNd6FDQdzWSfEa8Qvrbq+TuWIwyMQzVpx
 8PRS3ryP1jaNvDCl5XWd5StBH462q08Tem4SkL3JKo9fuabYs3yilSywPBU3KnCGCk
 O4Pt7H2MfloKS5jqjjhQVAHr0oeLBaz32JZghecGqF/+Qkj0ah8J0lxlPOpnUHRMzZ
 QhdJVnuGUsAnNqke2OU2Jh50zOnNUTQV8aN3OyUsGLDYnhRcxw2bUpEJiTi5r9/TbS
 AXsmAoAkGV0Gw==
Message-ID: <sashiko-outbox-255255@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 18/34] gpu: nova-core: vgpu: add r000 plugin bindings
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
In-Reply-To: <15bc8bb364f1f1045c1fdce91ae3546f69adf8ef.1796642647.git.alkumar@nvidia.com>
References: <cover.1796642647.git.alkumar@nvidia.com>
 <15bc8bb364f1f1045c1fdce91ae3546f69adf8ef.1796642647.git.alkumar@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 22:12:43 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] gpu: nova-core: stray copyright edit in untouched
  gsp/fw/r000_00/bindings.rs
- [Low] gpu: nova-core: commit message mismatches separate
  vgpu/fw/r000_00 module
--

commit ce01ada8bee355cc6ba9ddeec3cfc8b032c3950d
Author: Zhi Wang <zhiw@nvidia.com>

gpu: nova-core: vgpu: add r000 plugin bindings

This commit adds generated r000 bindgen definitions for the vGPU GSP plugin
interface under drivers/gpu/nova-core/vgpu/fw/r000_00/.

> Extend the existing r000 binding set with the nova-core subset of
> dev_vgpu_gsp_shared.h. The bindings expose the control and response
> region types, message IDs, and firmware-defined region sizes. Keep the
> raw declarations private and expose only the symbols needed by the GSP
> plugin communication layer.

[Severity: Low]
Does the commit message match what this patch actually does?

Instead of extending drivers/gpu/nova-core/gsp/fw/r000_00/, this patch adds
a separate module tree under drivers/gpu/nova-core/vgpu/fw/r000_00/ without
explaining why the vGPU bindings are kept separate or naming the OpenRM
release version, unlike 7c45e83dd0a8 ("gpu: nova-core: gsp: fw: add the
r000 bindings for the GMC API header").

In addition, drivers/gpu/nova-core/vgpu/fw.rs only declares a private
mod r000_00 and exposes no symbols yet; the re-exports are added later in
commit "gpu: nova-core: vgpu: add GSP plugin communication buffer".

[ ... ]

> diff --git a/drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs b/drivers/g=
pu/nova-core/gsp/fw/r000_00/bindings.rs
> index fa17d3e2edf6c..f836d7ee84a02 100644
> --- a/drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs
> +++ b/drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs
> @@ -1,4 +1,5 @@
>  // SPDX-License-Identifier: GPL-2.0
> +// SPDX-FileCopyrightText: Copyright (c) 2026 NVIDIA CORPORATION & AFFIL=
IATES. All rights reserved.
> =20
>  #[repr(C)]
>  #[derive(Default)]

[Severity: Low]
Is this copyright header addition in gsp/fw/r000_00/bindings.rs a stray
leftover from moving the bindings into vgpu/fw/r000_00/bindings.rs?

No bindings are added to gsp/fw/r000_00/bindings.rs in this patch, and
neither vgpu/fw/r000_00.rs nor vgpu/fw/r000_00/bindings.rs carries this
SPDX-FileCopyrightText line, so this unrelated hunk can be dropped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796642647.gi=
t.alkumar@nvidia.com?part=3D18
