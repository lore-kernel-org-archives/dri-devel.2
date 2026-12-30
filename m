Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E1F5606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 19:06:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=N2Ifs+An
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1E01F10E819;
	Wed, 30 Dec 2026 19:06:35 +0000 (UTC)
Received: from sender6-op-o10.zoho.com (sender6-op-o10.zoho.com
 [165.173.180.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8060910E819
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 19:06:28 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1798657585; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=iMdkIpBF7CjMiDfgtqEf2N9C6bJqBoU3fr1aZcsORvEasnVufnvnK5/yypKcUJbbRTwVDA+pOxKrXmYKt4oVOyBklP3+By56/R6J9seHPtP+EvWayvbYAhX+xTdqPid3Wm3Xws/BQLplI1DIt7KRuVJ+3WdO83d9eo3vr4rO4MY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1798657585;
 h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=P7OIG30wyjekkEUKZAdz4iLfbQjp9rg5e87Cm9fD6WA=; 
 b=GZbmSQ1ti8umx2pGKyKioxv0LKD9qZqsypKjYDloKwgaBpeau7M5s44nNb4AwKcMj+/dZSSRx9AoNTEwQFqhoFe93SUAv4pkCw/S/mwxbBQ49x+l9nevlL94fiH68mz8nn6qWlF6dxz6nfTgAoQtdDQv9n5jhtb2TflOkWzZERw=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=collabora.com;
 spf=pass  smtp.mailfrom=deborah.brouwer@collabora.com;
 dmarc=pass header.from=<deborah.brouwer@collabora.com>
DKIM-Signature: a=rsa-sha256;
 b=N2Ifs+AnXgxpnpizlv65xXDogsh0zI1mHV5epBpgAAQXASFDpsRUuzBACbXBCJ361wMLGLE+nDeEqIGQYSpKojqb5JaTvZ6hvvA2rtk5a0J1r/hp5neBiCSumSKyZx2hCZQiu2G2R6GvFT54jlbp4aD7f/uzch2Xm8rUCl8Anbg=;
 c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1;
 bh=P7OIG30wyjekkEUKZAdz4iLfbQjp9rg5e87Cm9fD6WA=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798657582484256.46147568653726; 
 Wed, 30 Dec 2026 11:06:22 -0800 (PST)
Date: Wed, 30 Dec 2026 12:06:11 -0700
From: Deborah Brouwer <deborah.brouwer@collabora.com>
To: FUJITA Tomonori <tomo@flapping.org>
Cc: airlied@gmail.com, aliceryhl@google.com, dakr@kernel.org,
 ojeda@kernel.org, simona@ffwll.ch, a.hindborg@kernel.org,
 acourbot@nvidia.com, bjorn3_gh@protonmail.com, boqun@kernel.org,
 daniel.almeida@collabora.com, dri-devel@lists.freedesktop.org,
 gary@garyguo.net, lossin@kernel.org, lyude.paul@maintainer.cc,
 tamird@kernel.org, tmgross@umich.edu, work@onurozkan.dev,
 rust-for-linux@vger.kernel.org, FUJITA Tomonori <fujita.tomonori@gmail.com>
Subject: Re: [PATCH] rust: drm: gem: shmem: fix function name in vmap SAFETY
 comment
Message-ID: <azVWI3ayhO1I7l3J@um790>
References: <20261230071646.460677-1-tomo@flapping.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261230071646.460677-1-tomo@flapping.org>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/298.631.81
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
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026 at 04:16:46PM +0900, FUJITA Tomonori wrote:
> From: FUJITA Tomonori <fujita.tomonori@gmail.com>
> 
> make_vmap() calls drm_gem_shmem_vmap_locked() with the DMA reservation
> lock held, but the SAFETY comment says drm_gem_shmem_vmap(). That is a
> different function, which takes the lock itself and must not be called
> with the lock held.
> 
> Use the correct function name in the comment.
> 
> Fixes: d055768429b3 ("rust: drm: gem: shmem: Add vmap functions")
> Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
> ---
>  rust/kernel/drm/gem/shmem.rs | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/rust/kernel/drm/gem/shmem.rs b/rust/kernel/drm/gem/shmem.rs
> index 2a07990ef366..2524554107aa 100644
> --- a/rust/kernel/drm/gem/shmem.rs
> +++ b/rust/kernel/drm/gem/shmem.rs
> @@ -196,7 +196,7 @@ fn make_vmap<'a, R, const SIZE: usize>(&'a self) -> Result<VMap<T, R, SIZE>>
>          let mut map: MaybeUninit<bindings::iosys_map> = MaybeUninit::uninit();
>          let guard = DmaResvGuard::new(self);
>  
> -        // SAFETY: `drm_gem_shmem_vmap()` can be called with the DMA reservation lock held.
> +        // SAFETY: `drm_gem_shmem_vmap_locked()` can be called with the DMA reservation lock held.
>          to_result(unsafe {
>              bindings::drm_gem_shmem_vmap_locked(self.as_raw_shmem(), map.as_mut_ptr())
>          })?;
> 
> base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
> -- 
> 2.53.0
> 

Reviewed-by: Deborah Brouwer <deborah.brouwer@collabora.com>

