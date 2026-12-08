Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17E1E606A338
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 13:46:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kK6kDbEl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7A51010FAA5;
	Tue,  8 Dec 2026 13:46:00 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0941B10FAA5
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 13:45:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3B25C61FC0;
 Tue,  8 Dec 2026 13:45:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD6EC1F0092B;
 Tue,  8 Dec 2026 13:45:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796737552;
 bh=HwKlNWVXp1hvNkidn5gI3pWxZyXnUx4dgFCNH1siElY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=kK6kDbElP0tqnloS+bseMxvECRPWG94gvrLY4v+oifcrWRISKfzZYubqHRKG9iRzZ
 jbH6wTF9NEVDmBG/Whl9eVUaN+L26KW2nYtR5FR92pZw4mUl3WfZv1L1+R2Sh1rAqb
 /d39UGS1bBmx48FX/f/13jmvouNocgKy/HwwisHqAzt5H1/8jpV9fG4cQz6NXHnZG6
 X4IzWYsBtH7c1ppoFKCIPL92nLDk2fpPQ2bnGWVgPLU6AjLwAte+M3VGLkRD5q73ov
 3/Df3CQN/cpiSaLhrkFdU+NVS38YyITGo6ukTyZyquJvqqHIPFcImwvn4RJHyPFeWl
 G93NrdXks7+lg==
Message-ID: <sashiko-outbox-256656@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 02/10] stackdepot: add caller-owned stack trace fetching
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
In-Reply-To: <20261207133807.3175503-3-matt@readmodwrite.com>
References: <20261207133807.3175503-1-matt@readmodwrite.com>
 <20261207133807.3175503-3-matt@readmodwrite.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 13:45:51 +0000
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
- [Low] lib/tests: stackdepot_fetch_into_roundtrip() fails when depot is
  disabled
--

commit a8f7ca2bfcc6bf3164e4e4f3c0de22e3906ce07f
Author: Caleb Kan <ckan@cloudflare.com>

stackdepot: add caller-owned stack trace fetching

This commit adds stack_depot_fetch_into() to copy a stored stack trace
into a caller-owned buffer and introduces built-in KUnit tests for it.

> diff --git a/lib/tests/stackdepot_kunit.c b/lib/tests/stackdepot_kunit.c
> new file mode 100644
> index 0000000000000..c82fd5aef9a73
> --- /dev/null
> +++ b/lib/tests/stackdepot_kunit.c

[ ... ]

> +static void stackdepot_fetch_into_roundtrip(struct kunit *test)
> +{

[ ... ]

> +	KUNIT_ASSERT_EQ(test, stack_depot_init(), 0);
> +
> +	handle =3D stack_depot_save(entries, ARRAY_SIZE(entries), GFP_KERNEL);
> +	KUNIT_ASSERT_NE(test, handle, (depot_stack_handle_t)0);

[Severity: Low]
Does stackdepot_fetch_into_roundtrip() fail spuriously when stack depot is
disabled?

When booted with stack_depot_disable=3Don, stack_depot_init() still returns=
 0
because it exits early on stack_depot_disabled, while stack_depot_save()
returns 0 and trips KUNIT_ASSERT_NE().  Should this test skip via
kunit_skip() when stack depot is disabled?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207133807.3175=
503-1-matt@readmodwrite.com?part=3D2
