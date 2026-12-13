Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1B7F606A31D
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 05:48:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=onurozkan.dev header.i=@onurozkan.dev header.a=rsa-sha256 header.s=protonmail2 header.b=AzvjcB/L
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 043EE10E06A;
	Sun, 13 Dec 2026 05:48:03 +0000 (UTC)
Received: from mail-43172.protonmail.ch (mail-43172.protonmail.ch
 [185.70.43.172])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 92C8910E06A
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 05:47:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=onurozkan.dev;
 s=protonmail2; t=1797140874; x=1797400074;
 bh=pt7QfiG8RgPAlaVka4ct2NYkbryaSlVKlIdw05wtLAE=;
 h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=AzvjcB/L8xBLeMSSsEhaCGKZTezWxcs7IG/7GBAEHMtQkfjCz8QsRTlT6b0fmQ/LT
 K9sFErRbyA5hNje0/LCzbQowJTUMJyKoi49pyiRNR5/iX+QiK+8GDGZAoRTk342KCC
 bDGk49GQil282AlbR2vWIhg9GVUdtXrUuK98fXbeSg0Qac5qUDBgOIReDdO6279YD3
 mOSvXwWsCxAwTxpMKHMLZZ+f71eVIUco2mTPCcwSVd2hEpTGrM/SSr5KXFoT3kI1Qk
 CYq9Wwb2EhfgkA3CvmhllsJN928itDKJfAU9QxX69g3Kqn1O+ICW0irh+oDrRDO+YO
 2oDohj003Pf4A==
X-Pm-Submission-Id: 4jnC5J5WRZz2ScNr
From: =?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>
To: Danilo Krummrich <dakr@kernel.org>
Cc: linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org,
 dri-devel@lists.freedesktop.org, aliceryhl@google.com,
 daniel.almeida@collabora.com, airlied@gmail.com, simona@ffwll.ch,
 ojeda@kernel.org, boqun@kernel.org, gary@garyguo.net,
 bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org,
 tmgross@umich.edu, boris.brezillon@collabora.com
Subject: Re: [PATCH v10 1/2] drm/tyr: add GPU reset infrastructure
Date: Sun, 13 Dec 2026 08:47:45 +0300
Message-ID: <20261213054747.54690-1-work@onurozkan.dev>
X-Mailer: git-send-email 2.51.2
In-Reply-To: <7b006d3b-29eb-4bf3-8bd5-f86fae07a79f@kernel.org>
References: <cover.1797054767.git.work@onurozkan.dev>
 <10208302f3dc352f4132bcf040d1c0d7c637412d.1797054767.git.work@onurozkan.dev>
 <7b006d3b-29eb-4bf3-8bd5-f86fae07a79f@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 12 Dec 2026 16:03:26 +0100=0D
Danilo Krummrich <dakr@kernel.org> wrote:=0D
=0D
> On 12/12/26 7:33 AM, Onur =C3=96zkan wrote:=0D
> >  pub(crate) type IoMem<'a> =3D kernel::io::mem::IoMem<'a, SZ_2M>;=0D
> > @@ -70,6 +65,12 @@ pub(crate) struct TyrDrmRegistrationData<'drm> {=0D
> >      /// Parent platform device.=0D
> >      pub(crate) pdev: &'drm platform::Device<Bound>,=0D
> >  =0D
> > +    // `ResetHandle::drop()` drains queued/running works and this must=
 happen=0D
> > +    // before clocks/regulators are dropped. So keep this field before=
 them to=0D
> > +    // ensure the correct drop order.=0D
> > +    #[pin]=0D
> > +    pub(crate) reset: reset::ResetHandle<'drm>,=0D
> > +=0D
> >      /// Firmware sections.=0D
> >      #[pin]=0D
> >      #[uses('mmu: invariant)]=0D
> > @@ -87,29 +88,12 @@ pub(crate) struct TyrDrmRegistrationData<'drm> {=0D
> >      regulators: Mutex<Regulators>,=0D
> >  =0D
> >      /// GPU MMIO register mapping.=0D
> > -    pub(crate) iomem: IoMem<'drm>,=0D
> > +    pub(crate) iomem: Arc<IoMem<'drm>>,=0D
> =0D
> Why? ResetHandle is pinned in the same struct, please use a borrow instea=
d.=0D
=0D
I carried that from the old layout while rebasing. Good catch, thanks.=0D
