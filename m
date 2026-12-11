Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DA38606A680
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 06:26:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gsy6ktGT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3B7C010E7B0;
	Fri, 11 Dec 2026 06:26:07 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C97F010E7B0
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 06:26:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 40D9142B13;
 Fri, 11 Dec 2026 06:26:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 215171F00A06;
 Fri, 11 Dec 2026 06:25:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796970360;
 bh=EJuCF4R19APBLA8/UiuL8WMCZl6CgYI+huiixXxt3ro=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Gsy6ktGT2ZQ2H4flztIEzsgIoFvyom3P9JQP3VSygpQAPrzbXuCTMAUsp+HWUOM9J
 ox9yyT2GkHwboJ3b+NrwUYx5+R9Zz3vspLx86ivVxtvOPdDt19ibOhsMw73CLRZ5Cf
 Bk3G0ip4+dyn1ho4aaFyYW83VEtoQIxpkvOJWVmqrsaJJaxtI6C+eKmBiLnxXlF8OX
 nn3TH1bDoHrpE/HChipeQUyKYkGMijwMRM8tc70DzwUH1mt7wCZiqkx0fK+i6nsfM7
 qJ5kQ2x6cJW6cRRbmcydRvuw3h9wsR3c35Z9akK+71F3BypBnRBHkzbtbDVOTUD2pe
 5tnmja37Oa1fg==
Message-ID: <sashiko-outbox-262675@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 11/17] gpu: nova-core: gsp: drain the message queue
 while waiting for GSP suspend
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
In-Reply-To: <20261211-b4-r000-switch-v2-11-0b869dcbefec@nvidia.com>
References: <20261211-b4-r000-switch-v2-0-0b869dcbefec@nvidia.com>
 <20261211-b4-r000-switch-v2-11-0b869dcbefec@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 06:25:58 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] gpu: nova-core: unbounded cmdq.drain() bypasses
  shutdown_gsp() timeout
--

commit e017144d5c90f31255547186b22d0976ee75df31
Author: John Hubbard <jhubbard@nvidia.com>

gpu: nova-core: gsp: drain the message queue while waiting for GSP suspend

This commit replaces the gsp_falcon.wait_for_processor_suspend() call in
Gsp::shutdown_gsp() with an inline read_poll_timeout() loop that drains the
GSP message queue on each poll iteration while waiting for the RISC-V core =
to
suspend.

> diff --git a/drivers/gpu/nova-core/gsp/boot.rs b/drivers/gpu/nova-core/gs=
p/boot.rs
> index 2904f1ac74593..e19733e49049b 100644
> --- a/drivers/gpu/nova-core/gsp/boot.rs
> +++ b/drivers/gpu/nova-core/gsp/boot.rs
> @@ -106,8 +106,27 @@ fn shutdown_gsp(
>          // Command to shut the GSP down.
>          cmdq.send_rpc_command(commands::rpc::UnloadingGuestDriver::new(m=
ode))?;
> =20
> -        // Wait until GSP signals it is suspended.
> -        gsp_falcon.wait_for_processor_suspend()
> +        // Remains `true` as long as `cmdq.drain()` succeeds.
> +        let mut drain_ok =3D true;
> +
> +        // Wait until GSP signals it is suspended. GSP-RM posts messages=
 while it suspends, and the
> +        // GSP event interrupt is already freed, so this poll drains the=
m.
> +        read_poll_timeout(
> +            || {
> +                // Check `is_processor_suspended()` before draining to k=
eep waiting for suspend even
> +                // if draining fails on a malformed message.
> +                let suspended =3D gsp_falcon.is_processor_suspended();
> +                if drain_ok && cmdq.drain().is_err() {
> +                    drain_ok =3D false;
> +                }
> +
> +                Ok(suspended)
> +            },
> +            |suspended| *suspended,
> +            Delta::from_millis(10),
> +            Delta::from_secs(5),
> +        )
> +        .map(|_| ())

[Severity: Medium]
As reported by Eliot Courtney on v1 [1], can the unbounded cmdq.drain() call
bypass the 5-second suspend timeout here?

CmdqInner::drain() loops calling consume_element() with Delta::ZERO until t=
he
queue is empty or a framing error occurs, without a deadline, message cap, =
or
reschedule point.  read_poll_timeout() only checks the 5-second timeout and
sleeps after the closure returns.

If faulting GSP firmware fails to suspend and keeps posting valid messages
during teardown, shutdown_gsp() hangs indefinitely while holding the Cmdq
inner mutex.  That prevents Gsp::unload() from running unload_bundle to res=
et
the GSP and risks a CPU soft lockup on non-preemptible kernels.

Bounding drain() with a deadline or message cap would preserve the timeout.

[1] https://lore.kernel.org/r/DNBO1S1E1492.31ZNAOWG9Q72U@nvidia.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-r000-sw=
itch-v2-0-0b869dcbefec@nvidia.com?part=3D11
