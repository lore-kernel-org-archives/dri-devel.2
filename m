Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53DCA606A32F
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:20:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=PQ0bRnxY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B2F70112657;
	Thu,  3 Dec 2026 10:20:23 +0000 (UTC)
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6E12C11264E
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 10:20:17 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jg9cF4C2wzMlyZ;
 Thu, 03 Dec 2026 11:20:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; 
 t=1796293213; h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=2S0QaHbEswtf8m0rAMImZZpol6SjJ/Jqp/gRw8C6pMw=;
 b=PQ0bRnxYVTu/P9VlFSgGLHwNBQ4AptbGpp4qiKvMMSkirIlhiWBc/nIm8WSJ+bQ6TYmjQ+
 44YM20nI4bKxyAhJAJyXhiCv7IxKdz5nCNkrp0HJAZvUyDonXGhr44JZQGnPRXpBdd1QG3
 t/NSkb+OH/ezwthcZBooo3R2UksD2mTeI8YwONnKHSADfBWe/RCzHjnrBIeUqj6XD3gyw4
 FkOAChluBVWi9vM2xJCQWHtKjCbX6evAitl2phgS7pNILe6v/LUrd9IsxUelBt9WTaIX2k
 Com/+bGAK5Id0CnAEqzAPnsFF3eLfbJy7eRqyenrkRfzT8ZK9KPktHXt2vuULA==
Message-ID: <d7554fd449e23d19e87fe882be442d585ad2bb19.camel@mailbox.org>
Subject: Re: [PATCH v3 5/9] rust: DmaFence: Replace call_rcu() with RcuState
From: Philipp Stanner <phasta@mailbox.org>
To: Gary Guo <gary@garyguo.net>, Philipp Stanner <phasta@kernel.org>, Miguel
 Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
 =?ISO-8859-1?Q?Bj=F6rn?= Roy Baron	 <bjorn3_gh@protonmail.com>, Benno
 Lossin <lossin@kernel.org>, Andreas Hindborg	 <a.hindborg@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross	 <tmgross@umich.edu>,
 Danilo Krummrich <dakr@kernel.org>, Daniel Almeida	
 <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, Onur =?ISO-8859-1?Q?=D6zkan?=
 <work@onurozkan.dev>, Sumit Semwal	 <sumit.semwal@linaro.org>, Christian
 =?ISO-8859-1?Q?K=F6nig?=	 <christian.koenig@amd.com>, Matthew Brost
 <matthew.brost@intel.com>, David Airlie <airlied@gmail.com>, Simona Vetter
 <simona@ffwll.ch>, "Paul E. McKenney"	 <paulmck@kernel.org>, Frederic
 Weisbecker <frederic@kernel.org>, Neeraj Upadhyay
 <neeraj.upadhyay@kernel.org>, Joel Fernandes <joelagnelf@nvidia.com>, Josh
 Triplett	 <josh@joshtriplett.org>, Uladzislau Rezki <urezki@gmail.com>,
 Steven Rostedt	 <rostedt@goodmis.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>,  Lai Jiangshan <jiangshanlai@gmail.com>,
 Zqiang <qiang.zhang@linux.dev>, Lyude Paul <lyude@redhat.com>, "Joel
 Fernandes (NVIDIA)" <joel@joelfernandes.org>, Boris Brezillon
 <boris.brezillon@collabora.com>, Yuvan Shen	 <yuvi.shen@outlook.com>
Cc: rust-for-linux@vger.kernel.org, linux-media@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, rcu@vger.kernel.org
Date: Thu, 03 Dec 2026 11:20:07 +0100
In-Reply-To: <DNAEXSDZQ15X.23NR08J6M1027@garyguo.net>
References: <20261202113914.1660411-2-phasta@kernel.org>
 <20261202113914.1660411-7-phasta@kernel.org>
 <DNAEXSDZQ15X.23NR08J6M1027@garyguo.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MBO-RS-META: ksq6ax4ic8icxiixw9p47opcr496opah
X-MBO-RS-ID: 80301663da3a6b5a416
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
Reply-To: phasta@kernel.org
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2026-12-02 at 17:12 +0000, Gary Guo wrote:


[=E2=80=A6]

> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 // If a DriverFence signals=
 without doing a synchronize_rcu(), and a
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 // fctx drops immediately a=
fterwards, then backend_ops still accessing
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 // the fctx might run into =
UAF if we don't wait for them here.
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 synchronize_rcu();
>=20
> This condition is only true for !needs_drop?
>=20
> I think this should be
>=20
> =C2=A0=C2=A0=C2=A0 if !needs_drop::<...>() {
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 synchronize_rcu();
> =C2=A0=C2=A0=C2=A0 }

No, because fence callbacks also access the driver_name and
timeline_name strings in the fctx and only are guaranteed to have
stopped that after the last fence was signaled :)

Besides fctx drop is not a hot path, they drop relatively rarely.

> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 // SAFETY: Valid because `s=
elf` is valid. RCU above ensures that all
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 // accessors are gone.
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 unsafe { drop_in_place(&raw=
 mut self.data) };
>=20
> Sashiko's finding is valid here.


So if I do drop_in_place(NonNull) it does not invoke NonNull's drop in
place?

https://rust.docs.kernel.org/next/core/ptr/struct.NonNull.html#method.drop_=
in_place


So I gotta do `NonNull::drop_in_place(self.data)`.

That's not super intuitive. If I do `drop(foo)`, then it will call
foo's drop implementation.

I understand why a drop(non_null) must not behave like that, but from a
drop_in_place(non_null) I would expect it to call the deconstructor.


P.
