Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCF21606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:14:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=wO0V+qVh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 396A410E66F;
	Thu,  3 Dec 2026 11:14:37 +0000 (UTC)
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6DC371127D0
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 11:14:31 +0000 (UTC)
Received: from smtp202.mailbox.org (smtp202.mailbox.org
 [IPv6:2001:67c:2050:b231:465::202])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jgBpr5x5Jz8tyc;
 Thu, 03 Dec 2026 12:14:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; 
 t=1796296468; h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=0Xz1OQbISxb+uIyINRvc9xJG5I+BOgtnnqguyULQLn0=;
 b=wO0V+qVhu4YUtJ7dUTJzT0DT4R8uyrnuv87qc2uDTh/dSxSW+V3Np+4i7N6LDBdJCOmuZT
 aqudUrSm7nI1HTFVXOaeF6BxN993xiS6m9MqyPeQwtAP5l81+8baRrBKQMXkIz0+6Kj2XV
 0aGjA33z4L1GKwcuh8tUwFbx+7gh2Fk8VBbnErg2Ub+1UHS9bSCpofsShvmBphriiUwPsQ
 RQOr8PO3vqfJJDuZkWnAfj472goNDfzEYJoeidimiaqs53dbLzkqePc5uLsp6LklofdStL
 IGgvIto/5xIU3G3rMzGXyYIaUG9vHsy8uLfpRt+DOEef1JJpo8lXBURSUIRPGw==
Message-ID: <cad27a77f8da623920842a4f26e5332b721f71d9.camel@mailbox.org>
Subject: Re: [PATCH v3 1/9] rust: rcu: Add RcuState
From: Philipp Stanner <phasta@mailbox.org>
To: Alice Ryhl <aliceryhl@google.com>, phasta@kernel.org
Cc: Gary Guo <gary@garyguo.net>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng
 <boqun@kernel.org>, =?ISO-8859-1?Q?Bj=F6rn?= Roy Baron	
 <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, Andreas
 Hindborg	 <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, Danilo
 Krummrich	 <dakr@kernel.org>, Daniel Almeida
 <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>,
 Alexandre Courbot <acourbot@nvidia.com>, Onur =?ISO-8859-1?Q?=D6zkan?=	
 <work@onurozkan.dev>, Sumit Semwal <sumit.semwal@linaro.org>, Christian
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
 <boris.brezillon@collabora.com>, Yuvan Shen	 <yuvi.shen@outlook.com>,
 rust-for-linux@vger.kernel.org, 	linux-media@vger.kernel.org,
 dri-devel@lists.freedesktop.org, 	rcu@vger.kernel.org
Date: Thu, 03 Dec 2026 12:14:18 +0100
In-Reply-To: <CAH5fLggdaY3dYi3z4N6Woc3sY8f7AuL-BDVag-UqB4d2=OOgfA@mail.gmail.com>
References: <20261202113914.1660411-2-phasta@kernel.org>
 <20261202113914.1660411-3-phasta@kernel.org>
 <DNAETMXKVD6W.235BUDGLHC8QH@garyguo.net>
 <0475e49c9ef2c122f784f2fd449eb48e731ba1ee.camel@mailbox.org>
 <CAH5fLggdaY3dYi3z4N6Woc3sY8f7AuL-BDVag-UqB4d2=OOgfA@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MBO-RS-ID: b612cbf91e4b440a992
X-MBO-RS-META: 81ikfchqhbf3eyettgjtn98e1w6rxg95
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

On Thu, 2026-12-03 at 11:41 +0100, Alice Ryhl wrote:
> On Thu, Dec 3, 2026 at 11:26=E2=80=AFAM Philipp Stanner <phasta@mailbox.o=
rg> wrote:
> > In C we spent years explaining to people that the compiler should
> > decide what to inline, with only some exceptions. Yet for Rust we shall
> > decide ourselves. Why?
>=20
> We make exactly the same decisions in C when we decide whether to
> declare a function as 'static inline' in a header file, or as a normal
> function.

Then why can't I decide that foo(), despite only consisting of three
lines, is a slow path, unimportant, can have its own symbol and does
not have to be inlined?
