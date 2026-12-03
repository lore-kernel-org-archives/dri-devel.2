Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34E23606A333
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 16:12:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NRal+juJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9B2B110E570;
	Thu,  3 Dec 2026 16:12:33 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C7F5B10E758
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 16:12:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1938D614A7;
 Thu,  3 Dec 2026 16:12:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34BC91F000C1;
 Thu,  3 Dec 2026 16:12:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796314345;
 bh=oOl+oMlNEQI4bJwl35hjPGEPuFQj5cQWV9MMW6SL5Es=;
 h=Date:Subject:Cc:To:From:References:In-Reply-To;
 b=NRal+juJ82ux4s3f3Njad4ZeaLbYDqbLWIv+x9JOy31h4sAoU7KMRUg5Od8Db7sKm
 LHPcEJ7s9byr90FRuIbsot33oyURGK1bLGcH5fTyBBS/OgyqFM64AXBm38LrYLqYK6
 PTDjH5SNecma19E7a97HAZiv+wlFuJDZy7AAa0d7NKgRwCVJYVQxzLTJ53HyZzTibk
 U3wn0l2gAPrttvNPtn6MK0KmkY4P/+91Xtc2D3x5Nb0GnX36C0QOmXm6238pDQ4aUP
 RcN97AVEITIf5s4gWFq/hZe6fAgnvw021fMoN5und44nS4CteDL/tr5QQ8L1+iu1ol
 z7d47Av5IIskQ==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 17:12:17 +0100
Message-Id: <DNB8AEF8FZAL.2BM2TS3G55AMO@kernel.org>
Subject: Re: [PATCH v6 5/7] rust: clk: add devres-managed clks
Cc: "Jerome Brunet" <jbrunet@baylibre.com>, "Daniel Almeida"
 <daniel.almeida@collabora.com>, "Rafael J. Wysocki" <rafael@kernel.org>,
 "Viresh Kumar" <viresh.kumar@linaro.org>, "Alice Ryhl"
 <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona Vetter"
 <simona@ffwll.ch>, "Michal Wilczynski" <m.wilczynski@samsung.com>, "Drew
 Fustini" <fustini@kernel.org>, "Guo Ren" <guoren@kernel.org>, "Fu Wei"
 <wefu@redhat.com>, =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
 "Stephen Boyd" <sboyd@kernel.org>, "Brian Masney" <bmasney+clk@redhat.com>,
 "Jerome Brunet" <jbrunet+clk@baylibre.com>, "Miguel Ojeda"
 <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>,
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, "Benno Lossin"
 <lossin@kernel.org>, "Andreas Hindborg" <a.hindborg@kernel.org>, "Trevor
 Gross" <tmgross@umich.edu>, "Tamir Duberstein" <tamird@kernel.org>,
 "Alexandre Courbot" <acourbot@nvidia.com>, <linux-pm@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linux-riscv@lists.infradead.org>, <linux-pwm@vger.kernel.org>,
 <linux-clk@vger.kernel.org>, <rust-for-linux@vger.kernel.org>, "Boris
 Brezillon" <boris.brezillon@collabora.com>, =?utf-8?q?Onur_=C3=96zkan?=
 <work@onurozkan.dev>, "Maurice Hieronymus" <mhi@mailbox.org>
To: "Gary Guo" <gary@garyguo.net>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261013-clk-type-state-v6-0-a5e9977b3509@collabora.com>
 <20261013-clk-type-state-v6-5-a5e9977b3509@collabora.com>
 <DMYELN5M09W3.1SYPKW7DZ70E1@garyguo.net>
 <189F36A9-D1C1-478A-A195-F94D037E4376@collabora.com>
 <179580269373.2809466.3866997464599192193.b4-reply@b4>
 <DN686PEEVSKX.2U3UDJGLRJCQZ@garyguo.net>
In-Reply-To: <DN686PEEVSKX.2U3UDJGLRJCQZ@garyguo.net>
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Nov 27, 2026 at 8:04 PM CET, Gary Guo wrote:
> On Fri Nov 27, 2026 at 6:04 PM GMT, Jerome Brunet wrote:
>> On 2026-11-18 11:47 -0300, Daniel Almeida wrote:
>>>=20
>>>=20
>>> > On 18 Nov 2026, at 11:24, Gary Guo <gary@garyguo.net> wrote:
>>> >=20
>>> > On Tue Oct 13, 2026 at 6:07 PM BST, Daniel Almeida wrote:
>>> >> Many drivers only need a clock running for as long as the device is
>>> >> bound and never touch it afterwards. In C, devm_clk_get_enabled() an=
d
>>> >> devm_clk_get_optional_enabled() cover this case.
>>> >>=20
>>> >> Add devm_enable(), devm_enable_optional() and
>>> >> devm_enable_optional_with_rate(), which wrap the C helpers. They ret=
urn
>>> >> no handle, so the driver keeps nothing in its data and cannot change=
 the
>>> >> state of the clock. The clock is disabled, unprepared and put when t=
he
>>> >> device is unbound.
>>> >>=20
>>> >> This mirrors regulator::devm_enable() and devm_enable_optional().
>>> >>=20
>>> >> Reviewed-by: Alexandre Courbot <acourbot@nvidia.com>
>>> >> Signed-off-by: Daniel Almeida <daniel.almeida@collabora.com>
>>> >=20
>>> > Given all the device resource lifetime changes, do we still need this=
 now, or
>>> > would putting a guard in driver private data to be dropped automatica=
lly upon
>>> > unbind be sufficient?
>>>=20
>>> I think we should still provide this. Many drivers only care that the c=
lock be
>>> enabled at a given rate, and do not care about the handle. I think this=
 has
>>> little to do with C or Rust and should be supported in Rust too.
>>>=20
>>> =E2=80=94 Daniel
>>
>> Gary, is this OK with you ? if it is, I can take as it is.
>
> It's a bit against the trend that we're doing elsewhere where things that=
 are
> managed APIs are changed to become guards that gets embedded in drivers (=
so the
> lifetime relationship is tracked by the type system). That said, clk/regu=
lators
> usually don't interact with other device resources, so probably keeping d=
evm is
> fine, so not a blocking concern from me.
>
> That said, I'd like to hear Danilo's thought on this one.

For clk and regulators specifically it is not a huge concern for me to have
devm_* helpers, but in general I don't want to add more of them.

I'd rather want to get rid of devres in Rust, as it can lead to subtle orde=
ring
issues with the lifetime design we have for device resources.

So, if we don't think they add a lot of benefit, let's just avoid them so w=
e
don't give people ideas. :)

Independent from that, both the clk and regulator APIs should be constraine=
d by
the lifetime of their corresponding Device<Bound> they are associated with.

I'm fine if this is done as a follow up though.

Thanks,
Danilo
