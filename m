Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA436606A33E
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 21:13:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H40G8V3h
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 591D010F691;
	Mon,  7 Dec 2026 21:13:18 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0816410F688
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 21:13:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 082D76244E;
 Mon,  7 Dec 2026 21:13:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A123A1F00A07;
 Mon,  7 Dec 2026 21:13:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796677990;
 bh=X5NRun21+x1cgqv1Mxadue3JlBLg2fAGdL9VFkUKlx8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=H40G8V3hJjaoEetRRk6tKFbYo5ExdZkdc5L2XwU4+0KUoBtpnWn7h2BW9hkdu2nKV
 eTaWHO8VEMukyiBgTD5faP2ea2Gf0Uhv3jCLa/LRJXDe3Fy3VO8s+XtgyPRHcYRUvH
 /ho64W6ai1WabtAYJjeE2VrZhm2jPLgJN2/TwOc62YlNj5eJqEKCNv9K8i7shTrNck
 h+2eB9YfmDJSpzFQMxBBo7fMuWTW9nn81vqtmorNHkQhRl5l5H+5HSlfBHDCaW6WJq
 muCED+EYZ3dTuZBKrAh9wk4BMO3y6L4VHrvuKz2pVRBdNAQp29pGX3mK/ftkcL80CL
 vZyCcLYnvhVlA==
Message-ID: <sashiko-outbox-255126@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5] drm/msm/dp: allow eDP sinks without DP_SINK_COUNT
To: "Vivek Kumar" <vk092kumar@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261207204710.1137745-1-vk092kumar@gmail.com>
References: <20261207204710.1137745-1-vk092kumar@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:13:10 +0000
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/msm/dp: missing Fixes trailer for sink_count regression
--

commit f666007c3f2b6aa9b09101e8718719d5b7aa9da3
Author: Vivek Kumar <vk092kumar@gmail.com>

> drm/msm/dp: allow eDP sinks without DP_SINK_COUNT
>
> Some eDP sinks, especially fixed-format eDP-to-HDMI bridge chips with
> no downstream AUX-capable panel behind them, do not report a non-zero
> DP_SINK_COUNT even though they participate normally in DPCD capability
> exchange and link training.
>
> Treating sink_count =3D=3D 0 as a permanent disconnect is valid for exter=
nal
> DisplayPort, but it breaks eDP probe/enable paths in
> msm_dp_display_prepare_link().
>
> Use drm_dp_read_sink_count_cap() in msm_dp_link_parse_sink_status_field()
> and set link->sink_count to 1 when the capability is not available.
>
> dp_panel.c has the same DP_SINK_COUNT read and is gated with
> drm_dp_read_sink_count_cap().
>
> Signed-off-by: Vivek Kumar <vk092kumar@gmail.com>

[Severity: Low]
This fixes a regression introduced when commit 5043357e75ba ("drm/msm/dp:
rework HPD handling") added the unconditional sink_count =3D=3D 0 check (la=
ter
moved into msm_dp_display_prepare_link() by commit ca16db3d18cf
("drm/msm/dp: break up dp_display_enable into two parts")).  Should this
include:

  Fixes: 5043357e75ba ("drm/msm/dp: rework HPD handling")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207204710.1137=
745-1-vk092kumar@gmail.com?part=3D1
