Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DACC606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 00:52:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=soHlMpR2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0AB1210E151;
	Fri, 11 Dec 2026 00:52:45 +0000 (UTC)
Received: from mta0.migadu.com (out-149.mta0.migadu.com [91.218.175.149])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6DF1210E151
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 00:52:39 +0000 (UTC)
X-Envelope-To: dri-devel@lists.freedesktop.org
DKIM-Signature: a=rsa-sha256; bh=PuFGpOrxdl/xKo0BP9Fp2r5Am6T3NMsbycKsv98HOQ4=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796950357; v=1; x=1797555157;
 b=soHlMpR2jPCMdUza1RLbJ2yivwahCH1U3kiQq8LZSRGdumaZVI78Dzg1B+u8ONA48Xz9uWkm
 Jkc7z6X4VDARa2X1J05e432iAv5PH3UHY8HJKCwWly03Op9tS+/0XahzSPQNipC2kiiH2upn+FR
 Yk9Rq3N93vFgattBhtESHk54=
X-Envelope-To: dri-devel@lists.freedesktop.org
Received: by smtp.migadu.com with ESMTPS id 4e0e216b8aa219e4;
 Fri, 11 Dec 2026 00:52:37 +0000
X-Mizu-Trace-ID: 4e0e216b8aa219e4
X-Migadu-Flow: FLOW_OUT
From: Alvin Sun <alvin.sun@linux.dev>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Daniel Almeida <daniel.almeida@collabora.com>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, Björn Roy Baron <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, Onur Özkan <work@onurozkan.dev>, Alvin Sun <alvin.sun@linux.dev>
Cc: nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org
Subject: Re: [PATCH] rust: drm: expose pinned registration data
In-Reply-To: <20261209161032.1613851-1-dakr@kernel.org>
References: <20261209161032.1613851-1-dakr@kernel.org>
Date: Fri, 11 Dec 2026 00:52:37 +0000
Message-ID: <63ead6cf8cf536b2.1796950357@smtp.migadu.com>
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

On Wed,  9 Dec 2026 17:10:17 +0100 Danilo Krummrich <dakr@kernel.org> wrote:
> DriverFile::open() receives an ordinary shared reference to registration
> data, so drivers cannot use pin-init's with_project_ref() to project
> self-referential fields together and preserve their lifetime
> relationships.
>
> Registration structurally pins its data from initialization until the
> data is dropped. Expose this guarantee by passing Pin<&RegistrationData>
> through registration_data_with() and DriverFile::open().
>
> Signed-off-by: Danilo Krummrich <dakr@kernel.org>

I rebased my Tyr VM/BO ioctl series onto the latest drm-rust-next on top
of this patch. Tyr boots and passes the Panthor GEM and VM IGT tests on
my RK3588S board.

Tested-by: Alvin Sun <alvin.sun@linux.dev>

Best regards,
Alvin
