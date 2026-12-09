Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9A03606A32D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 08:27:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jY9qf3xr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 06D7310E1F0;
	Wed,  9 Dec 2026 08:26:58 +0000 (UTC)
X-Greylist: delayed 302 seconds by postgrey-1.36 at gabe;
 Wed, 09 Dec 2026 08:26:51 UTC
Received: from mta1.migadu.com (out-164.mta1.migadu.com [95.215.58.164])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 82ED110E1F0
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 08:26:51 +0000 (UTC)
X-Envelope-To: dri-devel@lists.freedesktop.org
DKIM-Signature: a=rsa-sha256; bh=IZCKp/rrTmakbgpQZTG77dbanryDis80G2Qp0ysukNc=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796804809; v=1; x=1797409609;
 b=jY9qf3xrr1FDy/CJqZkMkup/zTk9+G6fj9ghZp7UFsdAHzaBfVXCy907O2mn961RMbGOPCCw
 61h8T/esR3+Y9KfIJrCTRYqpztZLlTjVnHWw+0CtnijpzV3JjdIhR+lWNURYgDEcu1NaaEN4ME6
 eDgchrfK1ixpUN3D3jQ8/S3w=
X-Envelope-To: dri-devel@lists.freedesktop.org
Received: by smtp.migadu.com with ESMTPS id c09baa6f60403140;
 Wed, 09 Dec 2026 08:20:38 +0000
X-Mizu-Trace-ID: c09baa6f60403140
X-Migadu-Flow: FLOW_OUT
From: Alvin Sun <alvin.sun@linux.dev>
To: Daniel Almeida <daniel.almeida@collabora.com>,
 Danilo Krummrich <dakr@kernel.org>
Cc: Deborah Brouwer <deborah.brouwer@collabora.com>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, Björn Roy Baron <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, Onur Özkan <work@onurozkan.dev>, Lyude Paul <lyude@redhat.com>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Rafael J. Wysocki <rafael@kernel.org>, Johan Hovold <johan@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, Ke Sun <sunke@kylinos.cn>, rust-for-linux@vger.kernel.org, dri-devel@lists.freedesktop.org, driver-core@lists.linux.dev
Subject: Re: [PATCH v7 00/10] drm/tyr: add VM and BO ioctl support
In-Reply-To: <1103933C-C9A7-48C8-8890-449313716EB5@collabora.com>
References: <20261122-tyr-ioctls-v7-0-3a2af624b992@linux.dev>
 <1103933C-C9A7-48C8-8890-449313716EB5@collabora.com>
Date: Wed, 09 Dec 2026 08:20:38 +0000
Message-ID: <bdcd1d986e007a67.1796804438@smtp.migadu.com>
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
X-Spam-Status: No, score=-3.5 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	PP_MIME_FAKE_ASCII_TEXT,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

On Mon, 2026-11-23 at 19:25 -0300, Daniel Almeida wrote:
> Alvin, can we have your thoughts on this [0]?
>
> See my reply, which is directly applicable to your patchset [1].
>
> — Daniel
>
> [0] https://lore.kernel.org/rust-for-linux/084F476A-BD3F-4FAA-B47C-E875B542AA1B@collabora.com/T/#m14abaa8f4cffe0475a8ee9c1387d61c077ff7533
> [1] https://lore.kernel.org/rust-for-linux/084F476A-BD3F-4FAA-B47C-E875B542AA1B@collabora.com/
>

Hi Daniel,

I rebased the series onto drm-rust-next and it no longer builds. The DRM file
private data can't store a Vm anymore: Vm now has a second lifetime, the
MMU's resource lifetime ('iomem). It is an existential lifetime only
reachable through with_mmu(), so it can't be named in the pool's element
type.

Danilo, you said the pool "can (and should) stay in the drm::File private
data". What did you have in mind?

Best regards,
Alvin
