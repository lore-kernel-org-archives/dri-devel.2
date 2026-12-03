Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 195FF606A32F
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:24:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aBDDhwWL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 79F4610E57D;
	Thu,  3 Dec 2026 11:24:12 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CFB6210E627
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 11:24:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 12AA660E0A;
 Thu,  3 Dec 2026 11:24:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 304AE1F00893;
 Thu,  3 Dec 2026 11:24:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796297045;
 bh=N8nRBU6m7q62OkkY+xbDMoJbhyFNMCLs+HUzMa0BBos=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=aBDDhwWLa3Ffq77Nsu1cx/lGvttO6gQ7cs3J3fAh+MC8FooErGG8Obv1xYZnZukkM
 OOGvUmKKXr7x3K7ndFXVFbCmOPHAw5cz3R+IeP8jO3Se+eC4ku9iYKY3NdDPZyYUtS
 ivAlWaV7l7yi8ztucd4z9hhcQgheNNb2z8VYUJvItNSvyS38jLEvHT9kxrFEQhQVkW
 plWhGEiiwHmFuN+pYM8a5i1Ry56hCbWqMSXOItfzbvLmOgrwo1T6d8mZCpMfC7Mjzo
 PLqTBuSRCTng+RVkBRX70I5O2/HyFZ+pucwr6qNtr/NAR2PCwNf5arcVJ+O2OlNHgV
 C3l0miVvGLIJQ==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
 by mailfauth.ams.internal (Postfix) with ESMTP id BDC69198003A;
 Thu,  3 Dec 2026 06:24:02 -0500 (EST)
Received: from ams-frontend-01 ([10.64.2.36])
 by ams-compute-02.internal (MEProxy); Thu, 03 Dec 2026 06:24:02 -0500
X-ME-Sender: <xms:UVERa7NVqUShMr8TD69GVwpUUkkONPTXxRGVZu0XVC837U2hZGtq0g>
 <xme:UVERa8y0PD6Vyczy9lupcO5ZEkJETtWTcOg4h_0fneopAvghyhgt5O0OF-FmNi23i
 kjgKxdacLdMRpPtPeuQR9ihxHZVsL84_16Wf_Ht-0107Mc-jzJMpR0>
X-ME-Received: <xmr:UVERazPZ5XvC978_D2sj_X0GWRKs2RGrFyYgwMSlB2VxgqYRZZqm0lsNYF73C5Td2e1enw>
X-ME-Proxy-Cause: dmFkZTEdicThtiN23+J8Opm8GHAPVTqyH8GigxQtik85OcrM8Z8WajXRuQ5zDaVJTyk2+2
 XnKgFn9+Hc/S4f3X/52n0O4xRzDORLg8DZ4T7tHvFwL7BNfsa0EOXUrGs901Mj6UVm1wji
 6czipHaurIHQ4z6GqnDluchWBSSmon66by+t2kdTKgSTfwyFXsrOw4UJ6pWg2y7fkBUavh
 Ce+4QWdZFBxR6vwvoQIWUDmL90btzmGTU65IjRZf4HvDl/fQOq4LD0uQb6BvvdInnNeAea
 uDj3LOLWkkahQ1DHtwJRPHGOrvNxbOp36TBLIwAMfXUNvc+p/CQ73ETjepma4slOI5kCq6
 hV2cdvvisHbkmzE9hmxfo3ILQQvre+6o09CcpT5LQVX0w1tDuGEZ74KG+mz/X0QETtcoeR
 w9jdC9pC3qyPO9w+fZReGTtuD1W1BI1O4yLBpXvkJKgtCwtGuG8M8Kv9q/te83CO/n52ls
 mnADZI3+cYqi46/SakeHwt8wetie14i0Oq+4ihGtIlLJDjMorGYDG9NJI/Y41qP0anpjBr
 M+5kfQA0jMYXsKsR9cRV/nWABwbCuW2pcSmw3kanhNOssC+G2M1Zd/+1n8Q2Ia2jyMmIrj
 /FWQShQnePAuiscwM9y7fPqyFgjVqf4uQtSuFndUC3j9haLnZfcjXJSpl6jQ
