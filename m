Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CE24606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 13:27:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=LpbuxcfU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B13CD10E3B0;
	Tue, 22 Dec 2026 13:27:44 +0000 (UTC)
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 42C2D10E417
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 13:27:38 +0000 (UTC)
Received: from smtp202.mailbox.org (smtp202.mailbox.org
 [IPv6:2001:67c:2050:b231:465::202])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jtwsg0sdbz8vZ9;
 Tue, 22 Dec 2026 14:27:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; 
 t=1797946055; h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=p32w5NNwuC5mLzuPp/QoKyr4v52mRPmwMLVqBwlrpoE=;
 b=LpbuxcfUJCT0I2doz9a455KFnKQfcy+e1V4M7Ik6ZyEtINRoplXBaCBhGpP2Eu917GdQ04
 4/Aq7s28fjUggRNOzOr+RlQaKR+/bayxl6aKsDAEvi96zyFPvnuiLhKdJvY2xWt7gFIgno
 0shalMuvZpcw6Jj/F+OOVO8VXx2r2YnGGperfu8JDJygfhTl3WFUFUBDt6vE4ggJMXqhsW
 G8VDvAHiCB/NdZY95jNYMDGCBiSb8xUx4UGd7KERhi+/uSBfhpmsCXdlUQPwpnXBoGeH5q
 xyJz2cORTj35uXImedI0b0K0gMp0eoyJD/UWmpISEf//2dWSuMAROZNXkc/DeA==
Message-ID: <cbf6513c24dbd7b671a5b4752c4ccaefc550f537.camel@mailbox.org>
Subject: Re: [PATCH v4 4/9] rust: DmaFence: Don't drop on signal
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
 <boris.brezillon@collabora.com>
Cc: rust-for-linux@vger.kernel.org, linux-media@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, rcu@vger.kernel.org
Date: Tue, 22 Dec 2026 14:27:30 +0100
In-Reply-To: <DNRA3NO1PGKO.1GYFI3ICRM7C5@garyguo.net>
References: <20261222101534.620641-2-phasta@kernel.org>
 <20261222101534.620641-6-phasta@kernel.org>
 <DNRA3NO1PGKO.1GYFI3ICRM7C5@garyguo.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MBO-RS-META: 8gnsopt6azigooe4f33m38aurbhidrrd
X-MBO-RS-ID: 1c18d17453301520185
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 2026-12-22 at 13:00 +0000, Gary Guo wrote:
> On Tue Dec 22, 2026 at 10:15 AM GMT, Philipp Stanner wrote:
> > =C2=A0=C2=A0=C2=A0=C2=A0 /// Signal the fence. This will invoke all reg=
istered callbacks.
> > -=C2=A0=C2=A0=C2=A0 pub fn signal(self, res: Result) {
> > +=C2=A0=C2=A0=C2=A0 pub fn signal(&self, res: Result) {
>=20
> I think Sashiko's comment is somewhat valid here.
>=20
> If we only care about not dropping, then this could be `&mut self`? All e=
xisting
> code, by owning the value, would be able to use get a `&mut self` (maybe =
need
> adding `mut` keyword to bindings if necessary).
>=20
> Even if fence internally make use of the lokc, `&mut` still capture the c=
orrect
> semantic meaning.

What would be the advantage?

My understanding is that you require `mut` if the underlying data is
not synchronized, which is the case here.

P.
