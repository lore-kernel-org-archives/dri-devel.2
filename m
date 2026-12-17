Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0095606A680
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:49:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HIyWikL6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 62B3010EA80;
	Thu, 17 Dec 2026 08:49:17 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D9EB410EA6C
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 08:49:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C811260E7D;
 Thu, 17 Dec 2026 08:49:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91F8B1F01564;
 Thu, 17 Dec 2026 08:49:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797497349;
 bh=hKFSpycZ+ojd96NaISfIzj20BudYzQVa1MLMFZe8lh8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=HIyWikL6Xapkp1+q/9K2bkoa2eMDPhPGxM+CgU5AHTf4efF+SvIKzbQ8C+tsxNHvp
 pzA729i9clatwY1k7oEfkrO8WW32L81e1XyTz3Kjjd5MOKUcp2yOGGgmuY85PuI/8X
 BONIX7RACa99Dzshk1vk2nQcvMbdBpMLcnTKv3UkziKSyCqRv/FDYvjkWcHbKG/njl
 eapGziCcK0rewKTjePdfyQzYjd/XhaLA4GDwgtmQfBC32BYaTWkIwXwxbGulITV5t+
 GZygZZXFKCA1Q+H12ve6DDqRiU5XQusE1OkohrZb+91QHKJ203hS0nxHsXveWfRR1j
 Mzzb0nbcP16eQ==
Message-ID: <sashiko-outbox-274817@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 04/18] gpu: nova-core: gsp: add the GSP_INIT command
 and its reply
To: "Alexandre Courbot" <acourbot@nvidia.com>,
 "Danilo Krummrich" <dakr@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>, "Miguel Ojeda" <ojeda@kernel.org>,
 "Boqun Feng" <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 =?utf-8?b?QmrDtnJuIFJveSBCYXJvbg==?= <bjorn3_gh@protonmail.com>, "Benno
 Lossin" <lossin@kernel.org>, "Andreas Hindborg" <a.hindborg@kernel.org>,
 "Trevor
 Gross" <tmgross@umich.edu>, "Daniel Almeida" <daniel.almeida@collabora.com>,
 "Tamir Duberstein" <tamird@kernel.org>,
 =?utf-8?b?T251ciDDlnprYW4=?= <work@onurozkan.dev>
Cc: "John Hubbard" <jhubbard@nvidia.com>,
 "Alistair Popple" <apopple@nvidia.com>, "Timur
 Tabi" <ttabi@nvidia.com>, "Eliot Courtney" <ecourtney@nvidia.com>, "Zhi
 Wang" <zhiw@nvidia.com>, "Alok Kumar" <alkumar@nvidia.com>,
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org
In-Reply-To: <20261217-b4-r000-switch-v4-4-5bdb5cfe3d4a@nvidia.com>
References: <20261217-b4-r000-switch-v4-0-5bdb5cfe3d4a@nvidia.com>
 <20261217-b4-r000-switch-v4-4-5bdb5cfe3d4a@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 08:49:08 +0000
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
- [Medium] gpu: nova-core: non-yielding 15s udelay busy-wait polling
  GspInit completion
--

commit 42e8b674ec81383d1606c15841edfae01b32d4d0
Author: John Hubbard <jhubbard@nvidia.com>

gpu: nova-core: gsp: add the GSP_INIT command and its reply

This commit implements the GMC GSP_INIT command and its reply decoder,
encoding system information and registry keys into an NVKV request and
decoding the GSP-RM response into GspStaticInfo.

> diff --git a/drivers/gpu/nova-core/gsp/commands/gmc.rs b/drivers/gpu/nova=
-core/gsp/commands/gmc.rs
> new file mode 100644
> index 0000000000000..9e8f40911472a
> --- /dev/null
> +++ b/drivers/gpu/nova-core/gsp/commands/gmc.rs
> @@ -0,0 +1,134 @@

[ ... ]

> +impl CommandToGsp for GspInit {
> +    const COMMAND: GmcCommandId =3D GmcCommandId::GspInit;
> +    /// Largest reply that the driver accepts, in bytes.
> +    const MAX_REPLY_SIZE: u32 =3D cv!(GMC_MAX_PAYLOAD_SIZE);
> +    /// `GspInit` can take longer than 5 seconds to complete on some SKU=
s.
> +    const COMPLETION_TIMEOUT: Delta =3D Delta::from_secs(15);

[Severity: Medium]
As reported by Eliot Courtney on v2 [1], does waiting up to 15 seconds for
GspInit completion busy-wait in a non-yielding loop?

CmdqInner::await_gmc_reply() passes COMPLETION_TIMEOUT down to
CmdqInner::wait_for_msg(), which calls read_poll_timeout() with a 1 us
sleep delta.  For durations of 10 us or less, fsleep() uses udelay(), and
read_poll_timeout() only calls cpu_relax() without cond_resched().

On CONFIG_PREEMPT_NONE and CONFIG_PREEMPT_VOLUNTARY kernels, this spins on
a CPU for over 5 seconds during normal boot on slower SKUs and up to 15
seconds on timeout while holding the Cmdq mutex, starving runnable tasks
and risking RCU CPU stall or soft-lockup warnings.

Could CommandToGsp specify a polling interval (or derive one from the
timeout) above 10 us so fsleep() sleeps instead of busy-waiting?

[1] https://lore.kernel.org/r/DNKF2NMMQN5G.Y8YU6TIZ6R4F@nvidia.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-b4-r000-sw=
itch-v4-0-5bdb5cfe3d4a@nvidia.com?part=3D4
