Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A00C606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 00:43:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kvu8wgxq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 73B0610EB07;
	Sat,  2 Jan 2027 00:43:37 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5A1B110EB26
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 00:43:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 16BBC431FE;
 Sat,  2 Jan 2027 00:43:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAB591F000CA;
 Sat,  2 Jan 2027 00:43:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798850611;
 bh=nIK5AeIq0vq1wZVtOUO1J4+CvCtCxQ5j+aCF8egJHdw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=kvu8wgxqiJfnXK9xaZr1ml8Z/9reKXLpf3hdoFFcPRbhG68DkXPGjN7ngGx45EGuk
 FxunEJ0CYEWb78aKvzUdjcdDu8Yuj5JmRWjwzPDp4Z5kl/WzL2xDyYRD3BHDhMDGMN
 2gtlotXr1ey6l8OQW5MlBk13RSSnyaD6xcB2jOmMeSpfux6ZzLfsM5mD+eRoQ6Na9i
 dnNlUB11zMTeuXvjyO4XWcs91hV8+Bhk70kf7uOlj3ezdyvK4GGX+j74+gg4CRgsuE
 8/+pF9XD241Ky2c8zprmhz/dCOB7nFxdZNfl12TvUon8wDS4/Iy5rBZMyn/aTOCgks
 SSOSOH5RFg3/A==
Message-ID: <sashiko-outbox-295101@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/mediatek: ovl: enable SMI ID on MT8173
To: "Alex Novak" <alx.linux.dev@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20270102-mt8173-disp-qos-v1-1-7e7a764fc3d4@gmail.com>
References: <20270102-mt8173-disp-qos-v1-0-7e7a764fc3d4@gmail.com>
 <20270102-mt8173-disp-qos-v1-1-7e7a764fc3d4@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 00:43:30 +0000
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
- [Low] drm/mediatek: ovl: duplicate mt8167 and mt8173 driver_data
  structs
--

commit 08a55ca3e2b6778dc74d51a1743a9e93d7055c1e
Author: Alex Novak <alx.linux.dev@gmail.com>

drm/mediatek: ovl: enable SMI ID on MT8173

This commit sets smi_id_en to true in mt8173_ovl_driver_data so that
MT8173 OVL transactions enable SMI ID tagging in DISP_REG_OVL_DATAPATH_CON.

> diff --git a/drivers/gpu/drm/mediatek/mtk_disp_ovl.c b/drivers/gpu/drm/me=
diatek/mtk_disp_ovl.c
> index efa19d02ccc14..ea6eb4da0a090 100644
> --- a/drivers/gpu/drm/mediatek/mtk_disp_ovl.c
> +++ b/drivers/gpu/drm/mediatek/mtk_disp_ovl.c
> @@ -685,6 +685,7 @@ static const struct mtk_disp_ovl_data mt8173_ovl_driv=
er_data =3D {
>  	.gmc_bits =3D 8,
>  	.layer_nr =3D 4,
>  	.fmt_rgb565_is_0 =3D true,
> +	.smi_id_en =3D true,
>  	.blend_modes =3D BIT(DRM_MODE_BLEND_COVERAGE),
>  	.formats =3D mt8173_formats,
>  	.num_formats =3D ARRAY_SIZE(mt8173_formats),

[Severity: Low]
Can mt8167_ovl_driver_data be removed now that it is identical to
mt8173_ovl_driver_data?

Commit e1c3bc324407 ("drm/mediatek: ovl: Add specific entry for mt8167")
split mt8167_ovl_driver_data out solely to set smi_id_en.  With both
structs now identical, pointing mediatek,mt8167-disp-ovl in
mtk_disp_ovl_driver_dt_match at mt8173_ovl_driver_data avoids drift.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102-mt8173-dis=
p-qos-v1-0-7e7a764fc3d4@gmail.com?part=3D1