X-ME-Proxy: <xmx:UlERaygYB8-skwk2Yyt42xDLBSPuwuu7lDEoAVm--cFqqsvSIgUYDg>
 <xmx:UlERa3u8SZp9_yL7-CN4eRlyNXG6IU27W38pPMi-_-pb74VW2an_AQ>
 <xmx:UlERa6UqDr_U-qiv7ULaF14gyo1PwBomwVgHOShEpAuPbFe-XMgpWw>
 <xmx:UlERa_aiNIR__ADQMX8rCqAEwXxIa7oOepDz3Chjyya_84sEjdasWw>
 <xmx:UlERa0uvA7epP6obULNt0bDpERwWkeQIwoXfcX1xTQmIcPlyZUf1jR9_>
Feedback-ID: i78584a88:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 06:23:55 -0500 (EST)
Message-ID: <81f785fe-ddbd-4304-a30b-94eff7093c58@kernel.org>
Date: Thu, 3 Dec 2026 12:23:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/9] rust: rcu: Add RcuState
To: phasta@kernel.org
Cc: Alice Ryhl <aliceryhl@google.com>, Gary Guo <gary@garyguo.net>,
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
 =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Trevor Gross <tmgross@umich.edu>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot
 <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Matthew Brost <matthew.brost@intel.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, "Paul E. McKenney" <paulmck@kernel.org>,
 Frederic Weisbecker <frederic@kernel.org>,
 Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
 Joel Fernandes <joelagnelf@nvidia.com>, Josh Triplett
 <josh@joshtriplett.org>, Uladzislau Rezki <urezki@gmail.com>,
 Steven Rostedt <rostedt@goodmis.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Lai Jiangshan <jiangshanlai@gmail.com>, Zqiang <qiang.zhang@linux.dev>,
 Lyude Paul <lyude@redhat.com>,
 "Joel Fernandes (NVIDIA)" <joel@joelfernandes.org>,
 Boris Brezillon <boris.brezillon@collabora.com>,
 Yuvan Shen <yuvi.shen@outlook.com>, rust-for-linux@vger.kernel.org,
 linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org,
 rcu@vger.kernel.org
References: <20261202113914.1660411-2-phasta@kernel.org>
 <20261202113914.1660411-3-phasta@kernel.org>
 <DNAETMXKVD6W.235BUDGLHC8QH@garyguo.net>
 <0475e49c9ef2c122f784f2fd449eb48e731ba1ee.camel@mailbox.org>
 <CAH5fLggdaY3dYi3z4N6Woc3sY8f7AuL-BDVag-UqB4d2=OOgfA@mail.gmail.com>
 <cad27a77f8da623920842a4f26e5332b721f71d9.camel@mailbox.org>
From: Danilo Krummrich <dakr@kernel.org>
Content-Language: en-US
In-Reply-To: <cad27a77f8da623920842a4f26e5332b721f71d9.camel@mailbox.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 12:14 PM, Philipp Stanner wrote:
> On Thu, 2026-12-03 at 11:41 +0100, Alice Ryhl wrote:
>> On Thu, Dec 3, 2026 at 11:26 AM Philipp Stanner <phasta@mailbox.org> wrote:
>>> In C we spent years explaining to people that the compiler should
>>> decide what to inline, with only some exceptions. Yet for Rust we shall
>>> decide ourselves. Why?
>>
>> We make exactly the same decisions in C when we decide whether to
>> declare a function as 'static inline' in a header file, or as a normal
>> function.
> 
> Then why can't I decide that foo(), despite only consisting of three
> lines, is a slow path, unimportant, can have its own symbol and does
> not have to be inlined?

I guess the straightforward answer in this case is "because the maintainer
told you so". :)

This aside, you absolutely can if you have good reasons you don't want
something to be inlined. You can even add #[inline(never)] to force it not
being inlined.

Sashiko is just giving you a hint that you probably want to give the compiler
a hint, as it makes sense in this case.

That said, I'd love to get this hint already before the patch reaches Sashiko,
and I think Gary does consider adding it to Klint.
