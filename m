Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAC51606A32F
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 13:46:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B0Bp12cg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 33F5F10FAAE;
	Tue,  8 Dec 2026 13:46:05 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A15D510FAB3
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 13:45:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8243B416B6;
 Tue,  8 Dec 2026 13:45:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C9AD1F00A06;
 Tue,  8 Dec 2026 13:45:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796737556;
 bh=o4qbXGZoOZ1YclVl2PM72sOYeyuSuJ9rLxFB0Jx3CsM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=B0Bp12cgJySd2+KvXt16IT/W3NRl8yVGSKAuSmeyxCwhBaldlzUCHASGWL3GHCTSY
 QpLeA9vn2bUL+bHAHjkrQ2bhTClwxaELMBxFsyfOSpL3Lg0Vd3ahUgo+BV1qmDNVT8
 YfyqkgW7LA5h+Z3Kb0kKLa+qND41F7llT2MzGtUVxSTWgM1LSHflUsl+GF0Eb6WpsM
 kOxAJJWx11BeyVQAQPioceWsdV7qCAefCcIS77sTtitp8dFrYSpVp5/RkovvQ9TSCd
 ErcPLxCihp4reP/ZarYE36rHJiafD6ZBE7Lb2CA3w+SBxWQr6ZPxK5soyYef1g0Fp8
 Ax24JHKjwb1Dw==
Message-ID: <sashiko-outbox-256663@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 09/10] stackdepot: Store compressed frames in stack
 records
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
In-Reply-To: <20261207133807.3175503-10-matt@readmodwrite.com>
References: <20261207133807.3175503-1-matt@readmodwrite.com>
 <20261207133807.3175503-10-matt@readmodwrite.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 13:45:54 +0000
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] stackdepot: kunit synthetic frames can collide with IRQ entry
  text
--

commit fb2073d9f7b37dd218e7d4b27f4e4ed01aca59ef
Author: Matt Fleming <mfleming@cloudflare.com>

stackdepot: Store compressed frames in stack records

This commit compresses persistent stack depot records on 64-bit kernels by
storing frames within +/-2 GiB of _stext as signed 32-bit offsets, and adds
KUnit tests covering the compression logic.

> diff --git a/lib/tests/stackdepot_kunit.c b/lib/tests/stackdepot_kunit.c
> index 70e787e64b3c5..23f55cc42717b 100644
> --- a/lib/tests/stackdepot_kunit.c
> +++ b/lib/tests/stackdepot_kunit.c

[ ... ]

> @@ -59,6 +62,124 @@ static void stackdepot_fetch_into_rejects_missing_sta=
ck(struct kunit *test)
>  	KUNIT_EXPECT_EQ(test, nr_entries, 0U);
>  }
> =20
> +#ifdef CONFIG_64BIT
> +#define STACKDEPOT_TEST_COMPRESSED
> +
> +/* Return a distinct compressible frame for each @i. */
> +static unsigned long stackdepot_compressible_frame(unsigned int i)
> +{
> +	return (unsigned long)_stext + 0x1000UL * (i + 1);
> +}

[Severity: Low]
Can these synthetic frames past _stext collide with IRQ entry text?

stack_depot_save() unconditionally calls filter_irq_stacks(), which truncat=
es
traces at the first frame matching in_irqentry_text().  Because these posit=
ive
offsets (including 0x123456 in stackdepot_compression_range()) fall a few M=
iB
past _stext, a frame can land in __irqentry_text or __softirqentry_text.

When a non-final frame lands there, as is most likely across the 40-page sp=
an
in stackdepot_snprint_matches_stack_trace(), stack_depot_save() silently
truncates the trace.  That causes layout-dependent KUnit failures and leaves
trailing elements of fetched[] uninitialized before comparison.

Using negative offsets below _stext (still within the signed 32-bit
compressible range) would avoid colliding with kernel text sections.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207133807.3175=
503-1-matt@readmodwrite.com?part=3D9
