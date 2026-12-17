Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A48B606A680
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:49:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DNI3sxZx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9E20610EA6C;
	Thu, 17 Dec 2026 08:49:45 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6433510EA6C
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 08:49:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id DABAF61F5B;
 Thu, 17 Dec 2026 08:49:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2582A1F01564;
 Thu, 17 Dec 2026 08:49:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797497378;
 bh=ocYxO4vRZi4s3rb+BRR+q+FCII6sgdSjr5upxeoK4cs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=DNI3sxZxkMCT9/JZa2inayXznUEwo1qbM3RNZHTY5tu7xf+rr4KNDJbrC9ecGxmso
 rDkfBa4vT4NlgMgI6Fdfj49CdqVa/LR/uQNhWZK74zjQRfl55AlIUAZpWQi6P0OS2V
 Wpwzda6YD5czK0WfqcGKXwSZ4i21fCQ66P3ovfXqHy6OJr3czaOMFpbFGMPKdvrhqM
 D0ZFThDwDLq+k7106tYqHselfe4ABOMV9+zFjiaLQIU4NlYZXuTEDFimUjrib+Onnv
 3mKPncCkmZxLNuSEBh0ibqiVyqDe89MLBs1DrUDRD2+9bjGIJ48gy5kwRSOIQJr2qX
 dxpVhWm+H42sw==
Message-ID: <sashiko-outbox-274821@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 12/18] gpu: nova-core: gsp: drain the message queue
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
In-Reply-To: <20261217-b4-r000-switch-v4-12-5bdb5cfe3d4a@nvidia.com>
References: <20261217-b4-r000-switch-v4-0-5bdb5cfe3d4a@nvidia.com>
 <20261217-b4-r000-switch-v4-12-5bdb5cfe3d4a@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 08:49:36 +0000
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
- [Medium] gpu: nova-core: unbounded cmdq.drain() bypasses
  shutdown_gsp() timeout
--

commit 59dcdbb994c80ae0e5b24df6e9f217ab732efd3f
Author: John Hubbard <jhubbard@nvidia.com>

gpu: nova-core: gsp: drain the message queue while waiting for GSP suspend

This commit replaces the falcon suspend wait in Gsp::shutdown_gsp() with
a poll loop that drains the GSP message queue on each iteration until the
RISC-V processor reports suspended.

> diff --git a/drivers/gpu/nova-core/gsp/boot.rs b/drivers/gpu/nova-core/gs=
p/boot.rs
> index 2904f1ac74593..910a653b581d5 100644
> --- a/drivers/gpu/nova-core/gsp/boot.rs
> +++ b/drivers/gpu/nova-core/gsp/boot.rs
> @@ -106,8 +106,29 @@ fn shutdown_gsp(
>          // Command to shut the GSP down.
>          cmdq.send_rpc_command(commands::rpc::UnloadingGuestDriver::new(m=
ode))?;
> =20
> -        // Wait until GSP signals it is suspended.
> -        gsp_falcon.wait_for_processor_suspend()
> +        let mut drain_result =3D Ok(());
> +
> +        // Wait until GSP signals it is suspended. GSP-RM posts messages=
 while it suspends, and the
> +        // GSP event interrupt is already freed, so this poll drains the=
m.
> +        let res =3D read_poll_timeout(
> +            || {
> +                // Check `is_processor_suspended()` before draining to k=
eep waiting for suspend even
> +                // if draining fails on a malformed message.
> +                let suspended =3D gsp_falcon.is_processor_suspended();
> +                // Only drain if it didn't fail before.
> +                if drain_result.is_ok() {
> +                    drain_result =3D cmdq.drain();
> +                }
> +                Ok(suspended)
> +            },
> +            |suspended| *suspended,
> +            Delta::from_millis(10),
> +            Delta::from_secs(5),
> +        )
> +        .map(|_| ());

[Severity: Medium]
As reported by Eliot Courtney on v1 [1], can cmdq.drain() bypass the
5-second timeout in shutdown_gsp()?

read_poll_timeout() only checks the timeout and sleeps after the poll
closure returns.  CmdqInner::drain() loops without a deadline or message
limit using Delta::ZERO, which polls the ring directly without sleeping
and advances the CPU read pointer as each message is consumed.

If wedged GSP firmware keeps posting valid messages without suspending,
drain() spins indefinitely holding Cmdq::inner.  Gsp::unload() then
never runs unload_bundle to reset the GSP, hanging device unbind and
risking soft lockups on non-preemptible kernels.

Bounding drain() with a monotonic deadline, similar to
CmdqInner::await_msg_with(), or a per-call message cap would keep the
suspend timeout effective.

[1] https://lore.kernel.org/r/DNBO1S1E1492.31ZNAOWG9Q72U@nvidia.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-b4-r000-sw=
itch-v4-0-5bdb5cfe3d4a@nvidia.com?part=3D12
