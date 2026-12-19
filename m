Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8733606A685
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 15:49:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bYdfPmbc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0612010F325;
	Sat, 19 Dec 2026 15:49:12 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A829A10F325
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 15:49:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 78E7D60625;
 Sat, 19 Dec 2026 15:49:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C70D1F000D9;
 Sat, 19 Dec 2026 15:49:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797695344;
 bh=T6Q3zU2mwI4qepWt0/jPEVQcutA0ONyUt7EOYs3zxLc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=bYdfPmbcJHujjkiPaVuZD8JXholMeMUhnN6W43exls7wiUMsY5BjLE0eChytjoKmU
 +PiYWkUdpYpvMtk3LP3y/wraA5a1kuzZL9rSbtR9rISTS2eybDJ3QgJ3KJfUfhh6Om
 hrYNW3LmOxm6L4/RWloeIZOQuzEhACHfS7jm4Jet39YrsKtKhM9Kn99lEKp1HAHedd
 FkVn6j1DBTf2WfiJgDlM7Y9eTfOssqyEMQIwDTk5ZUeSo+UO9UQV0NjuS3kWjhTvqw
 DLBSi9WWB4CVKzozMXRNmiVhZ3vI0ERV9nvdYUqDdFOjzLoaTWZS/3oQN9N2+RZjOH
 LvycirucDmbWw==
Message-ID: <sashiko-outbox-279614@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/ast: Do not use a slower mode-table entry than
 the display mode
To: =?utf-8?b?VHJ1bmcgTMOq?= <8@tle.id.au>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261219153815.78015-2-8@tle.id.au>
References: <20261219153815.78015-1-8@tle.id.au>
 <20261219153815.78015-2-8@tle.id.au>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 15:49:03 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/ast: missing Fixes trailer for ast_vbios_find_mode() refresh
  rate bug
--

commit b9cc04d06f84273127c5303d239c575e263dedc6
Author: Trung L=C3=AA <8@tle.id.au>

> drm/ast: Do not use a slower mode-table entry than the display mode
>
> The CRTC is programmed from the VBIOS mode tables. For a display mode,
> ast_vbios_find_mode() returns the entry of the mode's resolution with
> the highest refresh rate that does not exceed the mode's refresh rate.
> A mode with a refresh rate above all entries, or in between two of
> them, is therefore accepted and then displayed with the timings of a
> slower entry.
>
> A monitor's 1920x1080 mode at 120 Hz passes mode_valid and is displayed
> at 60 Hz, while userspace assumes 120 Hz. In the same way, 640x480 at
> 67 Hz from the established timings is displayed at 60 Hz. On a 4K
> monitor, the 120 Hz mode even comes first in the connector's mode list.
>
> Only return an entry with the mode's refresh rate. Allow for a
> difference of 1 Hz, as some entries are 1 Hz below the refresh rate
> that DRM calculates for the same mode. That's the 72 Hz entry for
> 640x480 at 73 Hz and the 84 Hz entries for modes at 85 Hz. Modes
> without such an entry now fail the CRTC's mode_valid and no longer
> show up in the connector's mode list.
>
> Signed-off-by: Trung L=C3=AA <8@tle.id.au>

[Severity: Low]
This fixes a bug where ast_vbios_find_mode() accepts display modes with a
higher refresh rate than the selected VBIOS table entry, originally
introduced in ast_get_vbios_mode_info().  Should this include:

  Fixes: 312fec1405dd ("drm: Initial KMS driver for AST (ASpeed Technologie=
s) 2000 series (v2)")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219153815.7801=
5-1-8@tle.id.au?part=3D1
