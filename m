Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A57E6606A329
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 11:19:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YwdmmSl4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0595C10EFBE;
	Thu, 17 Dec 2026 11:19:08 +0000 (UTC)
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com
 [209.85.128.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 19C8110E00E
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 11:19:01 +0000 (UTC)
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so6125175e9.2
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 03:19:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797506339; cv=none;
 d=google.com; s=arc-20260327;
 b=GdJJrzP1iOmdyp3cD5rS4gMMRr1/uORc3fETCbq53yCB6MiWAGh+tqms0fvb/wD5XM
 jtQBUWCeWXy+oo+ZYjMeOyYgahLmtTr8s+HbMbO7AsdO+6Y9fCtnOeLUA7Pe767aa1KG
 Px7tFL7ks5L5WA8IYrAwdgN/85GRsQWsmaUqJ/etEHPWWAihxaCsBSnOLt6npJTZFkVc
 ioA7xJ+ZZY+h04MLCIZkotrAOZ5fau/8mmwDuBXjKb5+4ngjTZawWjqwztFtJCfNQzqI
 lQYVJu4sa6QgW8cPPziWQGDo/dmuUG+TxA4yhQGNPbqjy16XWcMxUlZxgCh9newjVDm1
 Wc5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=20uNjc/hdtEBh7qPWkg5hKRbE9a78om9V/DMHo/nBj0=;
 fh=n9dU3i5kQPBG8KJS6aJC46h33B/C+3MB3reUNjDZq4I=;
 b=kQIlCj84g+E+zIiNgQKAWonv4BD5jfQ9IjCKtCFwFShdknov9C48Q8jYNBhbQ4iRCQ
 bMaSKjVlHwlhc/3tqG0b0PtATfX4np75hDBSZ+zlexj9f/IkwAmAZ1gCgTYhuAyEsycY
 sNBlqeq0DD4pSyst4e2ufC27bxHa2svSDq0Eti/gfsNuQReUzT+qHs/gQxXpeaDmUpAm
 b2QB6jE/1Lc8Cl6sXRKz1QARYkf+c8x3bWcuOfkbT2XpYWTDHB5hKI7M2Ml7+sIg2rOJ
 eV3hm26Q/SF+sIWuQixcibzx/JuYP2TkEUlBuR8BZo7PR4nbpBbFItWWVRCRU3wlYXKO
 2cTw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797506339; x=1798111139; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=20uNjc/hdtEBh7qPWkg5hKRbE9a78om9V/DMHo/nBj0=;
 b=YwdmmSl4r4zM4a8YQc6/XTn2cSwIV7vX6aOVB370HOMjWj8nZh4c95vPZf8gB6Zoqq
 2LXaRExdd7LZ8sKnoGvpoZIweGbrcXmIxd97jdcFY7QV1GWfK+B2YLvCSnsKvVsIOmhT
 Hvx6w0r+CumuDkzj51vh70eUdKsjexE4QapHj1QMbQUaC5RA/PhbsPfjwugxfmdc4bd9
 HbUb5jOBKfkF8VBiPxsa427iI2HsPcrE5UckG5syE9Z9JmTgjEpNIgre6iTjPPaFuqO2
 g9WCHSks/+KfNzOF3Qqnp6SFn+Y0v3nbM8676DTgGSDPrwxfiegf8I9b5iS30OR1lvCL
 zeUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797506339; x=1798111139;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=20uNjc/hdtEBh7qPWkg5hKRbE9a78om9V/DMHo/nBj0=;
 b=sTsAz654A7KqgIvqhl6pUpzFvBz08DptzMoewdneJzM9Mtdxptdxd/3KwOj7Nbfg8L
 jQbGE6tizTIK+KsObsVmy30F2gkH4qRP2G8X5bcZ9ztfpQK+95Avg0xB0oNn2DilZ1Et
 jbYNPFxVNSHSdIirDTgVDUqLDL7AhXC4YTk8HFYhWz95bCVYjPNYo7rIhjVCehT7IicQ
 d341qRTUFAqyj5K54dPynEmVKZoNzKonCHYw6kDOimd4wFZhpIjgfDYXQoPS/XcYpQjZ
 NBEWB/XY4yo550vPoEBlMcv+WnhmUuqGJJxaZpsOIRxS0WTkTodXWbc51Z7Smv0rMDul
 nJ/A==
X-Gm-Message-State: AB4q+uG1Qot4OmzwYpA0/CD9fPqDH2F2RfPvkkdzbL7qa/5q79UeZbUQ
 WTCZr9989M+tpew6htBUNsrBRgPrymfd/VvnZC2ktdVuRhYC32+4j6pNGAmJWaZcFEEYyeJ3X0U
 2yI1Efd+oZlhzLwXFDlGUuqbY2YuvJbU=
X-Gm-Gg: AZFdTZecsruv1OyU9MfQkLJRfJixEs5lg4kLb17KaY3gJbF/e0rkXtGMYwHwJu6FQH7
 dkREIrtSlxc6qCZRZdiAXuaVHGVbebMOFIJ4rvFKdwuYtSoRuT17s4U/Juk7Lq0o8iRpwsXxC7B
 9p322EMSq/fBP5smuzErf0y/SbmSpHFjNlOeZY8ngg6u5DOxczyX+xYkVLGzB5rjep3Y0bkV0pb
 GgCkxj7l/5qYFOMBWHUqqGhKtsMB8jbrX/yozuUhu3m9SUasUc5CMYiUrap2D8xqLYOknkF5K41
 bMnNdBM5rYau867+DOoljem3B+0OvTt2wi7KpFMSjUvttQ35biFuc+Tc6Rt7i3xnr/9kjTzVGnh
 onE1I/tIfxK5mk9Go4I2bADrKVrHSJ5W/Ne80qeszb9OhQkAAeZmdcwehSb0JHZas6QtpBRuLOF
 TJbnM76Dv9L5MSNG0sSuYeTfY6NggA3Pa5YrHXAA==
X-Received: by 2002:a05:600d:3:b0:4bc:290e:3f46 with SMTP id
 5b1f17b1804b1-4bd9e0eeb99mr20132135e9.33.1797506339162; Thu, 17 Dec 2026
 03:18:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217-batch4-work-v2-0-f1f3d101d82d@gmail.com>
 <20261217-batch4-work-v2-3-f1f3d101d82d@gmail.com>
 <sashiko-outbox-274926@kernel.org>
In-Reply-To: <sashiko-outbox-274926@kernel.org>
From: Poil Zero <poilandgginchi@gmail.com>
Date: Thu, 17 Dec 2026 19:18:44 +0800
X-Gm-Features: Aa3M54qrYrXcIsWbTfe1adFXnCFzBeGzD3tWi8k_YOQnwkaOEr2WD9UtfE9QQuU
Message-ID: <CAGdLfDf=54qW2abQp1UqZMz7VG0o5PQM4b02Tjg=DzZjcX2-HQ@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] drm/tyr: synchronize firmware sections for device
 after loading
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, ojeda@kernel.org, gary@garyguo.net
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I'll look into the rounding and channel state issues, and update
the commit message in patch 2/2. I'll allow time for maintainer
feedback and address the findings together in the next revision.

