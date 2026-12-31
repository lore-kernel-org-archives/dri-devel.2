Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E88ED606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 01:22:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GnQuBr3d
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 54AD710E12D;
	Thu, 31 Dec 2026 01:22:07 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7199410EE83
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 01:22:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 219A94340C;
 Thu, 31 Dec 2026 01:22:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E60B81F000DA;
 Thu, 31 Dec 2026 01:22:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798680121;
 bh=NOIbnHDHNGpKdudqY3aW6KvzSWEDVCIFpL0JyXSoHCY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=GnQuBr3d2qYiF9ALuSqOzGn+CUjbmrPVfVX0K+45xYbyptl0AFJecGj2SoEERdwML
 cNVMTI5ex7hHhr1RPbd+YaAYvPYX+rrLfSNbhfCBg4TY8obG4MECCT2JXo1+BBq8vT
 yhNXsIs1Qvpj5WqmT+xe3hpCUIi7Vzuh3tpUh+8B52ELpekZ4xwJsNeYXdmDweqeS1
 jWi64Tp0wNKuItkVlFAT8ZcKkPeR6jCdFHec8F/ijOR1pz9jJM/s2ZH+n1yxAjkPdm
 zALFhYMT8xKGA/l0JvltehuQhQiy+9ia20ZHI4XPRC20KijYzZ++8lzQUy/xg5eRg9
 ZdaxFYaIngDdQ==
Message-ID: <sashiko-outbox-293462@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 08/11] drm/tests: Add KUnit tests for HF-VSIF helpers
To: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261231-hdmi21-allm-v1-8-e7318ba37732@collabora.com>
References: <20261231-hdmi21-allm-v1-0-e7318ba37732@collabora.com>
 <20261231-hdmi21-allm-v1-8-e7318ba37732@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 01:22:00 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/tests: unsafe pointer cast in hdmi_infoframe_unpack() calls
--

commit b78884e55cfc423bd8fc89cbdcf52b8e8b8a3313
Author: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

drm/tests: Add KUnit tests for HF-VSIF helpers

This commit adds a KUnit test suite under drivers/gpu/drm/tests/ covering
initialization, validation, packing, and unpacking of HDMI Forum Vendor
Specific InfoFrames (HF-VSIF).

> diff --git a/drivers/gpu/drm/tests/drm_hdmi_infoframe_test.c b/drivers/gp=
u/drm/tests/drm_hdmi_infoframe_test.c
> new file mode 100644
> index 0000000000000..be541507206c4
> --- /dev/null
> +++ b/drivers/gpu/drm/tests/drm_hdmi_infoframe_test.c
> @@ -0,0 +1,353 @@

[ ... ]

> +static void drm_test_hdmi_forum_pack_3d_frame_packing(struct kunit *test)
> +{
> +	struct hdmi_forum_vendor_infoframe in, out;
> +	union hdmi_vendor_any_infoframe any =3D { 0 };

[ ... ]

> +	/* Round-trip through any_infoframe_unpack via hdmi_infoframe_unpack().=
 */
> +	ret =3D hdmi_infoframe_unpack((union hdmi_infoframe *)&any, buf, sizeof=
(buf));

[Severity: Low]
Is it safe to cast &any from union hdmi_vendor_any_infoframe * to
union hdmi_infoframe * here and in the other seven hdmi_infoframe_unpack()
calls in this file?

hdmi_infoframe_unpack() expects a union hdmi_infoframe * sized for any
infoframe type.  This is harmless today only because the vendor sub-union
is currently the largest member, but it would become a stack overflow if
another member grows larger or if hdmi_infoframe_unpack() zeroes *frame.

Declaring union hdmi_infoframe frame =3D { 0 }; and accessing frame.vendor
avoids the cast and matches the API contract.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-hdmi21-all=
m-v1-0-e7318ba37732@collabora.com?part=3D8
