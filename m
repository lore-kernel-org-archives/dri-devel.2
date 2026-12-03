Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B90D7606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:20:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=lvpzx6fn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0220B10E441;
	Thu,  3 Dec 2026 12:20:00 +0000 (UTC)
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6E35D10E441
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 12:19:53 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jgDGG10W8zKm4Y;
 Thu, 03 Dec 2026 13:19:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; 
 t=1796300390; h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=vzBBvPvBAhFBbIdoIJxbyAyOov+mclB94CpxFnMcPQU=;
 b=lvpzx6fnJwly5SoDvY9Np/j66roEaI+HU79lYbEGMXjqhjlkedmT+Sz+IVhEZNYyhziUVa
 hUwSoX7+de0XqwAAE3Aei7//zaHMEbKO2j2/cCXPKjhPtWOhARL61Vk0kUyIQLZrtXWPUN
 i1aGvvtAViFGHwSUUxc+5lcCI8yUKA5l6i92WgIZ/E3rVimFMPTq1bs88EmcQKfX1M0Oqz
 K8c+Z/1EikuJF6mFRxccg0nyHl3C/Ej5bgri2PaHvYJ2jv2PUnBk/sq+Bq1yFZeOP968EC
 +Nzymx+/2fP1us2k+EXzqm99bCZat1gGXLQpXVN/q4dVlc3pbe3lGKCW9IUX5w==
Message-ID: <7c9d8f5350894b20f258a0e4b1ff2540a9c62ed0.camel@mailbox.org>
Subject: Re: [PATCH v3 1/9] rust: rcu: Add RcuState
From: Philipp Stanner <phasta@mailbox.org>
To: Gary Guo <gary@garyguo.net>, phasta@kernel.org, Alice Ryhl
 <aliceryhl@google.com>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 =?ISO-8859-1?Q?Bj=F6rn?= Roy Baron	 <bjorn3_gh@protonmail.com>, Benno
 Lossin <lossin@kernel.org>, Andreas Hindborg	 <a.hindborg@kernel.org>,
 Trevor Gross <tmgross@umich.edu>, Danilo Krummrich	 <dakr@kernel.org>,
 Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein
 <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, Onur
 =?ISO-8859-1?Q?=D6zkan?=	 <work@onurozkan.dev>, Sumit Semwal
 <sumit.semwal@linaro.org>, Christian =?ISO-8859-1?Q?K=F6nig?=	
 <christian.koenig@amd.com>, Matthew Brost <matthew.brost@intel.com>, David
 Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, "Paul E.
 McKenney"	 <paulmck@kernel.org>, Frederic Weisbecker <frederic@kernel.org>,
 Neeraj Upadhyay <neeraj.upadhyay@kernel.org>, Joel Fernandes
 <joelagnelf@nvidia.com>, Josh Triplett	 <josh@joshtriplett.org>, Uladzislau
 Rezki <urezki@gmail.com>, Steven Rostedt	 <rostedt@goodmis.org>, Mathieu
 Desnoyers <mathieu.desnoyers@efficios.com>,  Lai Jiangshan
 <jiangshanlai@gmail.com>, Zqiang <qiang.zhang@linux.dev>, Lyude Paul
 <lyude@redhat.com>, "Joel Fernandes (NVIDIA)" <joel@joelfernandes.org>,
 Boris Brezillon <boris.brezillon@collabora.com>, Yuvan Shen	
 <yuvi.shen@outlook.com>, rust-for-linux@vger.kernel.org, 
 linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 rcu@vger.kernel.org
Date: Thu, 03 Dec 2026 13:19:44 +0100
In-Reply-To: <DNB2Z5056BPT.3TWRDB210VK0A@garyguo.net>
References: <20261202113914.1660411-2-phasta@kernel.org>
 <20261202113914.1660411-3-phasta@kernel.org>
 <DNAETMXKVD6W.235BUDGLHC8QH@garyguo.net>
 <0475e49c9ef2c122f784f2fd449eb48e731ba1ee.camel@mailbox.org>
 <CAH5fLggdaY3dYi3z4N6Woc3sY8f7AuL-BDVag-UqB4d2=OOgfA@mail.gmail.com>
 <cad27a77f8da623920842a4f26e5332b721f71d9.camel@mailbox.org>
 <DNB2Z5056BPT.3TWRDB210VK0A@garyguo.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MBO-RS-ID: 2b927252521d20c94b2
X-MBO-RS-META: dxu1sgz59pi1rptn55d5q5by4ddok53w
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

On Thu, 2026-12-03 at 12:02 +0000, Gary Guo wrote:
> On Thu Dec 3, 2026 at 11:14 AM GMT, Philipp Stanner wrote:
> > On Thu, 2026-12-03 at 11:41 +0100, Alice Ryhl wrote:
> > > On Thu, Dec 3, 2026 at 11:26=E2=80=AFAM Philipp Stanner <phasta@mailb=
ox.org> wrote:
> > > > In C we spent years explaining to people that the compiler should
> > > > decide what to inline, with only some exceptions. Yet for Rust we s=
hall
> > > > decide ourselves. Why?
> > >=20
> > > We make exactly the same decisions in C when we decide whether to
> > > declare a function as 'static inline' in a header file, or as a norma=
l
> > > function.
> >=20
> > Then why can't I decide that foo(), despite only consisting of three
> > lines, is a slow path, unimportant, can have its own symbol and does
> > not have to be inlined?
>=20
> Why is `status` slow path?

status() may or may not be, but the hypothetical function foo() is.

This topic is being raised to improve my understanding, not to push
back against inline. I don't care; I can also add it to functions 5000
lines long if anyone insists on it.
