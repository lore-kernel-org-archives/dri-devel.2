Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41B56606A32D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 07:30:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fJIF7HHO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9DB4210FFD3;
	Wed,  9 Dec 2026 07:30:40 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 62D6A10FFD3
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 07:30:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3269C44357;
 Wed,  9 Dec 2026 07:30:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0377E1F00936;
 Wed,  9 Dec 2026 07:30:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796801434;
 bh=t/ANkDc79ZtmeuUKRZX1wgXMQiJqMOXOXVau7XjoIcc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=fJIF7HHOndJvs9vAxJAk7AeN7Q17ZprSYBro09VbQHfZJPlna+7812Cli0De1bUXr
 l0DFx49epOQr7/c2FBUmLuo7BVVzUzhB+h9APjdGsNCrl5JX29G/a7giE++QnOLsN6
 S5mEkFz6LHEN8rFySzeF0FSrfnG8sDUg6A1UFeF4xmVUEGs+uIMVfn3eHwCvJZUMDZ
 67Mj9t2FgJ41hU2+4izfCA4J+PmQL7q9CYVrs5AhTYbKUKAfCfF2J5s/unkbBFvOBD
 89HPmohENVHd+r5iiv5HquSgOaikv1CerHIlyZGZhcXugP0Htfm7geDgusZDNI75S0
 1deXI9AhVrltg==
Message-ID: <sashiko-outbox-258249@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/4] drm/vkms: add a KUnit test for the precomputed
 LUT table
To: "Oarora Etimis" <oaroraetimis@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261209-lut-v2-3-2011a8ad0c5f@gmail.com>
References: <20261209-lut-v2-0-2011a8ad0c5f@gmail.com>
 <20261209-lut-v2-3-2011a8ad0c5f@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 07:30:33 +0000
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
- [Low] drm/vkms: high-order kunit_kzalloc() in
  vkms_color_test_build_lut_table()
--

commit 2ced466bb9338644a96e303747aa49e982b5f37a
Author: Oarora Etimis <oaroraetimis@gmail.com>

drm/vkms: add a KUnit test for the precomputed LUT table

This commit adds a KUnit test case verifying that build_lut_table()
matches apply_lut_to_channel_value() across every channel and input
value for both a uniform LUT with distinct channels and the non-uniform
sRGB LUT.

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
Can this kunit_kzalloc() fail spuriously under memory fragmentation?

LUT_RESERVED * LUT_TABLE_ENTRIES * sizeof(*table) is 384 KiB, and
kunit_kzalloc() delegates directly to kmalloc_array() with no vmalloc()
fallback.  On 4 KiB page kernels that becomes an order-7 (512 KiB)
physically contiguous allocation, well above PAGE_ALLOC_COSTLY_ORDER.

Because DRM_VKMS_KUNIT_TEST is tristate and can be loaded on a live
fragmented system, this can stall in compaction or fail
KUNIT_ASSERT_NOT_NULL(test, table) even when non-contiguous memory is
available.

Using kvmalloc_array() (as vkms_crtc_init() does for the same table)
with kvfree() or a KUnit cleanup action avoids the high-order
contiguous allocation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-lut-v2-0-2=
011a8ad0c5f@gmail.com?part=3D3
