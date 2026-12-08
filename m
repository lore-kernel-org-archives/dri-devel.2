Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FEA1606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:57:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qax///lY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5C4AC10E74D;
	Tue,  8 Dec 2026 15:57:38 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 41FB810E74D
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 15:57:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1F44D452D4;
 Tue,  8 Dec 2026 15:57:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E88DF1F00A04;
 Tue,  8 Dec 2026 15:57:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796745452;
 bh=t+2jsGKQ6jMWoAO9gbLCCLene+NA7Lm8BwoTZ/pE+vk=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Qax///lY0Aj4Cfl6BqnxPqBEqSM/s8gT7afQEHg/gR45ZkuZWTYWM5Ybkb7nAwAuW
 cktW7+W0l4iXPPRXFn0B0vVCBcgrbo1VXWnxxg2SPKZeyLV73+nwIjUXqVRAxkmW/D
 twJjKBCYrs4CiRyu4yQkKOrZAxugYK6P6LHGVlJy5OLl60YA4xjjDC0UeXJd11g/M0
 481ZV9qm1OQchRdDHuXnVZzDWWre97yrtvfVQCzOgdzBVYwgMiqG+uCLx17285MEyn
 +riGkdoHhhEk7+d/2J2/2N4CuwPt3c+zUCvq8PMfNvGPf+5V7vL+i3TBxIqpC06ylh
 03JViAMPg79yA==
Message-ID: <sashiko-outbox-256963@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/tests: connector: Check property value in connector
 state
To: "Karthik Sarvan" <karthiks1mail@gmail.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261204171149.53209-1-karthiks1mail@gmail.com>
References: <20261204171149.53209-1-karthiks1mail@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 15:57:31 +0000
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
- [Medium] drm/tests: missing export for drm_atomic_get_property()
  breaks modular build
--

commit 007165f088b2c61a838f4003c692adf984e3f9d6
Author: Karthik Sarvan <karthiks1mail@gmail.com>

drm/tests: connector: Check property value in connector state

This commit creates an initial connector state in
drm_test_drm_connector_dynamic_init_properties() and checks non-immutable
atomic property values against it using drm_atomic_get_property().

> diff --git a/drivers/gpu/drm/tests/drm_connector_test.c b/drivers/gpu/drm=
/tests/drm_connector_test.c
> index 2856294bafdae..a59d82be81fc3 100644
> --- a/drivers/gpu/drm/tests/drm_connector_test.c
> +++ b/drivers/gpu/drm/tests/drm_connector_test.c
> @@ -285,7 +285,20 @@ static void test_connector_property(struct kunit *te=
st,
>  	KUNIT_EXPECT_EQ(test, ret, 0);
>  	KUNIT_EXPECT_EQ(test, val, 0);
> =20
> -	/* TODO: Check property value in the connector state. */
> +	if (!(prop->flags & DRM_MODE_PROP_IMMUTABLE)) {
> +		struct drm_modeset_acquire_ctx ctx;
> +		uint64_t state_val =3D U64_MAX;
> +
> +		drm_modeset_acquire_init(&ctx, 0);
> +		ret =3D drm_modeset_lock(&connector->dev->mode_config.connection_mutex=
, &ctx);
> +		if (!ret)
> +			ret =3D drm_atomic_get_property(&connector->base, prop, &state_val);

[Severity: Medium]
Does calling drm_atomic_get_property() break modular builds when
CONFIG_DRM_KUNIT_TEST=3Dm?

drm_atomic_get_property() in drivers/gpu/drm/drm_atomic_uapi.c is not
exported, so modpost fails with an undefined reference when building
drm_connector_test.ko.  Adding EXPORT_SYMBOL_FOR_TESTS_ONLY() there, like
drm_mode_obj_find_prop_id() does, would fix the modular build.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204171149.5320=
9-1-karthiks1mail@gmail.com?part=3D1
