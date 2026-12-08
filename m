Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14B1F606A330
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 13:46:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dSVfaYw/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EA9E510FAB3;
	Tue,  8 Dec 2026 13:46:05 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 50D2110FAAE
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 13:45:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A7EA741865;
 Tue,  8 Dec 2026 13:45:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 654511F0092B;
 Tue,  8 Dec 2026 13:45:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796737554;
 bh=SXt9QmysJlFgIRU26gIlH8f3y4zMeMKe98VbxOql1dM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=dSVfaYw/DvtQi77farUiIuwOA7CRTjHmc9in3HIjbHb8vt9gsHHXgTB2b2xHqXaNr
 7ls1nNRsVVE4w7ilK3B5dXKHq9g9IhYATjiKjlEB1KYJjOCftZdKqFxPBQEt6boLK8
 O44rG6UTDFLLMWNk9RB6mgPBLQefVvXRPL+MnmrRvy84rNvVJVYf2zCDRi7pJZnoAG
 ce4H415u/3Gc0ucsI3gOKr/MTLGCNzZ0StNG1dHqWyRW71vVPLPklnX7dCFcLBNFCG
 NlELzYDilb7XM+oKuaWb5m36uEG3LzhOAs5iCCJaNMvDA9KjroGQYNHY9lm8nKeksz
 +a464UNy7H+OA==
Message-ID: <sashiko-outbox-256662@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 08/10] stackdepot: Remove stack_depot_fetch()
To: "Matt Fleming" <matt@readmodwrite.com>,
 "Andrew Morton" <akpm@linux-foundation.org>, "Marco
 Elver" <elver@google.com>
Cc: "Alexander Potapenko" <glider@google.com>,
 "Andrey Konovalov" <andreyknvl@gmail.com>, "Dmitry
 Vyukov" <dvyukov@google.com>, "Oscar Salvador" <osalvador@suse.de>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Harry Yoo" <harry@kernel.org>,
 "Hao Li" <hao.li@linux.dev>, "Christoph
 Lameter" <cl@gentwo.org>, "David Rientjes" <rientjes@google.com>, "Roman
 Gushchin" <roman.gushchin@linux.dev>,
 "Catalin Marinas" <catalin.marinas@arm.com>, "Maarten
 Lankhorst" <maarten.lankhorst@linux.intel.com>,
 "Maxime Ripard" <mripard@kernel.org>, "Thomas
 Zimmermann" <tzimmermann@suse.de>, "David Airlie" <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>, "Jani Nikula" <jani.nikula@intel.com>, "Jan
 Kiszka" <jan.kiszka@siemens.com>, "Kieran Bingham" <kbingham@kernel.org>, "Omar
 Sandoval" <osandov@osandov.com>, "Caleb Kan" <calebkan1106@gmail.com>,
 linux-mm@kvack.org, kasan-dev@googlegroups.com,
 dri-devel@lists.freedesktop.org, kernel-team@cloudflare.com
In-Reply-To: <20261207133807.3175503-9-matt@readmodwrite.com>
References: <20261207133807.3175503-1-matt@readmodwrite.com>
 <20261207133807.3175503-9-matt@readmodwrite.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 13:45:53 +0000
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DIET_1,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] stackdepot: stackdepot_snprint_matches_stack_trace() fails to
  test truncation
--

commit 50312fd934476961ae0096bb2bb88d347f0ece34
Author: Matt Fleming <mfleming@cloudflare.com>

stackdepot: Remove stack_depot_fetch()

This commit removes stack_depot_fetch() and updates stack_depot_print()
and stack_depot_snprint() to use a private depot_print_fetch() helper.
It also adds a KUnit test verifying that stack_depot_snprint() matches
stack_trace_snprint(), including when output is truncated.

> diff --git a/lib/tests/stackdepot_kunit.c b/lib/tests/stackdepot_kunit.c
> index c82fd5aef9a73..70e787e64b3c5 100644
> --- a/lib/tests/stackdepot_kunit.c
> +++ b/lib/tests/stackdepot_kunit.c

[ ... ]

> @@ -57,9 +59,43 @@ static void stackdepot_fetch_into_rejects_missing_stac=
k(struct kunit *test)
>  	KUNIT_EXPECT_EQ(test, nr_entries, 0U);
>  }
> =20
> +/* stack_depot_snprint() must match stack_trace_snprint(), with truncati=
on. */
> +static void stackdepot_snprint_matches_stack_trace(struct kunit *test)
> +{
> +	const unsigned int nr =3D min(40, CONFIG_STACKDEPOT_MAX_FRAMES);
> +	const size_t size =3D 4096;
> +	unsigned long entries[40];
> +	depot_stack_handle_t handle;
> +	char *got, *want;
> +	unsigned int i;
> +
> +	for (i =3D 0; i < nr; i++)
> +		entries[i] =3D 0x301000UL + 0x1000UL * i;
> +	got =3D kunit_kzalloc(test, size, GFP_KERNEL);
> +	want =3D kunit_kzalloc(test, size, GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_NULL(test, got);
> +	KUNIT_ASSERT_NOT_NULL(test, want);
> +
> +	KUNIT_ASSERT_EQ(test, stack_depot_init(), 0);
> +	handle =3D stack_depot_save(entries, nr, GFP_KERNEL);
> +	KUNIT_ASSERT_NE(test, handle, (depot_stack_handle_t)0);
> +
> +	KUNIT_EXPECT_EQ(test, stack_depot_snprint(handle, got, size, 2),
> +			stack_trace_snprint(want, size, entries, nr, 2));
> +	KUNIT_EXPECT_STREQ(test, got, want);
> +
> +	/* Truncate part-way through the trace. */
> +	memset(got, 0, size);
> +	memset(want, 0, size);
> +	KUNIT_EXPECT_EQ(test, stack_depot_snprint(handle, got, 700, 0),
> +			stack_trace_snprint(want, 700, entries, nr, 0));
> +	KUNIT_EXPECT_STREQ(test, got, want);

[Severity: Medium]
Does this 700-byte buffer actually truncate the formatted trace?

Under CONFIG_KALLSYMS=3Dy, 0x301000..0x328000 do not resolve to symbols,
so __sprint_symbol() formats them with "0x%lx" without leading zeros.
With spaces set to 0, all 40 frames take 400 bytes, so the subtest
passes without exercising truncation in stack_depot_snprint().

Even after commit "stackdepot: Store compressed frames in stack records"
uses _stext-relative addresses on CONFIG_64BIT, 32-bit builds and small
CONFIG_STACKDEPOT_MAX_FRAMES configs still stay under 700 bytes.

Computing the truncation size from the full formatted length (such as
full_len / 2) and checking that truncation occurred would cover all
configurations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207133807.3175=
503-1-matt@readmodwrite.com?part=3D8
