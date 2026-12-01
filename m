Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D698C606A320
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 19:23:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQ5+oNvu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4739510EA45;
	Tue,  1 Dec 2026 19:23:08 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 249E110EA45
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 19:23:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E3281444C3;
 Tue,  1 Dec 2026 19:23:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B69BE1F0089A;
 Tue,  1 Dec 2026 19:23:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796152981;
 bh=Y9NE/9yfuKWdlalo+FBcBawk2j4lZFn6lYs1LpY7QtU=;
 h=From:To:Cc:In-Reply-To:References:Subject:Date;
 b=OQ5+oNvuAGab1sOUFe9EcWgt5IrBJaouOIg+Ie2FuQ20TuZ1BPvlNfJV7lZ/hqc1X
 n5BDn5blaaHnJbKHrdj9QxFhKFXiyRHIIqGeIltIGmSQ3jSF10EM7uhfbh5jGi6DOL
 Pz2ZCg+X8A+mk1bGaGN3+yOB+0zxvkQkaZzQ2aV84GhP5Z3cv24nNp/DkrFvhnkuWO
 4tjpv249cQKzT3WjO3ONiuYuEYGsz+R0UTzijdoacT71kaTGhc338tueqJ1DnmgCvH
 PmLRiSPBuC7sI+8eaps85Ib52peU8OPXI6Eib0nJm2/W3qeoyFRyz//V7dfnGm1E68
 HV+BO1uVrqE+g==
From: Leon Romanovsky <leon@kernel.org>
To: Jason Gunthorpe <jgg@ziepe.ca>, Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, Edward Srouji <edwards@nvidia.com>
Cc: linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linaro-mm-sig@lists.linaro.org, Chiara Meiohas <cmeiohas@nvidia.com>, 
 Yishai Hadas <yishaih@nvidia.com>
In-Reply-To: <20261129-mlx5-pinned-revocable-dmabuf-v2-0-830a412a3369@nvidia.com>
References: <20261129-mlx5-pinned-revocable-dmabuf-v2-0-830a412a3369@nvidia.com>
Subject: Re: [PATCH rdma-next v2 0/3] RDMA/mlx5: Support pinned revocable
 dma-buf import
Message-Id: <179615297780.446826.7403965973568984703.b4-ty@b4>
Date: Tue, 01 Dec 2026 21:22:57 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-d2b70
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sun, 29 Nov 2026 17:25:07 +0200, Edward Srouji wrote:
> Today mlx5 imports every dma-buf as movable. The mkey is sized for the
> worst case, one entry per PAGE_SIZE of the dma-buf, and an invalidation
> zaps the mkey and relies on ODP page faults to map it again. This makes
> dma-buf MRs depend on CONFIG_INFINIBAND_ON_DEMAND_PAGING, and wastes
> translation entries for exporters that never move their memory, such as
> when GPU or device memory is registered for peer-to-peer DMA.
> 
> [...]

Applied, thanks!

[1/3] RDMA/uverbs: Permit dma-buf export to work with pinned importers
      https://git.kernel.org/rdma/rdma/c/fd94c97b8495c7
[2/3] RDMA/mlx5: Move dma-buf MR init out of ODP-only compilation
      https://git.kernel.org/rdma/rdma/c/a460c35a999e00
[3/3] RDMA/mlx5: Try pinned revocable dmabuf import by default
      https://git.kernel.org/rdma/rdma/c/bd3cf336bedb1f

Best regards,
-- 
Leon Romanovsky <leon@kernel.org>

