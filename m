Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96299606A330
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 19:57:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qo4XeNiE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 04D4B10E624;
	Fri, 11 Dec 2026 19:57:34 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4705510FB17
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 19:57:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2294C600C0;
 Fri, 11 Dec 2026 19:57:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEC131F01563;
 Fri, 11 Dec 2026 19:57:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797019045;
 bh=L4TEb82OuCfAneeJ+ymD1OJD8gydx3wSD7Gb/+eVIGU=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=Qo4XeNiEkNFGO58BwhHYH3k+9kz8+RsPcuZCvs4w6Er9eNVjCcP4btxzaePwa2n0M
 MbZwDHuVGYdmOG9XRFa3IxCgDb9ATzIyP3Q23DjuK/a9Eea8kTBvLxUFjs8ukQA2jY
 am6sNXNEbH2nH8mM4YiT6/HeSxMLC8Cl4N7wn4DZw0UteshfSvJa9eKqSla7GdEnUO
 OJDuM9JqYTXIsS56pn60DsOBJWogRiztEeFB4XB0bUehG1p+yy5wc8J8upfnAgrhAS
 mm5x+iRhfo95Z9MfU6jPGtiuuAo0tmmm48xuIwC+om4qyWTBMs7wZGVjdXmSx21ikW
 EUO0u5PYGzmVA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 0/2] rust: impl_flags: add convenience functions
From: Daniel Almeida <daniel.almeida@kernel.org>
To: Andreas Hindborg <a.hindborg@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261211-impl-flags-additions-v5-0-a03683a98cd1@kernel.org>
References: <20261211-impl-flags-additions-v5-0-a03683a98cd1@kernel.org>
Date: Fri, 11 Dec 2026 16:57:03 -0300
Message-Id: <179701902339.637975.14248796053452664942.b4-review@b4>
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 13:09:09 +0100, Andreas Hindborg <a.hindborg@kernel.org> wrote:
> rust: impl_flags: add convenience functions
> 
> Add a few convenience functions that make it easier to work with the
> `impl_flags` module and C APIs.
> 
> These conversion functions are useful when assigning flags to C structs in
> Rust abstractions:
> 
> [...]

Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>

-- 
Best,
Daniel

