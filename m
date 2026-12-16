Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA36A606A321
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:34:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=PFKfVIOY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E9DEF112555;
	Wed, 16 Dec 2026 08:34:38 +0000 (UTC)
Received: from mail-4321.protonmail.ch (mail-4321.protonmail.ch [185.70.43.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DD64F10E30D
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 04:49:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
 s=protonmail3; t=1797396577; x=1797655777;
 bh=0LsLvsuLoBBRIYqkfnZ9P7dMN9Qu4VYytbakA0hOj4c=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=PFKfVIOY5Lcq2kvbcoLQKnmCxomOhFeW4OuLGor3hxdRe+SGcccFiDvbjc0GYS/Ex
 d0bBWPBYVcbluXVFxtTj1J3ThbzpsCjqQodkb6DEmoqen3p07yene7SLPDbe65raKk
 eFWnGd/FwzqvrPZVYAXCzwNSvuAQtYvq35MrcbmDr5ywPzfhl5APUqLav3n+iuMD2j
 ImHORseAYJKG13Ff59vvzSE8aBLRWoorgZ3v6/XHE0iUWqtyn5LwIEUeGmLHtQV3wk
 CDEV1Rsf1c0eUTglhmkTj6erllHR1NFs2aVG5X2jBlBXwjaztrhKswFEeUeEwT7I9H
 A/7yqwgdR4oCQ==
Date: Wed, 16 Dec 2026 04:49:32 +0000
To: John Hubbard <jhubbard@nvidia.com>
From: Adam Elkerkouri <adamelkerkouri@protonmail.com>
Cc: Gary Guo <gary@garyguo.net>, Danilo Krummrich <dakr@kernel.org>,
 Alexandre Courbot <acourbot@nvidia.com>, Alice Ryhl <aliceryhl@google.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
 =?utf-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Trevor Gross <tmgross@umich.edu>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>,
 =?utf-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, nova-gpu@lists.linux.dev,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 rust-for-linux@vger.kernel.org
Subject: Re: [PATCH] gpu: nova-core: fwsec: use zerocopy instead of
 transmute::FromBytes
Message-ID: <H0Of-0Sv6GAj8d6UmFSpRx3nRq5fjIXEM5DU1ItT7sjDX43-qfBmDi09JVkpOLwvjOGaGMx1NKsHqEfs5UceBPAQm9JhX4VEuQZn5minogg=@protonmail.com>
In-Reply-To: <67d0fa3a-4b96-42c4-8616-23563ff6e816@nvidia.com>
References: <20261213-nova-fwsec-zerocopy-v1-1-f0ec32ca3506@protonmail.com>
 <10da5f83-e1b0-4d94-8026-b3fc44172b56@nvidia.com>
 <DNL84GGE6MM3.NY1558NYOQYY@garyguo.net>
 <67d0fa3a-4b96-42c4-8616-23563ff6e816@nvidia.com>
Feedback-ID: 139501482:user:proton
X-Pm-Message-ID: 583218a718365f2c17777750fc9587717ffdd29f
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Wed, 16 Dec 2026 08:34:36 +0000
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

Thank you both for your responses, I really appreciate it. I understand
the concern around AI-generated code, especially since nobody here knows
me. I never try to send anything that is purely AI-written, I always
review, and I am honest about any usage. I'll be sure to introduce
myself on Zulip and check before sending patches in the future.

I did want to test this, however the only GPU I have access to at this
very moment is an RTX 50 series card, which does not boot through
FWSEC. I do have an Ampere card somewhere that I can hook up later for
future use and to test this patch if that is still wanted.

Thank you!
Adam

On Tuesday, December 15th, 2026 at 2:14 PM, John Hubbard <jhubbard@nvidia.c=
om> wrote:

> On 12/15/26 2:11 AM, Gary Guo wrote:
> > On Tue Dec 15, 2026 at 2:48 AM GMT, John Hubbard wrote:
> >> On 12/13/26 8:28 PM, Adam Elkerkouri via B4 Relay wrote:
> >>> From: Adam Elkerkouri <adamelkerkouri@protonmail.com>
> >>>
> >>> Replace the manual `unsafe impl`s of `transmute::{FromBytes, AsBytes}=
`
> >>> with `zerocopy` derives, and switch callers to `ref_from_prefix()` an=
d
> >>> `mut_from_prefix()`. This lets the compiler check the layout instead =
of
> >>> relying on `SAFETY` comments. No functional change intended.
> >>>
> >>> Converted using Claude. I have reviewed and compiled, I have not
> >>> runtime-tested.
> >>
> >> This is a device driver. Runtime testing, even if only on one particul=
ar
> >> GPU, is a big part of the value of a patch to a this device driver. If
> >> you are going to contribute to this project, I expect you to at least
> >> least take the time to test whatever it is that you've posted.
> >
> > I wouldn't encourage doing that for many other changes, especially Nova=
-targeted
> > ones, but this one is part of RfL core cleanup (see the referenced GitH=
ub issue)
> > and for tree-wide changes it's often reasonable to only do human review=
 + build
> > testing. I often do that for tree-wide changes that affect Nova and Tyr=
 and I
> > have no way of testing Tyr at all.
>=20
> Yes, agreed. My response here is aimed at a patch that is purely AI-gener=
ated,
> by a new contributor who has never communicated with the community at all=
,
> and who hasn't done any testing either. There is a steady trickle of this
> kind of "contribution" attempt, and I think a slightly higher bar might
> help. Maybe.
>=20
> thanks,
> --
> John Hubbard
>=20
> >
> > This change looks fair mechanical and it does look fine.
> >
> > Best,
> > Gary
> >
> >>
> >> If that's somehow too hard, then please consider looking at some other
> >> project to send patches to.
> >>
> >> Also, some prior communication with the community can also ease the
> >> way. It helps people figure out where a patch fits, in the spectrum
> >> from "drive-by AI-generated noise", to "a human actually thought about
> >> this and it is reasonable".
> >>
> >> thanks,
> >
>=20
>=20
> 
