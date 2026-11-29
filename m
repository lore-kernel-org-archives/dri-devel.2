Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7824606A31C
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 15:45:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hseP0Crw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 584FB10E0CF;
	Sun, 29 Nov 2026 15:45:16 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B6E7D10E0CF
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 15:45:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D10E260D2E;
 Sun, 29 Nov 2026 15:45:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DEC71F000C1;
 Sun, 29 Nov 2026 15:45:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1795967108;
 bh=Iqi4j9G/r+SnICml2hhB/J/ZOJPilwIm3ZW4uuQ0rTo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=hseP0CrwLFcBPGSHLHPqszq/crgo6Hq4Tw57pKlvRVz4odc94+1XXVc3xZnE82AIO
 4woJFuANoa5WHZipt8kN5nWcBQzl3K6H5PogzGiRwlm+Lp3wRi4RUCPSVKsjMYkKoZ
 DnrB7E+zbQYbYbC3o6Z5d3pOXB1JOaqoENjkCDYPU6EDyGes+mKsfLr0bdftOfsZWy
 jjbP6SjfnSsEVINYUj15Yk1M4mALtOzxAmF1myTB7FOyb127BN5Pnm0ERxu4VzvVMG
 dhsIGWtIRoK9293mJwnmuLqVd8bbgKdHdAQuAQhxrnkuyqtV+J8ZRvaXiFJpJtTrAI
 dBwn5l5wzte4w==
Message-ID: <sashiko-outbox-239770@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next v2 3/3] RDMA/mlx5: Try pinned revocable dmabuf
 import by default
To: "Edward Srouji" <edwards@nvidia.com>
Cc: linux-rdma@vger.kernel.org, dri-devel@lists.freedesktop.org,
 media-ci@linuxtv.org
In-Reply-To: <20261129-mlx5-pinned-revocable-dmabuf-v2-3-830a412a3369@nvidia.com>
References: <20261129-mlx5-pinned-revocable-dmabuf-v2-0-830a412a3369@nvidia.com>
 <20261129-mlx5-pinned-revocable-dmabuf-v2-3-830a412a3369@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 15:45:07 +0000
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] RDMA/mlx5: user-triggerable WARN_ON(!page_size) in
  alloc_cacheable_mr()
--

commit 3a4c35010e9f8b10e62196ece5aade6e6065212c
Author: Yishai Hadas <yishaih@nvidia.com>

RDMA/mlx5: Try pinned revocable dmabuf import by default

This commit attempts a pinned, revocable dma-buf attachment by default
when registering a dma-buf MR so that the mkey can be sized exactly,
falling back to a movable ODP import only when the exporter does not
grant it.

> diff --git a/drivers/infiniband/hw/mlx5/mr.c b/drivers/infiniband/hw/mlx5=
/mr.c
> index 3c59cfbbbd19f..0ba82356963dd 100644
> --- a/drivers/infiniband/hw/mlx5/mr.c
> +++ b/drivers/infiniband/hw/mlx5/mr.c
> @@ -443,7 +443,7 @@ static struct mlx5_ib_mr *alloc_cacheable_mr(struct i=
b_pd *pd,
>  	struct mlx5_ib_mr *mr;
>  	unsigned long page_size;
> =20
> -	if (umem->is_dmabuf)
> +	if (umem->is_dmabuf && !to_ib_umem_dmabuf(umem)->pinned)
>  		page_size =3D mlx5_umem_dmabuf_default_pgsz(umem, iova);
>  	else
>  		page_size =3D mlx5_umem_mkc_find_best_pgsz(pd_to_mdev(pd), umem,

[Severity: Medium]
Can userspace trigger WARN_ON(!page_size) right below this when
registering a pinned dma-buf MR?

Previously all dma-buf MRs took the mlx5_umem_dmabuf_default_pgsz()
branch here and checked mlx5_umem_dmabuf_find_best_pgsz() later in
mlx5_ib_dmabuf_mr_update_pas(), which returns -EINVAL without a warning
when page_size is 0.  Now pinned dma-buf MRs call
mlx5_umem_mkc_find_best_pgsz() -> ib_umem_find_best_pgsz() in
alloc_cacheable_mr().  Because UVERBS_METHOD_REG_DMABUF_MR only checks
that offset and iova share the same sub-page alignment, a user-supplied
iova where iova + umem->length - 1 overflows u64 causes
ib_umem_find_best_pgsz() to return 0 and hit WARN_ON(!page_size).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129-mlx5-pinne=
d-revocable-dmabuf-v2-0-830a412a3369@nvidia.com?part=3D3