Shengqiang Zeng

<sashiko-bot@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=8817=E6=97=A5=E5=91=
=A8=E5=9B=9B 17:48=E5=86=99=E9=81=93=EF=BC=9A
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] drm/tyr: map_wc=3Dfalse breaks firmware visibility on
>   dma-coherent GPUs
> - [Medium] drm/tyr: vmap alias kept live across sync_for_device() in
>   init_section_mem()
> --
>
> commit 49c09768ddf019739a5201c4c83db1f64fd820bc
> Author: Shengqiang Zeng <poilandgginchi@gmail.com>
>
> drm/tyr: synchronize firmware sections for device after loading
>
> This commit switches kernel-owned Tyr buffer objects to cacheable mapping=
s
> and wraps firmware section writes in DMA ownership transfers for the CPU =
and
> device.
>
> > diff --git a/drivers/gpu/drm/tyr/fw.rs b/drivers/gpu/drm/tyr/fw.rs
> > index aea151ff1f934..3c9ae8010fa9b 100644
> > --- a/drivers/gpu/drm/tyr/fw.rs
> > +++ b/drivers/gpu/drm/tyr/fw.rs
>
> [ ... ]
>
> > @@ -179,10 +180,22 @@ fn init_section_mem(dev: &Device, mem: &mut Kerne=
lBo<'drm>, data: &KVec<u8>) ->
> >              return Err(EINVAL);
> >          }
> >
> > +        let sgt =3D mem.bo().sg_table(dev)?;
> > +
> > +        // SAFETY: This is a newly allocated, cacheable native shmem B=
O. `sg_table()` checks that
> > +        // `dev` owns the BO and keeps its DMA_BIDIRECTIONAL mapping l=
ive. The MCU has
> > +        // not been started, and no other CPU user has access to this =
firmware BO.
> > +        unsafe { sgt.sync_for_cpu(dev, DataDirection::Bidirectional) }=
;
> > +
> >          for (i, &byte) in data.iter().enumerate() {
> >              vmap.try_write8(byte, i)?;
> >          }
> >
> > +        // SAFETY: The mapping, device and direction are unchanged. Al=
l CPU writes
> > +        // above have finished, and the MCU is only started after all =
sections have
> > +        // been loaded. The CPU does not access this BO again before i=
t is unmapped.
> > +        unsafe { sgt.sync_for_device(dev, DataDirection::Bidirectional=
) };
> > +
> >          Ok(())
> >      }
>
> [Severity: Medium]
> Does keeping the cacheable vmap alias live across sgt.sync_for_device()
> violate the vmap DMA coherency rules?
>
> With map_wc set to false, mem.bo().vmap::<0>() creates a cacheable vmallo=
c
> alias earlier in init_section_mem() and does not drop it until function e=
xit.
> dma_sync_sgtable_for_device() and SWIOTLB bounce copies operate on the
> physical linear mapping rather than the vmap alias.
>
> On architectures with VIVT or VIPT-aliasing D-caches, such as 32-bit ARM
> permitted by CONFIG_DRM_TYR, dirty firmware bytes in the vmap alias are n=
ot
> flushed until vunmap() runs flush_cache_vunmap() on drop, so the device s=
ync
> can observe stale data and corrupt firmware loading.
>
> Acquiring vmap after sgt.sync_for_cpu() and dropping it before
> sgt.sync_for_device() would keep the vmap alias coherent with the DMA
> ownership transfers.
>
> > diff --git a/drivers/gpu/drm/tyr/gem.rs b/drivers/gpu/drm/tyr/gem.rs
> > index 3bf3787f5c3fd..b0ffdb7e914e2 100644
> > --- a/drivers/gpu/drm/tyr/gem.rs
> > +++ b/drivers/gpu/drm/tyr/gem.rs
> > @@ -118,7 +118,8 @@ pub(crate) fn new(
> >              ddev,
> >              bo_size,
> >              shmem::ObjectConfig {
> > -                map_wc: true,
> > +                // Match the cacheable linear mapping used by SWIOTLB =
bounce copies.
> > +                map_wc: false,
> >                  parent_resv_obj: None,
> >              },
> >              BoCreateArgs { flags: 0 },
>
> [Severity: Medium]
> Can switching KernelBo::new() to map_wc: false break firmware visibility =
on
> dma-coherent Mali Valhall CSF platforms?
>
> Tyr binds to the generic arm,mali-valhall-csf compatible, whose Devicetre=
e
> binding permits dma-coherent.  When dev_is_dma_coherent(dev) is true, bot=
h
> dma_direct_sync_sg_for_device() and iommu_dma_sync_sg_for_device() skip
> arch_sync_dma_for_device() and assume the device snoops CPU caches.
>
> Tyr currently hardcodes the GPU and MMU to non-coherent operation:
> COHERENCY_ENABLE is never programmed, MEMATTR::attribute_from_mair() alwa=
ys
> encodes Coherency::MidgardInnerDomain, and coherent_walk is false.
>
> On a dma-coherent platform without SWIOTLB bouncing, writes to the cachea=
ble
> firmware BO stay dirty in the CPU D-cache while the non-coherent MCU fetc=
hes
> stale or zeroed DRAM bytes, causing firmware boot and probe to fail.
>
> Either enabling GPU coherency when dev_is_dma_coherent(dev) is true or
> rejecting dma-coherent devices at probe time would avoid this regression.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-batch4-w=
ork-v2-0-f1f3d101d82d@gmail.com?part=3D3
