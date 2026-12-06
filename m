Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8696606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 19:38:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DrAGWGaE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 51E0D10E624;
	Sun,  6 Dec 2026 19:38:35 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EB2EC10E624
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 19:38:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 061C8618A5;
 Sun,  6 Dec 2026 19:38:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0E731F0092B;
 Sun,  6 Dec 2026 19:38:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796585907;
 bh=hCHor/EjKhXzLWPQ+1NNDM30AUL8lv81JKDMuKLnWJU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=DrAGWGaEYGqedGsCLHV0ia43lpkK29fsXlSjJB4p4ziQXLwEgevhbX6bOjUYA2/Bd
 CfQGRn1MYYeHMk61ujLJmNy6CsB23CJkcr04eRL2SthA+OMkrYfcoWpGOGe7hGxbNl
 XcHXClHiemeRc5GipwGYDRcGllJOfSXBPvuF9EFWYtwDqCc5Zv2k71fLWR+ZJP7A3C
 Pl2b5ElGdTvmPbnSMCi2vD0pJTEureY/54/wFKSZtQiuCo2+7v6e8jUDVbp93Al1tV
 BRBB5BN8pgk/UtOzaftxw3Xz9GAlyKHd3+UyHUmTAQZ9HeZDDq9PINLQztkESltKx5
 Ssj3tRGanHl1Q==
Message-ID: <sashiko-outbox-252795@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/4] drm/msm/dp: manage HPD_REFTIMER across AUX
 enable and disable
To: "Robert Ijtsma" <robertijtsma@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261206-drm-msm-dp-aux-resume-v4-2-d5de744e8e45@gmail.com>
References: <20261206-drm-msm-dp-aux-resume-v4-0-d5de744e8e45@gmail.com>
 <20261206-drm-msm-dp-aux-resume-v4-2-d5de744e8e45@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 19:38:27 +0000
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/msm/dp: inaccurate Fixes tag citing cd198caddea7
--

commit 3ef5295b580d19cb89076d0982bab90a8dce1478
Author: Robert Ijtsma <robertijtsma@gmail.com>

> drm/msm/dp: manage HPD_REFTIMER across AUX enable and disable
>
> DP_DP_HPD_REFTIMER_ENABLE clocks the 1us reference timer used by hardware
> AUX transaction timeouts as well as internal HPD debounce. Currently it is
> only enabled in msm_dp_aux_hpd_enable() and cleared in
> msm_dp_aux_hpd_disable().
>
> On platforms using an external HPD bridge (such as Microsoft Surface Pro X
> / SC8180X), msm_dp_aux_hpd_enable() is never called, leaving the reference
> timer disabled after runtime PM or s2idle power collapse. Conversely,
> msm_dp_aux_hpd_disable() runs before AUX host teardown and stops the timer
> while AUX transactions may still be issued.
>
> Since msm_dp_aux_init() always precedes msm_dp_aux_hpd_enable() and
> msm_dp_aux_deinit() always follows msm_dp_aux_hpd_disable(), move
> DP_DP_HPD_REFTIMER_ENABLE management into msm_dp_aux_enable() and
> msm_dp_aux_disable().
>
> Fixes: cd198caddea7 ("drm/msm/dp: Rely on hpd_enable/disable callbacks")
> Fixes: a8e981ac2d0e ("drm/msm/dp: enable HDP plugin/unplugged interrupts =
at hpd_enable/disable")
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>

[Severity: Low]
Should the Fixes tag for cd198caddea7 ("drm/msm/dp: Rely on
hpd_enable/disable callbacks") be dropped?

That commit only toggled dp_display->internal_hpd in the HPD callbacks.
dp_display_config_hpd() and dp_pm_resume() still enabled
DP_DP_HPD_REFTIMER_ENABLE unconditionally, and nothing cleared it.

Commit a8e981ac2d0e ("drm/msm/dp: enable HDP plugin/unplugged interrupts
at hpd_enable/disable") introduced both halves of the regression by moving
DP_DP_HPD_REFTIMER_ENABLE into dp_bridge_hpd_enable()/disable().  Keeping
only that Fixes tag avoids targeting unaffected stable kernels.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-drm-msm-dp=
-aux-resume-v4-0-d5de744e8e45@gmail.com?part=3D2
