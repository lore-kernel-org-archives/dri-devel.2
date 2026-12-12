Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3D15606A327
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 05:41:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CiK2CV5H
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 47EF410E59F;
	Sat, 12 Dec 2026 05:41:07 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5B64810E39F;
 Sat, 12 Dec 2026 05:40:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 90CA8605E0;
 Sat, 12 Dec 2026 05:40:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B8391F00936;
 Sat, 12 Dec 2026 05:40:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797054008;
 bh=DkOZcRz/HcnHDNRNztNEFOQp+S2Yowaa1ISbEz/A1eM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=CiK2CV5HkoqOOhBSx+9vJIuEKYnn418Pa2YsG22BN4jbdgfksxFCvGAd0nVeYXSIk
 yw4W1OFIbwdUrkdEODtT0sQiiD/zQ0LZZ0aDKgodVnaOecD7SWN/DXE9TR8aiF+jEa
 IyBMoCAASQZarRHxSVkmt5t4+A7XRjVKCLJ+TX8YltrOSE133ZKbDlqOFa90oXzbr8
 o0si2cO63hG2DSlVnh8k68TDEExQjFDkwR2vYEPUJlApAwEL455y0Hm7FVz+unZgRL
 uANxjJ6xMzRAFdqnThFNif+Gd+qSScX1ZuqGEMkMdU2NDc5lBlethvOA5EkxpFGDjd
 8gs2WOziB2lqQ==
Message-ID: <sashiko-outbox-265099@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 4/5] drm/i915/dp: Always write the HDR content luminance
To: "Yitian Shao" <fighters390@qq.com>, intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <tencent_E4D6522889281DC8E42E22E1D9F98EDF1B05@qq.com>
References: <20261212052039.217059-1-fighters390@qq.com>
 <tencent_E4D6522889281DC8E42E22E1D9F98EDF1B05@qq.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 05:40:07 +0000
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
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/i915/dp: missing Fixes trailer for b0944c983d27
--

commit 720687d4682aab9c85e50b0bd77dafa15dd058d7
Author: Yitian Shao <fighters390@qq.com>

> drm/i915/dp: Always write the HDR content luminance
>
> intel_dp_aux_write_content_luminance() skips the DPCD write when the
> encoder cannot send a gamut metadata SDP. That is backwards: the DPCD
> register is what the AUX HDR interface uses on those platforms.
>
> Drop the check instead of inverting it. INTEL_EDP_HDR_TCON_SDP_OVERRIDE_A=
UX
> already tells the TCON whether to use the SDP or the DPCD value, so the
> write is harmless where the SDP takes precedence.
>
> Tested-by: Daniel Green <danielgreenhome@gmail.com>
> Signed-off-by: Yitian Shao <fighters390@qq.com>

[Severity: Low]
This fixes an inverted check introduced when AUX-based HDR backlight
support was added.  Should this include:

  Fixes: b0944c983d27 ("drm/i915/dp: Enable AUX based backlight for HDR")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_10E2BC032D2=
F921CD3B34C4022309F09EE09@qq.com?part=3D4
