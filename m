Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC17F606A327
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 17:47:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JjA8NlFZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 28A5F10E02D;
	Sun, 13 Dec 2026 17:47:00 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 12FC810E0FD;
 Sun, 13 Dec 2026 17:46:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id F379B60CFB;
 Sun, 13 Dec 2026 17:46:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8586B1F00936;
 Sun, 13 Dec 2026 17:46:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797184012;
 bh=tZ+f2s/H1fd2azLIvk6GTs93P9ALB60U1qzckYOjyO8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=JjA8NlFZZS26k+KSQu+qW3FjAUBWi8l9UEyjrf6ZLhB23BqP77r/RdMqEM33vnwuF
 +QNVTpPdi4/3/YAAFngdo6VYfbRZI4/8Dz96q+ZSa/BLa/HQb2H5Hg2rhucmfzrA4p
 j9P6vcsoHxSPkHBjqfYuTqOirv8gy0s0uAfxQm28dXxLMNBFsC5uHwfVfWnS7B9/0B
 uHfoUD4aY+2upujZ91UQlh1BIdm7khXocxLNbX4IroE2EHBdffKXsUPbnphWWyBrsz
 tPnrnwLnc6PPMBJSP9TsvWCJS7XbMjtc0L24AogTDhnyrGZq1Se3FjEBPPq6fDGw8K
 c4JwczYR6Z5BA==
Message-ID: <sashiko-outbox-267121@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] drm/i915/pps: Use the eDP power-up limit for
 cold AUX probing
To: "Graham Mainwaring" <graham@mhn.org>, intel-gfx@lists.freedesktop.org
Cc: intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261213014101.9920-3-graham@mhn.org>
References: <20261213014101.9920-1-graham@mhn.org>
 <20261213014101.9920-3-graham@mhn.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 17:46:52 +0000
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/i915/pps: bxt_initial_pps_idx() skips BIOS VDD cleanup on
  unusable PPS
--

commit ae6200b1608b355c7bc11dec3d77bbbf4310014a
Author: Graham Mainwaring <graham@mhn.org>

drm/i915/pps: Use the eDP power-up limit for cold AUX probing

During eDP initialization, if panel power is off and the VBT does not
provide a power-up delay, this commit waits at least the 210 ms eDP
T1+T3 upper limit before initial AUX access.

> After correcting PPS selection on a Dell Precision 5680, the
> backlight can come on while the panel remains black.

[Severity: Medium]
Does commit "drm/i915/pps: Skip unusable sequencers in the fallback scan"
leave BIOS-enabled EDP_FORCE_VDD permanently asserted on an unusable PPS 1?

drivers/gpu/drm/i915/display/intel_pps.c:bxt_initial_pps_idx() {
    ...
	if (!intel_pps_is_valid(display, pps_idx) ||
	    pps_in_use(intel_dp, pps_idx))
		continue;
    ...
}

On an ICP-ADP PCH system with a dual-eDP VBT where early VBT parsing leaves
backlight.controller at -1, PPS 0 is already in use, and BIOS left
EDP_FORCE_VDD enabled on an unmuxed PPS 1 (ICP_SECOND_PPS_IO_SELECT
cleared), all three fallback scans in pps_initial_setup() now return -1.

Because pps_initial_setup() returns -EBUSY instead of -ENODEV,
intel_pps_init() skips pps_vdd_init() and intel_edp_init_connector() jumps
to out_fini_panel instead of out_vdd_off.  This regresses commit
ba21bb24810f ("drm/i915: Reject unusable power sequencers") by never
adopting and clearing EDP_FORCE_VDD on PPS 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213014101.9920=
-1-graham@mhn.org?part=3D2
