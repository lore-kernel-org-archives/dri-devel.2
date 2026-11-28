Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85FCE606A31C
	for <dri-devel@archiver.kernel.org>; Sat, 28 Nov 2026 13:59:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mSkUJkPW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D13C010E739;
	Sat, 28 Nov 2026 13:59:41 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B3F3910E739
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 13:59:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C67E5605E4;
 Sat, 28 Nov 2026 13:59:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 552431F000C1;
 Sat, 28 Nov 2026 13:59:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1795874373;
 bh=pAyFWspsg2KJzxteq2b2BD5vP7dS0KowKr45fpgf8N8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=mSkUJkPWNt+KSTddnKVo/yDNvLBrSF8ttrhFhyIHq4GjozcPAa41srsmdKQgCVW6L
 b15bbX7WceK4Q+ysAu/9EZ8Jgjda8YGTwghSbA6MrnoPWdT4ZVMWfAzji1tpmJgIBL
 wIlHka3raQOeaYlGk7AvwcVXrbneoUrb6LCDVOswhhvEQPDOsdW1oA27WkrsmMTbYN
 9nahD9I0HvIjSjcgOcaL/lbJ20Vqnbw+ElHLPLJHlplZnJ0HfLYTpz2pDtXMEDF5ZM
 lnH179JvpgeAYnAWLhZFkdWEEanWYWiL28+VYtdkKgOvyZb9yRkoItJq3XF0S7JZfo
 STJV/rulHlnEA==
Message-ID: <sashiko-outbox-238737@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next 3/3] RDMA/mlx5: Try pinned revocable dmabuf
 import by default
To: "Edward Srouji" <edwards@nvidia.com>
Cc: linux-rdma@vger.kernel.org, dri-devel@lists.freedesktop.org,
 media-ci@linuxtv.org
In-Reply-To: <20261128-mlx5-pinned-revocable-dmabuf-v1-3-a4cde143a58e@nvidia.com>
References: <20261128-mlx5-pinned-revocable-dmabuf-v1-0-a4cde143a58e@nvidia.com>
 <20261128-mlx5-pinned-revocable-dmabuf-v1-3-a4cde143a58e@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 28 Nov 2026 13:59:32 +0000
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

commit d5740621fb40d604a240c4d889b540a19d43d88d
Author: Yishai Hadas <yishaih@nvidia.com>

RDMA/mlx5: Try pinned revocable dmabuf import by default

This commit attempts a pinned, revocable dma-buf attachment by default
when registering dma-buf MRs so the mkey can be sized exactly, falling
back to movable ODP dma-buf import when the exporter does not support it.

> diff --git a/drivers/infiniband/hw/mlx5/mr.c b/drivers/infiniband/hw/mlx5=
/mr.c
> index 4bd911e0596c6..55e6d8656692e 100644
> --- a/drivers/infiniband/hw/mlx5/mr.c
> +++ b/drivers/infiniband/hw/mlx5/mr.c
> @@ -430,7 +430,7 @@ static struct mlx5_ib_mr *alloc_cacheable_mr(struct i=
b_pd *pd,
>  	struct mlx5_ib_mr *mr;
>  	unsigned long page_size;
> =20
> -	if (umem->is_dmabuf)
> +	if (umem->is_dmabuf && !to_ib_umem_dmabuf(umem)->pinned)
>  		page_size =3D mlx5_umem_dmabuf_default_pgsz(umem, iova);
>  	else
>  		page_size =3D mlx5_umem_mkc_find_best_pgsz(dev, umem, iova,

[Severity: Medium]
Can an unprivileged user trigger the WARN_ON(!page_size) right below this
in alloc_cacheable_mr() when registering a pinned dmabuf MR?

UVERBS_METHOD_REG_DMABUF_MR only checks that offset and iova share the
same sub-page alignment, and ib_umem_dmabuf_get_pinned_revocable_and_lock()
validates offset + size against the dmabuf size without checking iova.
Previously, dmabuf MRs used mlx5_umem_dmabuf_default_pgsz() here and
checked mlx5_umem_dmabuf_find_best_pgsz() later in
mlx5_ib_dmabuf_mr_update_pas(), which returns -EINVAL without warning when
page_size is 0.

With pinned dmabuf MRs now calling mlx5_umem_mkc_find_best_pgsz() ->
ib_umem_find_best_pgsz() in alloc_cacheable_mr(), a user-supplied iova
where iova + length - 1 overflows u64 causes ib_umem_find_best_pgsz() to
return 0 and hit WARN_ON(!page_size) (likewise if KSM alignment constraints
clear the page-size bitmap).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261128-mlx5-pinne=
d-revocable-dmabuf-v1-0-a4cde143a58e@nvidia.com?part=3D3
