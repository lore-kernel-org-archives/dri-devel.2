Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACF09606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:04:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJjkl4JW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1921710E990;
	Thu, 17 Dec 2026 08:03:56 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 43F5110E348
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 08:03:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0D7514550A;
 Thu, 17 Dec 2026 08:03:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE75E1F01565;
 Thu, 17 Dec 2026 08:03:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797494629;
 bh=wNg9Yw3JCxHpUbv3juWWRsZJUGouC8RNoIeoC7iLWbQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=GJjkl4JWhS8wlMiHmawzXXsfQ5JsVbpqe2tpHDkE+8ToozOo7tQYkRj3WJNCdLc4e
 f+RfOiMcviFTCYnxxUpqFCpHXSkCNdXOYHQzHqrmagAqS8w5h+NNrmDsQkFZ007Jg5
 GjT7PqybvDX1j2zcaaQ8RROb5hws6A1QIlgcuWGUzxXbKCGCfZn3r3Cx8evd5t5Kyu
 ty2hGnWdkGMNQSWWaMzoZMkzbJyJlkfI5fnCKzrjgg4qYCmB4NndGToMm8fYp+36qs
 PYm/yaO7IgUnHhgTeTNERsvNDy32EnNmegHGv1D0E+sQ2ub7WlBelixv+rcHDL366j
 t1g7vv3V4iDQQ==
Message-ID: <sashiko-outbox-274748@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] drm/tyr: synchronize firmware sections for device
 after loading
To: "Shengqiang Zeng" <poilandgginchi@gmail.com>
Cc: dri-devel@lists.freedesktop.org, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261217-batch4-work-v1-3-03b589fbc5e2@gmail.com>
References: <20261217-batch4-work-v1-0-03b589fbc5e2@gmail.com>
 <20261217-batch4-work-v1-3-03b589fbc5e2@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 08:03:49 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/tyr: WC vmap aliases with SWIOTLB sync in
  Firmware::init_section_mem()
--

commit 73f98a48509865b3a1c24dee080469d9e90d269c
Author: Shengqiang Zeng <poilandgginchi@gmail.com>

drm/tyr: synchronize firmware sections for device after loading

This commit brackets the firmware section copy in
Firmware::init_section_mem() with bidirectional DMA sync_for_cpu() and
sync_for_device() calls on the BO's scatter-gather table.

> diff --git a/drivers/gpu/drm/tyr/fw.rs b/drivers/gpu/drm/tyr/fw.rs
> index aea151ff1f934..59d94c70522d3 100644
> --- a/drivers/gpu/drm/tyr/fw.rs
> +++ b/drivers/gpu/drm/tyr/fw.rs

[ ... ]

> @@ -179,10 +180,22 @@ fn init_section_mem(dev: &Device, mem: &mut KernelB=
o<'drm>, data: &KVec<u8>) ->
>              return Err(EINVAL);
>          }
> =20
> +        let sgt =3D mem.bo().sg_table(dev)?;
> +
> +        // SAFETY: This is a newly allocated, native shmem BO. `sg_table=
()` checks that
> +        // `dev` owns the BO and keeps its DMA_BIDIRECTIONAL mapping liv=
e. The MCU has
> +        // not been started, and no other CPU user has access to this fi=
rmware BO.
> +        unsafe { sgt.sync_for_cpu(dev, DataDirection::Bidirectional) };
> +
>          for (i, &byte) in data.iter().enumerate() {
>              vmap.try_write8(byte, i)?;
>          }
> =20
> +        // SAFETY: The mapping, device and direction are unchanged. All =
CPU writes
> +        // above have finished, and the MCU is only started after all se=
ctions have
> +        // been loaded. The CPU does not access this BO again before it =
is unmapped.
> +        unsafe { sgt.sync_for_device(dev, DataDirection::Bidirectional) =
};
> +
>          Ok(())
>      }

[Severity: High]
Can these bidirectional DMA sync calls corrupt the firmware BO when SWIOTLB
bounce buffering is active?

KernelBo::new() creates firmware shmem BOs with map_wc: true, so
mem.bo().vmap::<0>() maps the backing pages with pgprot_writecombine()
(non-cacheable MT_NORMAL_NC on arm64).

When SWIOTLB is active (for example with RAM above the GPU's pa_bits DMA
mask), sgt.sync_for_cpu() calls swiotlb_bounce(), copying the zeroed bounce
buffer into phys_to_virt(orig_addr) via the cacheable linear mapping and
leaving dirty zero cache lines.

The loop then writes the firmware through the non-cacheable WC vmap alias
without updating those dirty lines, so sgt.sync_for_device() bounces stale
zeroes back from phys_to_virt(orig_addr) into the bounce buffer fetched by
the MCU, breaking MCU boot.

On DMA-coherent devices, both sync calls are also no-ops and do not drain WC
stores.  Mapping firmware BOs cacheable (map_wc: false) would keep the CPU
writes consistent with swiotlb_bounce().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-batch4-wor=
k-v1-0-03b589fbc5e2@gmail.com?part=3D3
