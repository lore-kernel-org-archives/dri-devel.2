Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C6A6606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 05:42:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OlntUN7U
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8627210E65F;
	Sat, 12 Dec 2026 05:42:40 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F215C10E65F;
 Sat, 12 Dec 2026 05:42:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 75326601CC;
 Sat, 12 Dec 2026 05:42:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E3611F00936;
 Sat, 12 Dec 2026 05:42:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797054154;
 bh=sxuCQzVUJc/10VU9Ax9khcKyCHMtgYUvouLki16bSgE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=OlntUN7U8i1l2ckf0gN1mEE4tM0QG9dPDI9QCe24s+vrs/IYBwPgfdkdCMjz6isgO
 YKw1RMj9456dJEuUmkeQMK/Q5zFpS/IXlwAe0htyTY5GH+d1exzSDKqiYKdBgs9X9s
 iGbpJ1b+FKETjzPLH67RiJCxco1ACCzN3B4tshESyPWgCCADS7BAsTTZJS7cNfd238
 p00mWYo43snvCYPSNlg60R6gH+Sza1F1oYLzfaSHQTloB24vFb2BoioYv3tmIoBjkR
 TzOVkgPKqKEbYct6QgVhxpB4Y4Xm1MGX2Lph5rkm1Pe9DDf9gdWYhCNAg3EWWbDCje
 8eIyswmR6dsfQ==
Message-ID: <sashiko-outbox-265103@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 5/5] drm/i915/display: Force a full modeset on HDR
 metadata change
To: "Yitian Shao" <fighters390@qq.com>, intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <tencent_22046F294BE6A4FA7431138988D067CCBB07@qq.com>
References: <20261212052039.217059-1-fighters390@qq.com>
 <tencent_22046F294BE6A4FA7431138988D067CCBB07@qq.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 05:42:33 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/i915/display: missing Fixes trailer for HDR fastset
  regression
--

commit 76bd488ff3a4e620e5b66c378d4c607e80d43ad9
Author: Yitian Shao <fighters390@qq.com>

> drm/i915/display: Force a full modeset on HDR metadata change
>
> intel_digital_connector_atomic_check() flags mode_changed when the HDR
> metadata changes. intel_crtc_check_fastset() then clears that flag again
> when the pipe configuration compares equal to the old one, and the fastset
> comparison ignores the infoframes entirely. A metadata-only change is
> therefore downgraded to a fastset, and intel_dp_aux_hdr_enable_backlight()
> never runs. That function also sets up the PQ decode and the segmented
> backlight, so switching between PQ and SDR without touching the rest of
> the mode leaves the TCON in its previous state.
>
> Flag connectors_changed instead of mode_changed for connectors that use
> the Intel AUX HDR interface. connectors_changed is not cleared by the
> fastset check, so such a commit always results in a full modeset and the
> TCON is reprogrammed with the new metadata.
>
> Proper fastset support for the AUX HDR interface can be added later.
>
> Suggested-by: Ville Syrj=C3=A4l=C3=A4 <ville.syrjala@linux.intel.com>
> Signed-off-by: Yitian Shao <fighters390@qq.com>

[Severity: Low]
This fixes a regression introduced when intel_pipe_config_compare()
started skipping PIPE_CONF_CHECK_INFOFRAME(drm) during fastsets.  Should
this include:

  Fixes: 82ab75c4520c ("drm/i915/display: Allow fastset for change in HDR i=
nfoframe")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_10E2BC032D2=
F921CD3B34C4022309F09EE09@qq.com?part=3D5
