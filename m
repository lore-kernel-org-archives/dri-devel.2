Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21AD1606A33F
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 06:23:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D7P1v0AC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 891E410E6AD;
	Fri, 11 Dec 2026 06:23:26 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B644910E6AD
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 06:23:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 00816614B7;
 Fri, 11 Dec 2026 06:23:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF7611F0093B;
 Fri, 11 Dec 2026 06:23:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796970199;
 bh=8fOLW5YCGWNLz2HQNjLQNkJ4quXf4TK80zoigiXnQU4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=D7P1v0ACfheI+d7biNL+sV9nqGVNrq1BSIMfFXOisfuI3ztTBAPi5eJOhPt52f9Dx
 NSOuvvwYcb8a7y+kFJLOUpj0vXByFlFTzfhir2Q2w/9Oq7Ady2glRU5UPpKMoYnitN
 YWzRkBn/FsBxoH1YU/HrwKLcLMonHzcm8QQZMDcJj6StM8tjO/Pp+fuIaBBXETClY4
 QDbyd4Od21d0nGGIQplAjxAY2NvdEmoAQL1CVe1zfMwfY3wss0CnmuUC/Lz1Z5DmkR
 SmjNfs/LJTsqWYHyOze2pex6fmJ+sRKS391N4UvSCgvIBvMB84F0P9QrsrYK649ld6
 101pQgaPXwURQ==
Message-ID: <sashiko-outbox-262669@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 16/17] gpu: nova-core: gsp: delete the r570 RPC commands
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
In-Reply-To: <20261211-b4-r000-switch-v2-16-0b869dcbefec@nvidia.com>
References: <20261211-b4-r000-switch-v2-0-0b869dcbefec@nvidia.com>
 <20261211-b4-r000-switch-v2-16-0b869dcbefec@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 06:23:18 +0000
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] gpu: nova-core: unclosed impl block in sbuffer.rs breaks
  compilation
--

commit f1b4238d239f387c13b682f1b17e7d105884f0ad
Author: John Hubbard <jhubbard@nvidia.com>

gpu: nova-core: gsp: delete the r570 RPC commands

This commit deletes the unused r570 RPC commands module and its firmware
payload wrappers after the switch to the r000 GSP firmware.

> Delete the unused r570 RPC commands module and its firmware payload
> wrappers.

[Severity: High]
Does nova-core still build at this commit?

In drivers/gpu/nova-core/sbuffer.rs, the closing brace for the
impl<'a, I> SBufferIter<I> block containing SBufferIter::read_exact() is
missing:

drivers/gpu/nova-core/sbuffer.rs:SBufferIter::read_exact():
    ...
        Ok(())
    }

impl<'a, I> SBufferIter<I>
where
    I: Iterator<Item =3D &'a [u8]> + Clone,

This leaves the impl block unclosed and breaks compilation of nova-core.
The brace was removed earlier in this series in commit "gpu: nova-core:
gsp: delete the GSP sequencer" when deleting flush_into_kvec(), and it is
not restored in the rest of the series.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-r000-sw=
itch-v2-0-0b869dcbefec@nvidia.com?part=3D16
