Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9733E606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:04:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bagus.my.id header.i=@bagus.my.id header.a=rsa-sha256 header.s=google header.b=Vj0jQTK2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 28712112D62;
	Thu, 17 Dec 2026 08:04:29 +0000 (UTC)
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com
 [209.85.208.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4008E10EA43
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 20:28:08 +0000 (UTC)
Received: by mail-lj1-f171.google.com with SMTP id
 38308e7fff4ca-3b2069b8551so596971fa.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 12:28:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797452886; cv=none;
 d=google.com; s=arc-20260327;
 b=I63iU6ixkv1fJc4u/l5W8UO/bAm5mldBbK0yRhjKbxGBrY3iP3GnFB34yGxh3Bgvp0
 ANrmi0oqLIADQ2GFhsFoFvybG1zVkJw/46rluDJk1002Ev8hjMqWMbPU3y6NB9TqUFkw
 nOWZ0x3ZYs+LVgOuYW78N7wZoYGF4lTsdOYSeJerrAshXTczikBbxXLIDv0H/HRg3XcA
 +6FDupD0Gdsezxb7HQfiuHL5mGFSwei4/O/0qG86qbm0giFjRh3COsuUmON9rPTrPzCV
 QwxCp1aZBLY3S01wqmGOeJP/2cV/mnzyIsYGCr6cpwjqgdO+lgJ5Hj0gSHLorHRPoiKc
 PnJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=yulHa629YTNxmHTsO4DJqi1UEowq+I7TS+2CyyjgCWc=;
 fh=dE/wQusRLCe01+jNSQw4csKGGly5vaYFR8tQqRmft4s=;
 b=Da4fiVJOMJjPsb/XDmFLRS6LoVDbOAX1eE1nGpUNR25WelDvHEYXHrZsskNcLDfXKy
 8Zd5lRQDLz6hp4RPEx9hmizPiXSBYtnIOhpURGhC4jnDXddR+WH0CgmnfzNe4b7Q8V9/
 vsVlp3ta+38ngo+DJYhAWZz5VaWuHI6iNgfWD6h1Ia0LT8wrpimzT80AOZPVEHeVlph+
 FJXGol1xOQmnitBrQKv8nDr9U4SMDaE8U/BtEmh+PkVlvdAkdJ4Yl5zepAw81qHo7Y0k
 Rkb1VQ7midOrvmX6H1VaqFVu63dqeHnPqXhkdc/inbSI2hIOeKyNEsctIiFXA/KGexqL
 qrRg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=bagus.my.id; s=google; t=1797452886; x=1798057686; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=yulHa629YTNxmHTsO4DJqi1UEowq+I7TS+2CyyjgCWc=;
 b=Vj0jQTK2x5jBDgE72U1JdAy4uob/D9xyHAjuFgi1An9OVKUoqaAdiMTcVhdpYmpYx/
 KG34n35/qOw7sBUpZGLgHUAlbWvrEuEkHSXw2l5WCDcTOtn/7mBkGPCP2gAHpiFQJgYr
 fAw+RkfGX47BwT0QWB1343UBtVbuyTV8kA8Vw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797452886; x=1798057686;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=yulHa629YTNxmHTsO4DJqi1UEowq+I7TS+2CyyjgCWc=;
 b=j1BZJ4uVCrQrvZ3Qa4hnbLgUAGG9OpMxAXl90Go4vhqLQKcJRyXbs1MmRAvRcYJYB1
 Wuj2ndDicmamDXqkSHig1u0BFZP/iWnXDz3YnSKlx386a4NtdJHxeya1Y3FC4KwjKlTT
 qSletP0l77bLgMIO+IKSWNzLN6JhWZXAgJdpCwtIfI/60EMu5vt0h4aJglwFk2fPEpjk
 g7a1OV4gKf/vLfeNfzhDQTWAr9/KBSFn64VY6T4scpPYzyO8VcxknLrIA5IhZhmVJ3Ym
 KUocHiH2X5wITUoBNK/FlR5CL+MHX/3F7Hru6o2gbwt76xtSlDyqiquvGWRr9CjVbGhx
 0vRA==
X-Forwarded-Encrypted: i=1;
 AL+hErGo3YZPJc7ZIAouMGqNi/1LHSLAzuSx/N0FdMDWWg9ch42B/kwYTRCLEDoG2u6HrF29obfWji8UtV4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHV2F8EFBBqGVorJD0NahZibflZ+eLt32gDuSa4u0jzmxq/i0JJ
 kpOFE8vVSN3ScKGJjlXlVre6Hpbrd4YbjHVFXbVvQiYBSGSPBzA7DHLyfuOd7Xe/e5gG1WPrqmE
 SNRVgDjuUiK9CiZpyG1MW4yLyLC+S5R6YqPQitGzcQg==
X-Gm-Gg: AZFdTZdkdh8BS33gTQKejYh5Uz2aEgKBLd0/IkjwdAl469LaL1tPHR/asdUm637/N83
 TIGM7gwLDK8kyp+092Ik6mDxW1BQ3TKww1kWC1N7xSAuoYbdRmFrrZlmjnYnB1Qdy2zYkJR0AUo
 PNxF0WhD8qiRauXNg0mlN2NP9oHR2Yql4cbjPBvm0M+QdvsizFEQVw3RwvJWiAPgAAYxVpCSYyM
 s60tBu7KLKFG9wwtjuSwThRPqoe8rwmRwJ/b+2AULvBOTIkxkV7kyEPrFkR3S3PdLMeqFW7PYvp
 DUP1gGIVhbvSA7JZxp2q/ClzzPm+l0Rl3NL2ZgoLQtcfry4VJymT6OHUmwuDVSt8/WgkgdxMykD
 F4t5tDrzY1nb2a39vK13u/EhxI6wDEJYsFK2gfDwk7j8wEfEmzQQNijHT
X-Received: by 2002:a05:651c:2103:b0:3ab:3bf3:1606 with SMTP id
 38308e7fff4ca-3b9c9ee0b56mr12037811fa.24.1797452886009; Wed, 16 Dec 2026
 12:28:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216-drm-prime-max-seg-v1-1-7d2d3894730b@bagus.my.id>
 <0ff0f498-d5c9-40a0-8b67-bc84483186b6@amd.com>
 <6ea77e23-d2b7-441b-aee0-3fdeb87a6d2a@arm.com>
In-Reply-To: <6ea77e23-d2b7-441b-aee0-3fdeb87a6d2a@arm.com>
From: Bagus Hanindhito <hanindhito@bagus.my.id>
Date: Wed, 16 Dec 2026 14:27:30 -0600
X-Gm-Features: Aa3M54rekEPa0glZy4tFho9mpp70y1d8mhONtShVwamD2sKwZI7mvNkTTp6kIzU
Message-ID: <CAPAXV5=tTzKEHz3xPi-c-HKxZv3EXet1qi7_CfOdtmzp5rsMow@mail.gmail.com>
Subject: Re: [PATCH] drm/prime: Respect the max segment size in
 drm_prime_pages_to_sg()
To: Robin Murphy <robin.murphy@arm.com>
Cc: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 intel-xe@lists.freedesktop.org, Matthew Brost <matthew.brost@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Thu, 17 Dec 2026 08:04:22 +0000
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 05:08:05PM +0000, Robin Murphy wrote:
> On 16/12/2026 12:14 pm, Christian K=C3=B6nig wrote:
> > On 12/16/26 04:49, Bagus Hanindhito via B4 Relay wrote:
[...]
> > > Drivers that do not call dma_set_max_seg_size() get the default limit
> > > of 64 KiB, which is also the PCI default, so their exported sg tables
> > > can have more and smaller segments than before.
> >
> > Yeah that is clearly a no-go.
> TBH, for the regularity with which this seems to come up, if we don't
> anticipate any real DRM device having the DMA limitations of a 1990s ATA
> controller, I wonder whether we shouldn't just do something like the
> below...

Thanks, that would solve the 64 KiB problem. For PCI devices the
default boundary of 0xffffffff gives 2 GiB, which also keeps a segment
plus its boundary padding below 4 GiB, so drm_prime_pages_to_sg() could
then use dma_get_max_seg_size() without hurting drivers that never set
it.

One detail: drm_prime_pages_to_sg() uses drm_dev_dma_dev(dev), which is
dev->dma_dev for drivers like udl and gud, so the check would need to
look at that device rather than dev->dev.

Christian, thanks for the swiotlb note. I will drop that comment.

If you are both fine with this direction, I can send a v2 as a series
with Robin's change first and the drm_prime change on top, and test it
on the B70 setup again. Robin, would you rather send your patch
yourself, or may I include it with your Signed-off-by?

Thanks,
Bagus

On Wed, Dec 16, 2026 at 11:08=E2=80=AFAM Robin Murphy <robin.murphy@arm.com=
> wrote:
>
> On 16/12/2026 12:14 pm, Christian K=C3=B6nig wrote:
> > On 12/16/26 04:49, Bagus Hanindhito via B4 Relay wrote:
> >> From: Bagus Hanindhito <hanindhito@bagus.my.id>
> >>
> >> drm_prime_pages_to_sg() limits the segments of the sg table it builds
> >> with dma_max_mapping_size(). That is the largest mapping the DMA backe=
nd
> >> can handle, and the direct and IOMMU backends return SIZE_MAX for it
> >> unless swiotlb bounce buffering is used. The segment size limit that
> >> drivers set with dma_set_max_seg_size() is not used, so physically
> >> contiguous pages are merged into segments of up to 4 GiB - 4 KiB.
> >>
> >> xe sets that limit to 2 GiB - 4 KiB, because with larger segments the
> >> padding that iommu_dma_map_sg() adds for the segment boundary can
> >> overflow the 32-bit sg->length. Its dma-buf exports of system memory
> >> BOs did not get the limit, and a second GPU behind an IOMMU failed to
> >> import BOs larger than 4 GiB. A pending xe fix builds that sg table
> >> itself [1].
> >>
> >> Use the smaller of the two limits, min_not_zero() of
> >> dma_max_mapping_size() and dma_get_max_seg_size(), as suggested for
> >> the same code in videobuf2 [2].
> >>
> >> Drivers that do not call dma_set_max_seg_size() get the default limit
> >> of 64 KiB, which is also the PCI default, so their exported sg tables
> >> can have more and smaller segments than before.
> >
> > Yeah that is clearly a no-go.
> TBH, for the regularity with which this seems to come up, if we don't
> anticipate any real DRM device having the DMA limitations of a 1990s ATA
> controller, I wonder whether we shouldn't just do something like the
> below...
>
> Cheers,
> Robin.
>
>
> diff --git a/drivers/gpu/drm/drm_drv.c b/drivers/gpu/drm/drm_drv.c
> index 0cdc606af8d1..d52be252fc31 100644
> --- a/drivers/gpu/drm/drm_drv.c
> +++ b/drivers/gpu/drm/drm_drv.c
> @@ -29,6 +29,7 @@
>   #include <linux/bitops.h>
>   #include <linux/cgroup_dmem.h>
>   #include <linux/debugfs.h>
> +#include <linux/dma-mapping.h>
>   #include <linux/export.h>
>   #include <linux/fs.h>
>   #include <linux/module.h>
> @@ -1055,6 +1056,22 @@ static void remove_compat_control_link(struct drm_=
device *dev)
>         kfree(name);
>   }
>
> +/* Drivers forgetting to set max_seg_size is a common issue */
> +static void drm_dev_check_dma_parms(struct device *dev)
> +{
> +       size_t sz;
> +
> +       if (!dev->dma_parms || dma_get_max_seg_size(dev) !=3D SZ_64K)
> +               return;
> +
> +       sz =3D rounddown_pow_of_two(dma_get_seg_boundary(dev));
> +       if (sz =3D=3D SZ_64K)
> +               return;
> +
> +       dma_set_max_seg_size(dev, sz);
> +       dev_warn(dev, "max_seg_size apparently not set by driver; adjuste=
d to %zu\n", sz);
> +}
> +
>   /**
>    * drm_dev_register - Register DRM device
>    * @dev: Device to register
> @@ -1126,6 +1143,8 @@ int drm_dev_register(struct drm_device *dev, unsign=
ed long flags)
>         drm_panic_register(dev);
>         drm_client_sysrq_register(dev);
>
> +       drm_dev_check_dma_parms(dev->dev);
> +
>         DRM_INFO("Initialized %s %d.%d.%d for %s on minor %d\n",
>                  driver->name, driver->major, driver->minor,
>                  driver->patchlevel,
>

Bagus sent from smartphone; Apologize for brevity.
