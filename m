Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D06C606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 23:58:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=Y+1VabfY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 687A010E186;
	Tue, 29 Dec 2026 23:58:33 +0000 (UTC)
Received: from sender5-op-o14.zoho.com (sender5-op-o14.zoho.com
 [165.173.182.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 607CB10E186
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 23:58:27 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1798588705; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=Yt09HZj/McCgsc4irL/aHOGBtO4tCSFmYz6/jYyWKCkQMT4Zaj/VTxULm/OpcwgQFf4bMk4Cd6k6NMt1vWPFKFrO2YsReSWyW/cUyPjf1zA16EGhsiLe/aZmp7CzE0/9WMwgwnum1KY+OLuQT3gW2MotzXeu2GPg3fkJIZWph3s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1798588705;
 h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=n3DuWFBT/b09Z2R2ExKpF4LF+lH3668zQRzt1wG9DtA=; 
 b=fYoBOr0XGnDGylSe63AhKsPhEgDOHQ6PYwpaxIXyToCNACehPKAx4Q4Cr2zBWxH8MF5qQRagqODJxIkhSxVuXNiTkaInZegRoHSO9I89PJhl+aiNxG7auk7WsR88CdzlQ24e91shR3QFpHfQUkzMIPKutDd+ymMGfel2RIqTNT4=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=collabora.com;
 spf=pass  smtp.mailfrom=deborah.brouwer@collabora.com;
 dmarc=pass header.from=<deborah.brouwer@collabora.com>
DKIM-Signature: a=rsa-sha256;
 b=Y+1VabfYPA/+tMgc/eywpGHpIyWer5rz7LLU0BkhjjRr36682019LzcV2Z3oWtAPDGeUpYNfGVQYXCiAft6/VvGtxq8oRKpkMVY5ThvUrCw6wtKf1TmY5qlXD7hgFVv+RvR2cCrp3CRGM4MW0fgxxQq6eR7MU2855fVkDj4N1Kk=;
 c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1;
 bh=n3DuWFBT/b09Z2R2ExKpF4LF+lH3668zQRzt1wG9DtA=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798588703342182.3978803125999;
 Tue, 29 Dec 2026 15:58:23 -0800 (PST)
Date: Tue, 29 Dec 2026 16:58:22 -0700
From: Deborah Brouwer <deborah.brouwer@collabora.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
 Gary Guo <gary@garyguo.net>,
 =?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Trevor Gross <tmgross@umich.edu>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>,
 Alexandre Courbot <acourbot@nvidia.com>,
 Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>
Cc: dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org, Ke Sun <sunke@kylinos.cn>,
 Alvin Sun <alvin.sun@linux.dev>, Sami Tolvanen <samitolvanen@google.com>,
 Daniel Almeida <daniel.almeida@kernel.org>
Subject: Re: [PATCH v2 1/3] rust: drm: gem: add mmap() to DriverObject
Message-ID: <azRJHo9dTfQKCBdb@um790>
References: <20261229-b4-mmap_callback-v2-0-cd95df2112e7@collabora.com>
 <20261229-b4-mmap_callback-v2-1-cd95df2112e7@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261229-b4-mmap_callback-v2-1-cd95df2112e7@collabora.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/298.585.1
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 02:39:27PM -0700, Deborah Brouwer wrote:
> Currently Rust DRM drivers have no GEM object mmap() hook.
> 
> Provide an associated function mmap() with a default implementation in the
> DriverObject trait to allow drivers to create an mmap() hook.
> 
> Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>
> Signed-off-by: Deborah Brouwer <deborah.brouwer@collabora.com>
> ---
>  rust/kernel/drm/gem/mod.rs | 7 +++++++
>  1 file changed, 7 insertions(+)
> 
> diff --git a/rust/kernel/drm/gem/mod.rs b/rust/kernel/drm/gem/mod.rs
> index 00e38e10e58d..9c799482c4bf 100644
> --- a/rust/kernel/drm/gem/mod.rs
> +++ b/rust/kernel/drm/gem/mod.rs
> @@ -114,6 +114,13 @@ fn open(_obj: &DriverAllocImpl<Self>, _file: &DriverFile<Self>) -> Result {
>  
>      /// Close a handle to an existing object, associated with a File.
>      fn close(_obj: &DriverAllocImpl<Self>, _file: &DriverFile<Self>) {}
> +
> +    /// Called before a GEM object is mapped into userspace.
> +    ///
> +    /// If this returns an error, the `mmap` system call fails with that error.

By the way, I don’t think sashiko is correct that we should add the inline attribute here. 
Since the default implementation is generic over the Self that implements DriverObject,
there is already an opportunity to optimize the code without the #[inline] hint.
I checked the assembly for KunitObject’s mmap_callback and the default mmap() was totally
optimized away. I also checked the assembly to see how Tyr’s mmap_callback would look if
Tyr didn’t implement its own mmap() and I found the same result even though Tyr is not
inside the kernel crate. The compiler is already optimizing this default mmap() even across
crate boundaries, so the inline attribute would be redundant.

> +    fn mmap(_obj: &DriverAllocImpl<Self>) -> Result {
> +        Ok(())
> +    }
>  }
>  
>  /// Trait that represents a GEM object subtype
> 
> -- 
> 2.98.0
> 
