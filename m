Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E55A0606A68A
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 12:47:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nV8hIu4q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 485FC10E564;
	Fri, 18 Dec 2026 12:47:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C695E10E5EB
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:47:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 99A5D40C07;
 Fri, 18 Dec 2026 12:47:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8D0B1F000D9;
 Fri, 18 Dec 2026 12:47:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797598052;
 bh=njj7PifwEkPJ3wX531pqMX4L/0jHEaAl9HBowVv85cM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=nV8hIu4qUXSseCEkhMdLrZLqwRiZGSrPMyoUgFVVya5abK0v7Irg6j9B1hCXdysUC
 YcN78u0jUyMRg9q9i0g7pH+72jf0BHZqtIBmcpaTfMaSmHDUYB5d89whydA8mownZD
 8mBF4dtcZH0UjOl6stozBlHE0wEwVsUoo45ea7Yjg89+EHeFl7jvRL8IWojmTOUQjz
 VVnVIsMYK1beHWE0cAmB4QzsT6S21T02GVYQtWJiml5Jzz2uthSqoFImd8cZyGN4dN
 fcxEMzUjsOlbvkLB3DeBJdTQ+syPfsHBREcHI5y0cP6nLS/f1IA2mVD02AB01NtTPu
 j2r2LE0Kx2mcA==
Message-ID: <sashiko-outbox-277660@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/8] gpu: nova-core: gsp: match GSP RPC replies by
 sequence, not just function
To: "Alexandre Courbot" <acourbot@nvidia.com>,
 "Danilo Krummrich" <dakr@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>, "Benno Lossin" <lossin@kernel.org>,
 "Gary Guo" <gary@garyguo.net>
Cc: "John Hubbard" <jhubbard@nvidia.com>,
 "Alistair Popple" <apopple@nvidia.com>, "Timur
 Tabi" <ttabi@nvidia.com>, "Eliot Courtney" <ecourtney@nvidia.com>, "Zhi
 Wang" <zhiw@nvidia.com>, nova-gpu@lists.linux.dev,
 dri-devel@lists.freedesktop.org, ojeda@kernel.org
In-Reply-To: <20261218-r000-followups-v2-4-208594460e07@nvidia.com>
References: <20261218-r000-followups-v2-0-208594460e07@nvidia.com>
 <20261218-r000-followups-v2-4-208594460e07@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 12:47:31 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] gpu: nova-core: stale function-only RPC match description in
  interrupts.rst
--

commit dddc725b0ed1b36f4b0d072e9a2ff76cbcbfe803
Author: John Hubbard <jhubbard@nvidia.com>

gpu: nova-core: gsp: match GSP RPC replies by sequence, not just function

This commit writes the sequence number into RPC command headers and
updates CmdqInner::await_rpc_msg() to match RPC replies on both function
code and sequence number, logging and dropping stale replies.

> diff --git a/Documentation/gpu/nova/core/interrupts.rst b/Documentation/g=
pu/nova/core/interrupts.rst
> index 27fa21f4b10fc..505a51cdf6a1a 100644
> --- a/Documentation/gpu/nova/core/interrupts.rst
> +++ b/Documentation/gpu/nova/core/interrupts.rst
> @@ -583,7 +583,8 @@ GMC replies match on command ID and sequence number, =
and GMC events arriving
>  during a wait go to the caller's handler; unclaimed replies and unknown =
command
>  IDs are logged at warning level, and other GMC events are dropped.
> =20
> -The RPC sequence number takes no part in the match.
> +RPC replies match on function code and sequence number, whereas unsolici=
ted
> +events match on function code alone.
> =20
>  The read pointer advances past every valid element, whether it matched o=
r was
>  an event. An element that fails framing or message-header validation, or

[Severity: Low]
Should the bullet list earlier in the "Draining the GSP-to-CPU queue"
section be updated to match?

Documentation/gpu/nova/core/interrupts.rst:
  * A function code that matches the awaited reply: the message is decoded =
and
    returned to the caller that sent the command.
  * Anything else is an event.

This contradicts the updated paragraph below it and omits that
CmdqInner::await_rpc_msg() logs a matching function code with a stale
sequence number at warning level and drops it rather than treating it as
an event.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-r000-follo=
wups-v2-0-208594460e07@nvidia.com?part=3D4
