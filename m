Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC15D606A32D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 07:38:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aOgUSQOS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 34A0E10E0DE;
	Wed,  9 Dec 2026 07:38:01 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EB5A510E0DE
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 07:37:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 90A8A42A3B;
 Wed,  9 Dec 2026 07:37:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 615E81F0092B;
 Wed,  9 Dec 2026 07:37:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796801874;
 bh=Gug7t5ZPu6BXvGOi6+JVPeSYH6TIu6zg7ijsP4Ihg3g=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=aOgUSQOSqXOgRYQvs0BSlrG3SMJq+kjfZHz7D4UHQoYMVFsknA0d7UNaZkqt5qJN3
 I9U3LUMF0Z9wUWtyGmyC5kp6nUl2ryiasPuDtbJ0/nNrm6NriVaEOWkAoaTRGXe0rq
 iUcqCUZjtdh1WWRzrpCxMWKuFRH/mRkjo/+HLWI8x34ApFNFKg2AYFbNhrEt9gw2fI
 OTwqVFMorEpIQcXAU0lzNlgzwojKmaLoEyezrGgsdl/Ed9ZfFOQEumAd48Ij8xvHtQ
 a7fj5k3vOUzG9nqCpzCM2i71rJR7VOTeKrZWjEUfPFiALdG3zbEQzFvu3XmHcsTDiD
 kO8BPqostAH7Q==
Message-ID: <sashiko-outbox-258271@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND v2 3/4] drm/vkms: add a KUnit test for the
 precomputed LUT table
To: "Oarora Etimis" <oaroraetimis@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261209-lut-v2-3-38e1ed2ce47c@gmail.com>
References: <20261209-lut-v2-0-38e1ed2ce47c@gmail.com>
 <20261209-lut-v2-3-38e1ed2ce47c@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 07:37:53 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/vkms: order-7 kunit_kzalloc() in
  vkms_color_test_build_lut_table()
--

commit 66c72c3fc5990bb40a95ff9efb1bbef173c27b93
Author: Oarora Etimis <oaroraetimis@gmail.com>

drm/vkms: add a KUnit test for the precomputed LUT table

This commit adds a KUnit test case verifying that build_lut_table() matches
apply_lut_to_channel_value() across all channels and values for a 4-entry
uniform LUT and the non-uniform sRGB LUT.

> diff --git a/drivers/gpu/drm/vkms/tests/vkms_color_test.c b/drivers/gpu/d=
rm/vkms/tests/vkms_color_test.c
> index c3c61037cb711..b2151b92b2781 100644
> --- a/drivers/gpu/drm/vkms/tests/vkms_color_test.c
> +++ b/drivers/gpu/drm/vkms/tests/vkms_color_test.c

[ ... ]

> +static void vkms_color_test_build_lut_table(struct kunit *test)
> +{
> +	const struct vkms_color_lut *luts[] =3D {
> +		&test_distinct_lut,
> +		&srgb_eotf,
> +	};
> +	u16 *table;
> +	int l;
> +
> +	table =3D kunit_kzalloc(test, LUT_RESERVED * LUT_TABLE_ENTRIES * sizeof=
(*table),
> +			      GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_NULL(test, table);

[Severity: Low]
Can kunit_kzalloc() fail unnecessarily here under memory fragmentation?

LUT_RESERVED * LUT_TABLE_ENTRIES * sizeof(*table) is 384 KiB.  Because
kunit_kzalloc() uses kmalloc_array() with no vmalloc() fallback, it requests
an order-7 physically contiguous allocation (above PAGE_ALLOC_COSTLY_ORDER),
which can return NULL and abort the test on a fragmented system.

The table is only indexed by the CPU, and vkms_crtc_init() already allocates
it with kvmalloc_array().  Using kvmalloc_array() with kvfree() would avoid
the high-order contiguous allocation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-lut-v2-0-3=
8e1ed2ce47c@gmail.com?part=3D3
