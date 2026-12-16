Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99803606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:42:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hyoh95U+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F003C10E1FF;
	Wed, 16 Dec 2026 08:42:24 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B377810E1FF
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:42:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E846A618C1;
 Wed, 16 Dec 2026 08:42:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8260D1F01565;
 Wed, 16 Dec 2026 08:42:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797410537;
 bh=kYXA2NFfF19OqMitpVqRq7Cp0+bNJiMQfPxi9pz5myA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Hyoh95U+RNFf8kSCccuRby2LGfyENba+wUKnlzAgw+BOQ1kNZB4RJHCcB3LXgPxCC
 OPcL6sRBIknEK5fb/CWhmFsuyETf5sclGzJf+xNpzhbAkQFfDAhQ+bQ3hDbcM35HCV
 GrfRSlbdmPRogGeXBrPs2ozSRhPUJBXxTD96tGjCwl+JigDUjtkZcfAabOH1DD1oAI
 OAAw7I/e212cvpnWjS1iZGTXV5g2tv1epyS8IlJ2VLxGtU5m5S653euYiikWTMsOO1
 cD0mkmS0FLseOJ1LiaLHawFDeP1NNd51P63Nw+N3CvLgYo5rDeEDJJHtxjQwVGlT33
 soMxz9msLUesw==
Message-ID: <sashiko-outbox-272541@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dma-buf/udmabuf: serialize CPU sync and map sg_table
 bidirectionally
To: "Bin Luo" <luob87709@gmail.com>
Cc: dri-devel@lists.freedesktop.org, media-ci@linuxtv.org
In-Reply-To: <20261216083051.377-1-luob87709@gmail.com>
References: <20261216083051.377-1-luob87709@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 08:42:17 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dma-buf: unnecessary ubuf->lock on steady-state udmabuf CPU
  sync fast path
--

commit 42e1fe400435c8e2aea2fd8e89516d99daabce96
Author: Bin Luo <luob87709@gmail.com>

dma-buf/udmabuf: serialize CPU sync and map sg_table bidirectionally

This commit adds a per-buffer mutex to serialize ubuf->sg allocation and CPU
sync in begin_cpu_udmabuf() and end_cpu_udmabuf(), and maps ubuf->sg with
DMA_BIDIRECTIONAL.

> diff --git a/drivers/dma-buf/udmabuf.c b/drivers/dma-buf/udmabuf.c
> index 018937435356e..70d68c47ac689 100644
> --- a/drivers/dma-buf/udmabuf.c
> +++ b/drivers/dma-buf/udmabuf.c

[ ... ]

> @@ -231,22 +232,26 @@ static int begin_cpu_udmabuf(struct dma_buf *buf,
>  {
>  	struct udmabuf *ubuf =3D buf->priv;
>  	struct device *dev =3D ubuf->device->this_device;
> +	int ret =3D 0;
> +
> +	mutex_lock(&ubuf->lock);
> =20
>  	if (!ubuf->sg) {
> -		ubuf->sg =3D get_sg_table(dev, buf, direction);
> -		if (IS_ERR(ubuf->sg)) {
> -			int ret;
> -
> -			ret =3D PTR_ERR(ubuf->sg);
> -			ubuf->sg =3D NULL;
> -			return ret;
> -		} else {
> -			ubuf->sg_dir =3D direction;
> +		struct sg_table *sg;
> +
> +		sg =3D get_sg_table(dev, buf, DMA_BIDIRECTIONAL);
> +		if (IS_ERR(sg)) {
> +			ret =3D PTR_ERR(sg);
> +			goto out_unlock;
>  		}
> +		ubuf->sg =3D sg;
>  	}
> =20
>  	dma_sync_sgtable_for_cpu(dev, ubuf->sg, direction);
> -	return 0;
> +
> +out_unlock:
> +	mutex_unlock(&ubuf->lock);
> +	return ret;
>  }
> =20
>  static int end_cpu_udmabuf(struct dma_buf *buf,
> @@ -254,12 +259,20 @@ static int end_cpu_udmabuf(struct dma_buf *buf,
>  {
>  	struct udmabuf *ubuf =3D buf->priv;
>  	struct device *dev =3D ubuf->device->this_device;
> +	int ret =3D 0;
> =20
> -	if (!ubuf->sg)
> -		return -EINVAL;
> +	mutex_lock(&ubuf->lock);
> +
> +	if (!ubuf->sg) {
> +		ret =3D -EINVAL;
> +		goto out_unlock;
> +	}
> =20
>  	dma_sync_sgtable_for_device(dev, ubuf->sg, direction);
> -	return 0;
> +
> +out_unlock:
> +	mutex_unlock(&ubuf->lock);
> +	return ret;
>  }

[Severity: Medium]
Does ubuf->lock need to be acquired on every begin_cpu_udmabuf() and
end_cpu_udmabuf() call after ubuf->sg is initialized?

ubuf->sg is write-once (allocated once in begin_cpu_udmabuf() and freed only
in release_udmabuf()), and DMA sync only reads the scatterlist.  On coherent
platforms, taking ubuf->lock unconditionally turns every DMA_BUF_IOCTL_SYNC
from a lock-free no-op into a mutex lock/unlock.

On non-coherent or SWIOTLB platforms, holding ubuf->lock across
dma_sync_sgtable_for_{cpu,device}() serializes concurrent callers on a shar=
ed
buffer for the entire cache maintenance or bounce-copy traversal.

Reading ubuf->sg with smp_load_acquire() on the fast path in both callbacks
and taking ubuf->lock only on the one-time NULL path of begin_cpu_udmabuf()
(publishing with smp_store_release()) would avoid steady-state locking.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216083051.377-=
1-luob87709@gmail.com?part=3D1
