Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A923B606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 23:24:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ThrtPDfZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DC8A110E778;
	Fri, 25 Dec 2026 23:24:50 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7FB0610E778
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 23:24:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7F33360D5E;
 Fri, 25 Dec 2026 23:24:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 252F31F000D9;
 Fri, 25 Dec 2026 23:24:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798241083;
 bh=IJ1o9w7RpTmbACYsbHHm0UdbjYBB86HwBI9Quy/FB0c=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ThrtPDfZ0IuD16FtPQ6Pp6pdTjfGO6cq5jTflKZshAyelK5heN2BfcPytvdkFlD/V
 gbwhrAmLIabyV5inukTP+s3pvB0Oe/Z6lZ6fdGZzfJlwhn+d/D5WhlnM3i6z35eA+Q
 qOpHGqKf3pGTjrbNqevJqvfSheVF3w8EzUwZTpVjxwrtdmesGxXlnA93R9PuJfPydA
 5serLwHtfJM9xjSlVYk7hcaSftbIap8uUXdon6tGmUxPR4J5eKJpNP7GyNce9gi1sm
 1qT8SUOL1NQ0r8W0lDnNPHRYwoc53OSpliC9iokQrioWGUihbHMfrA5W4iUzjnvVgv
 2+jyAEy9UsCHA==
Message-ID: <sashiko-outbox-288518@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/3] drm/vkms: Add KUnit tests for packed RGB
 writeback conversions
To: "Sidharth Saha" <ssaha2000@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261225-rgb565-test-v3-1-9415d61c3173@gmail.com>
References: <20261225-rgb565-test-v3-0-9415d61c3173@gmail.com>
 <20261225-rgb565-test-v3-1-9415d61c3173@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 23:24:42 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/vkms: unaligned u8 buffer passed to __le16 writers in
  KUnit test
--

commit ed6de99c191b10316f8726fa581e2f28a7fbd874
Author: Sidharth Saha <ssaha2000@gmail.com>

drm/vkms: Add KUnit tests for packed RGB writeback conversions

This commit exports the RGB565, BGR565, RGB332, and BGR233 writeback
converters for KUnit and adds a table-driven test exercising them.

> diff --git a/drivers/gpu/drm/vkms/tests/vkms_format_test.c b/drivers/gpu/=
drm/vkms/tests/vkms_format_test.c
> index bbb1ad18c99ff..0cbd524711c27 100644
> --- a/drivers/gpu/drm/vkms/tests/vkms_format_test.c
> +++ b/drivers/gpu/drm/vkms/tests/vkms_format_test.c
> @@ -265,8 +265,97 @@ KUNIT_ARRAY_PARAM(yuv_u16_to_argb_u16, yuv_u16_to_ar=
gb_u16_cases,

[ ... ]

> +static void vkms_format_test_argb_u16_to_packed(struct kunit *test)
> +{
> +	const struct packed_write_case *c =3D test->param_value;
> +	__le16 expected =3D cpu_to_le16(c->expected);
> +	u8 out[2] =3D {};
> +
> +	c->write(out, &c->in);
> +
> +	KUNIT_EXPECT_MEMEQ(test, out, &expected, c->width);
> +}

[Severity: Medium]
Can passing the 1-byte-aligned stack buffer out to c->write() cause an
unaligned access?

argb_u16_to_RGB565() and argb_u16_to_BGR565() cast out_pixel directly to
__le16 * and perform a 16-bit store.  Because u8 out[2] only requires
1-byte alignment, the compiler may place it at an odd stack address,
triggering CONFIG_UBSAN_ALIGNMENT failures or an alignment fault on
strict-alignment architectures.

Aligning out to __alignof__(__le16) avoids the unaligned store.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-rgb565-tes=
t-v3-0-9415d61c3173@gmail.com?part=3D1
