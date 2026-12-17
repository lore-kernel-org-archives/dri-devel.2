Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33E6F606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 07:59:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WpHeVvBy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9A26310E9D0;
	Thu, 17 Dec 2026 07:59:49 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E12A310E92D
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 07:59:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8BBBF40A47;
 Thu, 17 Dec 2026 07:59:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48DF81F01566;
 Thu, 17 Dec 2026 07:59:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797494375;
 bh=a9ATyxQyi/TbpyJxIhILVVydydt3CU/cV5RncrqQYMY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=WpHeVvByxvLCW/cQWHzNbMubAr033kZ9KWRFHYSY0GGoFcBgEvzMd0oZprYpxVNzu
 ezzeBWBb5OMpb0uIDGhnMVjIhqRZDP6LSEtYnQwzpR8NNoW7d+hunTgFZ8K/esSq2q
 89gZQmVHUV0mq5R/GGhTcWNWU2qRJ3/vpfQP17imKG9PiIN97+MmcuooRTBTfY8AZY
 sT8aDaXkZSMhlJ1TD/SjiZuYtBiSOj8HovUFnYcdCf29lhO16a6JGHC1+g/qr19XC5
 wNQGfomcD/gpOlVrQ9gYZuwRe9iiYIf0lFOckZ/tnFL85zCli8O3SH6TsNuSgBJCL0
 wHwpUCWa7i46g==
Message-ID: <sashiko-outbox-274740@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] rust: scatterlist: add DMA ownership synchronization
To: "Shengqiang Zeng" <poilandgginchi@gmail.com>
Cc: dri-devel@lists.freedesktop.org, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261217-batch4-work-v1-2-03b589fbc5e2@gmail.com>
References: <20261217-batch4-work-v1-0-03b589fbc5e2@gmail.com>
 <20261217-batch4-work-v1-2-03b589fbc5e2@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 07:59:34 +0000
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
- [Low] rust: scatterlist: missing #[inline] on sync_for_cpu() and
  sync_for_device()
--

commit 5cef4ac2a901036adab1f7659a983d3de5f3f30c
Author: Shengqiang Zeng <poilandgginchi@gmail.com>

rust: scatterlist: add DMA ownership synchronization

This commit adds C helpers and unsafe Rust wrappers on SGTable for
dma_sync_sgtable_for_cpu() and dma_sync_sgtable_for_device().

> diff --git a/rust/kernel/scatterlist.rs b/rust/kernel/scatterlist.rs
> index 3a5250f850003..a95ebc75640c9 100644
> --- a/rust/kernel/scatterlist.rs
> +++ b/rust/kernel/scatterlist.rs
> @@ -152,6 +152,39 @@ fn as_raw(&self) -> *mut bindings::sg_table {
>          self.inner.0.get()
>      }
> =20
[ ... ]
> +    pub unsafe fn sync_for_cpu(&self, dev: &Device<Bound>, dir: dma::Dat=
aDirection) {
> +        // SAFETY: The caller guarantees that the mapping, device, direc=
tion and access
> +        // ownership satisfy the requirements of `dma_sync_sgtable_for_c=
pu()`.
> +        unsafe { bindings::dma_sync_sgtable_for_cpu(dev.as_raw(), self.a=
s_raw(), dir.into()) };
> +    }
> +
[ ... ]
> +    pub unsafe fn sync_for_device(&self, dev: &Device<Bound>, dir: dma::=
DataDirection) {
> +        // SAFETY: The caller guarantees that the mapping, device, direc=
tion and access
> +        // ownership satisfy the requirements of `dma_sync_sgtable_for_d=
evice()`.
> +        unsafe { bindings::dma_sync_sgtable_for_device(dev.as_raw(), sel=
f.as_raw(), dir.into()) };
> +    }

[Severity: Low]
Should SGTable::sync_for_cpu() and SGTable::sync_for_device() be marked
#[inline]?

Both are thin C-binding forwarders in the kernel crate, where #[inline] is
the convention (matching SGTable::from_raw() and SGTable::as_raw()).
Without it, non-LTO builds cannot inline these calls across the crate
boundary into driver callers, preventing inlining of the dma_dev_need_sync()
fast-path check in dma_sync_sg_for_cpu() and dma_sync_sg_for_device().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-batch4-wor=
k-v1-0-03b589fbc5e2@gmail.com?part=3D2
