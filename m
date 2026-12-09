Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6827606A33E
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 19:04:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lYZusARu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0D23410E228;
	Wed,  9 Dec 2026 19:04:04 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A1D5C10E228
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 19:03:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 022CD60E28;
 Wed,  9 Dec 2026 19:03:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 751481F0092B;
 Wed,  9 Dec 2026 19:03:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796843036;
 bh=hzRm1hMVV8wJLdk69zMB+DbrVRPhxwyO3faTtIpMrLU=;
 h=Subject:From:In-Reply-To:Date:Cc:References:To;
 b=lYZusARuUguLNkZSyBaZ0PvHRHXBkzG/OdtJsa78tESNBC/iR9oPtGgEWpW+vd76a
 Y7gcsfcyr+NoIDWeaE3R9ip0WMNLgBJ0K31r+tcaqbvkLTKkpiEMEbGBuHCiT9976D
 erbK3v5PMZCPO+Sm/uKmJ1Y2KssDTuLYRTGHbd5fmRhub6I9DMA7B+sYADeptKhufv
 tHDIxspWo3cZsnK4yuah/xdw9Bu8Ng5gCWFdsHjxrySSfRzp+AJlq4BboZeY/fsW/A
 ZZb8lVfa/T8qrkgN9vTQXKhjjMltvDq4Qqe6nlkkl5ZcRMjBUdGQgRBpLgqXbqMgAW
 1cqMS3I5tXPBw==
Received: from smtpclient.apple (localhost [127.0.0.1])
 by Daniels-MacBook-Air-2.local (Postfix) with ESMTP id 3C19D697EFEF;
 Wed,  9 Dec 2026 16:03:54 -0300 (-03)
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v7 00/10] drm/tyr: add VM and BO ioctl support
From: Daniel Almeida <daniel.almeida@kernel.org>
In-Reply-To: <axmhwE-xiVI4ZrBi@um790>
Date: Wed, 9 Dec 2026 16:03:44 -0300
Cc: Danilo Krummrich <dakr@kernel.org>, Alvin Sun <alvin.sun@linux.dev>,
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
 Gary Guo <gary@garyguo.net>,
 =?utf-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
 Tamir Duberstein <tamird@kernel.org>,
 Alexandre Courbot <acourbot@nvidia.com>,
 =?utf-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 Lyude Paul <lyude@redhat.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>, Johan Hovold <johan@kernel.org>,
 Sami Tolvanen <samitolvanen@google.com>, Ke Sun <sunke@kylinos.cn>,
 rust-for-linux@vger.kernel.org, dri-devel@lists.freedesktop.org,
 driver-core@lists.linux.dev
Content-Transfer-Encoding: quoted-printable
Message-Id: <9ADC30BE-C02C-4D26-9372-E3918E116B3A@kernel.org>
References: <20261122-tyr-ioctls-v7-0-3a2af624b992@linux.dev>
 <1103933C-C9A7-48C8-8890-449313716EB5@collabora.com>
 <bdcd1d986e007a67.1796804438@smtp.migadu.com>
 <DNGC4PLQMI18.39JYY9M09JURO@kernel.org> <axmhwE-xiVI4ZrBi@um790>
To: Deborah Brouwer <deborah.brouwer@collabora.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On 9 Dec 2026, at 15:45, Deborah Brouwer =
<deborah.brouwer@collabora.com> wrote:
>=20
> On Wed, Dec 09, 2026 at 05:16:15PM +0100, Danilo Krummrich wrote:
>> On Wed Dec 9, 2026 at 9:20 AM CET, Alvin Sun wrote:
>>> I rebased the series onto drm-rust-next and it no longer builds. The =
DRM file
>>> private data can't store a Vm anymore: Vm now has a second lifetime, =
the
>>> MMU's resource lifetime ('iomem). It is an existential lifetime only
>>> reachable through with_mmu(), so it can't be named in the pool's =
element
>>> type.
>>>=20
>>> Danilo, you said the pool "can (and should) stay in the drm::File =
private
>>> data". What did you have in mind?
>>=20
>> Yes, I think you are hitting a constraint in the DRM core code.
>> DriverFile::open() should receive Pin<&RegistrationData>, such that =
one can use
>> with_project_ref(); patch in [1].
>>=20
>=20
> Hi Danilo, thanks very much for your help with this.
> By exposing the registration data as pinned, it makes it much easier =
to adapt
> to the new self-referential design for TyrDrmRegistrationData as =
you've
> demonstrated with your branch for Alvin.
>=20
> Alvin, I tested Danilo's changes this morning and it is compiling and =
passing
> igt tests. So hopefully you can incorporate this into v8.
>=20
> Daniel, i'm not opposed to changing the ownership struct for groups =
and VMs,
> but let's not make Alvin's ioctl series depend on that ownership =
change.
> Let's do it as a follow up.
>=20

I was under the impression that the ownership change would be the only =
way to
solve this, but apparently I was mistaken.

No concerns from me for a follow up.

-- Daniel

