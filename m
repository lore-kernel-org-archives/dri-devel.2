Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0DB1606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 02:29:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fxPIVmQ5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 231EF10E2A8;
	Tue,  8 Dec 2026 02:29:23 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8526210E2A8
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 02:29:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 299C544224;
 Tue,  8 Dec 2026 02:29:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE8291F0092B;
 Tue,  8 Dec 2026 02:29:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796696956;
 bh=UqqTLL/N7trZOSOnd0uadqRJtnmn3PyIuk6l0LDWDfo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=fxPIVmQ5DrtpKbzzz4Twj+/K2fQvLZ0EJ1hrSj0DlQ1iFn9mvX+pES/F1xrUs0hAa
 K81o+lAkEkiSUoCYxFDEcb1HEQCX47A9B/mYnLyfBlZqwneoL6sgwHiazeWDv0JJUd
 9/hrM8PJE/OtA6ZbpD+ELB27W+/Uv1VjZ/3/ex6DCNfC7toLJt5U/wDESpav/1epSM
 UWAB5nnTVMDgA9/cVM9Gl58/O+3wuenQNL4NnZt40KTsjHiP39SOrTQGCoQ2egOM+d
 XL8R2XvVh+US4DiGpNOd6P8W5XAwi6jN3PPlOI/U4st4H5Ej+9XtSgVAYemN8GdR80
 d87WBPvCN+oEg==
Message-ID: <sashiko-outbox-255638@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/msm/dsi: phy 7nm: derive the lane config from
 data-lanes
To: "Jiekai He" <i@seaslug.moe>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <010601a25368ec07-187dc562-10ef-44ec-a7bf-006b407a4154-000000@ap-northeast-1.amazonses.com>
References: <010601a2532611b4-0cff4d13-d346-4ae5-951c-80d5b98ae680-000000@ap-northeast-1.amazonses.com>
 <010601a25368ec07-187dc562-10ef-44ec-a7bf-006b407a4154-000000@ap-northeast-1.amazonses.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 02:29:15 +0000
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/msm/dsi: commit message contradicts diff on 0x21/0x84 and
  lane enable
--

commit 5a7c615a5e68e49ecb38bc1f330d93e9aeb460c0
Author: Jiekai He <i@seaslug.moe>

drm/msm/dsi: phy 7nm: derive the lane config from data-lanes

This commit forwards the parsed DT data-lanes mapping in
struct msm_dsi_phy_clk_request and computes REG_DSI_7nm_PHY_CMN_LANE_CFG0/1
from it in dsi_7nm_phy_enable() instead of writing fixed 0x21/0x84 values.

Link: https://lists.freedesktop.org/archives/dri-devel/2026-November/616987=
.html
Link: https://github.com/LineageOS/android_kernel_samsung_sm8250/blob/linea=
ge-24.0/techpack/display/msm/dsi/dsi_phy_hw_v4_0.c#L146-L154

> The 0x21/0x84 constants the driver writes today are the four-lane identity
> map. That only happens to match a link whose data-lanes are exactly
> <0 1 2 3> or <0 1 2>; a three-lane C-PHY link (Novatek NT36523 here,
> data-lanes =3D <0 1 2>) needs LANE_CFG1 =3D 0x04 so lane 3 is left disabl=
ed,
> and a sub-four-lane link wired onto physical lanes 2/3 needs those lanes
> enabled instead of 0/1. Deriving the value from the actual data-lanes map
> covers both, while four-lane links keep 0x21/0x84.

[Severity: Low]
Is this paragraph accurate about what 0x21/0x84 matched and what
LANE_CFG0/1 controls?

Saying 0x21/0x84 matches data-lanes =3D <0 1 2> contradicts both the
following clause and dsi_7nm_phy_enable(), which computes lane_cfg1 =3D 0x04
for three lanes; 0x21/0x84 only matches <0 1 2 3>.

In addition, deriving LANE_CFG0/1 only changes logical-to-physical routing
and does not enable physical lanes 2/3.  dsi_7nm_phy_enable() hardcodes
REG_DSI_7nm_PHY_CMN_LANE_CTRL0 to 0x1f for D-PHY (all four data lanes
already enabled) and 0x17 for C-PHY (physical lane 3 remains disabled even
if routed in LANE_CFG0/1).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/010601a25368ec07-18=
7dc562-10ef-44ec-a7bf-006b407a4154-000000@ap-northeast-1.amazonses.com?part=
=3D1
