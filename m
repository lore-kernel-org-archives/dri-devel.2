Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A44C606A335
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 14:22:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f6AggXUp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B1A4D10E4BF;
	Tue, 29 Dec 2026 14:22:37 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 028AB10E4BF
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 14:22:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7903E60F31;
 Tue, 29 Dec 2026 14:22:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAEA41F000DA;
 Tue, 29 Dec 2026 14:22:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798554146;
 bh=aWEysYIz1aPiLcfnSsw8m/K9loKGPOcToHvh9RMT9OU=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=f6AggXUpOFyERhkTPdztipWUq1RutKvPwcyGsr1bpjhYR3FiVtCW7v62fT44rxU55
 94NsC3ghbpTTIxQsDga0ifICo8WKkxEMAIjU2mOzHaLE0/mNlcJkEb74PuwzaI3DcK
 QpQvIYqYGHLpZzlJzEPXBKLAKhwSyuICWnLgbwdXzJ/lhwj/LW2gDVnGMds7WLA73z
 dlTsiWi02UmTwD1yT725d+zi0xJdmVaX3RhqfTAhfkwsAvfBHTA8j4KeZ0elkpgqek
 AaAyEebd+aH3HwCpsFUqsvQuGJGKDGJYnhulJSG0xYK0pbzxT0N+RrfBzxvPFm5EoW
 6DJzE/ev6IywA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/3] rust: drm: gem: add mmap() to DriverObject
From: Daniel Almeida <daniel.almeida@kernel.org>
To: Deborah Brouwer <deborah.brouwer@collabora.com>
Cc: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Ke Sun <sunke@kylinos.cn>, 
 Alvin Sun <alvin.sun@linux.dev>, Sami Tolvanen <samitolvanen@google.com>
In-Reply-To: <20261223-b4-mmap_callback-v1-1-b20e6c9e5943@collabora.com>
References: <20261223-b4-mmap_callback-v1-0-b20e6c9e5943@collabora.com>
 <20261223-b4-mmap_callback-v1-1-b20e6c9e5943@collabora.com>
Date: Tue, 29 Dec 2026 11:21:55 -0300
Message-Id: <179855411591.399687.3202809901021684809.b4-review@b4>
X-Mailer: b4 0.15.2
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 23 Dec 2026 17:28:48 -0700, Deborah Brouwer <deborah.brouwer@collabora.com> wrote:
> diff --git a/rust/kernel/drm/gem/mod.rs b/rust/kernel/drm/gem/mod.rs
> index 00e38e10e58d..fc28b7de73ae 100644
> --- a/rust/kernel/drm/gem/mod.rs
> +++ b/rust/kernel/drm/gem/mod.rs
> @@ -114,6 +114,11 @@ fn open(_obj: &DriverAllocImpl<Self>, _file: &DriverFile<Self>) -> Result {
>  
>      /// Close a handle to an existing object, associated with a File.
>      fn close(_obj: &DriverAllocImpl<Self>, _file: &DriverFile<Self>) {}
> +
> +    /// Called before a GEM object is mapped into userspace.

Can you add this? 

-> If this returns an error, the `mmap` system call fails with that error.

Or something along these lines.

-- 
Best,
Daniel

