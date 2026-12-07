Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8509B606A31C
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 19:39:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KRjsodBQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E208A10E83B;
	Mon,  7 Dec 2026 19:39:11 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 786DD10E83B
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 19:39:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 46F37432B6;
 Mon,  7 Dec 2026 19:39:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A0FA1F00936;
 Mon,  7 Dec 2026 19:39:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796672345;
 bh=qvc6spWc07jCE61EYZHmYZULX8uGL0iozy7xTOxFHV4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=KRjsodBQ60CNRwkEmGjjBRTODCIcUvfntl7DsfJ0F5fJGuHvYL/HJsiCesQoZFjDu
 prS7Le0vpSauy0Pt8dI4Ro8nuFE78agbGHN+7KNdGDjUO5PxIGXr875csMTE1k2wFR
 UXf55oGomAkpqhqgH0zyXkkaRXxXF9+DSZx+DkObpRLK9Tmc1YIYwr3jUDD7Hj5Ykp
 YXcFGobFCim6EzixbBNACdnoSzcbVH4j9/5DvMmzJl+QIOYPIK2l6zQ2nh+2qY1NYm
 6hgeadBjez+sK2MYYm/UIKptNAvOmVisdM1eKwplCuUhxCQCJ79mrCqmJRNhJ2bZIM
 JtPvD5GXQncGg==
Message-ID: <sashiko-outbox-254907@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 06/34] gpu: nova-core: vgpu: initialize runtime
 parameters after GSP boot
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
In-Reply-To: <e74008f0d4e2bbec594e5a55f0fc5c93face69d4.1796642647.git.alkumar@nvidia.com>
References: <cover.1796642647.git.alkumar@nvidia.com>
 <e74008f0d4e2bbec594e5a55f0fc5c93face69d4.1796642647.git.alkumar@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:39:02 +0000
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
- [High] gpu: nova-core: inverted pin-init lifetimes on Gpu::vgpu break
  build
--

commit 40a2d43c56046be5269f705eb0db7813b9fc089a
Author: Zhi Wang <zhiw@nvidia.com>

gpu: nova-core: vgpu: initialize runtime parameters after GSP boot

This commit adds a VgpuManager field to Gpu and initializes it after a
vGPU-enabled GSP boot with the channel ID pool, FIFO engine list, VMMU
segment size, and total channel count.

> diff --git a/drivers/gpu/nova-core/gpu.rs b/drivers/gpu/nova-core/gpu.rs
> index 4dd843dae01d1..ae16b0eb424b9 100644
> --- a/drivers/gpu/nova-core/gpu.rs
> +++ b/drivers/gpu/nova-core/gpu.rs
[ ... ]
> @@ -388,6 +391,8 @@ unsafe fn new(
>  #[pin_data]
>  pub(crate) struct Gpu<'gpu> {
>      pub(crate) spec: Spec,
> +    #[uses('gsp_resources)]
> +    vgpu: Option<VgpuManager<'chid_pool>>,
>      /// GSP event interrupt registration, and the enable of its subtree.
>      ///
>      /// Must be kept declared *before* `gsp_resources`, so that the hand=
ler is unregistered, and
[ ... ]
> @@ -596,6 +601,20 @@ pub(crate) fn new<'a>(
>                      bar1,
>                  )
>              },
> +
> +            vgpu: {
> +                let info =3D &gsp_resources.get_ref().boot_result.static=
_info;
> +                match gsp_resources.vgpu_state {
> +                    VgpuState::Disabled =3D> None,
> +                    VgpuState::Enabled { .. } =3D> Some(VgpuManager::new(
> +                        chid_pool.get_ref(),
> +                        info.fifo_engine_list(),
> +                        info.vmmu_segment_size,
> +                        cv!(TOTAL_CHANNELS.get()),
> +                    )),
> +                }
> +            },
> +
>          })
>      }

[Severity: High]
Does Gpu::vgpu invert its pin-init lifetimes and break the build here?

In struct Gpu, gsp_resources is declared before chid_pool, so pin_data
provides 'chid_pool: 'gsp_resources, not 'gsp_resources: 'chid_pool.
VgpuManager::new() unifies chid_pool.get_ref() and info.fifo_engine_list()
under one lifetime, so Option<VgpuManager<'chid_pool>> fails to compile.

Swapping the lifetimes to #[uses('chid_pool)] and
Option<VgpuManager<'gsp_resources>>, matching _gsp_subtree, fixes this.

A later patch in this series, commit "gpu: nova-core: vgpu: add instance
create/destroy", rewrites Gpu::vgpu and resolves the build error, but
leaving this unfixed breaks compilation and git bisect until then.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796642647.gi=
t.alkumar@nvidia.com?part=3D6
