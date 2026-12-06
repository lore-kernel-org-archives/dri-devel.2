Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA748606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 14:53:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BTTesEwQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3503810E324;
	Sun,  6 Dec 2026 14:53:32 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6285F10E324
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 14:53:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 95EB1609DC;
 Sun,  6 Dec 2026 14:53:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F5161F0093B;
 Sun,  6 Dec 2026 14:53:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796568804;
 bh=biVUVu52xWtMxL2GF4ea4SSz3OeArmfZP7sLP/Mhxuo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=BTTesEwQS+E62HmErqXMJYXgHiBIsR1iuepB+EtGKkkePhGwHAtMfX4KxpCi/JEKV
 eH4M4LqaRoQVr9bhJdQ6eTmfogJ+ZoqA7TzOgcvJlgcsbToAf8WqTig339GuE5svhO
 SMdmDEXPgBdz3gxaRRgS4FUGlp/3Slooh3mh48p4Rki0ir2+YNB12FzJAWm63YkmMO
 rbn3CvMjXajX812OubfpIQjQrxw622x43kv/z+fb1E35wO3TGnJxpeENofJ98ID2HZ
 XWv/slNv12QZ3kpqKdRu1MXs7oChXoR+fmGBzW/JwtzYrPiQJYyK+SCk+ocioaTEFL
 oFXeUA16RuBpQ==
Message-ID: <sashiko-outbox-252493@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] drm/nouveau/hwmon: hide pwm1_enable and make
 pwm1 read-only when PMU controls fan
To: "Jakub Ludera" <jakub_ludera@tuta.io>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261206-fix-gp100-hwmon-pwm-v2-3-701cd99b3585@tuta.io>
References: <20261206-fix-gp100-hwmon-pwm-v2-0-701cd99b3585@tuta.io>
 <20261206-fix-gp100-hwmon-pwm-v2-3-701cd99b3585@tuta.io>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 14:53:23 +0000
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
- [Low] drm/nouveau: missing Fixes trailer for uninitialized therm->mode
  bug
--

commit 4e74dc417b84c88454feff0ed771142e7c8c76d5
Author: Jakub Ludera <jakub_ludera@tuta.io>

> drm/nouveau/hwmon: hide pwm1_enable and make pwm1 read-only when PMU cont=
rols fan
>
> When fan management is controlled by the GPU's VBIOS/PREOS PMU
> firmware, nvkm_pmu_fan_controlled() returns true and
> nvkm_therm_fan_mode() rejects software transitions to manual or
> automatic fan control with -EINVAL.
>
> Fall back to NVKM_THERM_CTRL_NONE (0) in nvkm_therm_oneinit() when
> NVKM_THERM_CTRL_AUTO fails so therm->mode does not remain at its
> uninitialized -1 value, and check nvkm_pmu_fan_controlled() in
> nouveau_pwm_is_visible() to hide pwm1_enable and expose pwm1 as
> read-only (0444) on PMU-controlled GPUs while preserving manual fan
> control on legacy GPUs without an internal thermal sensor.
>
> Signed-off-by: Jakub Ludera <jakub_ludera@tuta.io>

[Severity: Low]
This fixes a bug where nvkm_therm_oneinit() leaves therm->mode at -1 when
NVKM_THERM_CTRL_AUTO fails and nouveau_pwm_is_visible() still exposes
writable fan controls on PMU-controlled GPUs.  Should this include:

  Fixes: 208cf0b78920 ("drm/nouveau/therm: automatic mode by default")
  Fixes: 69cbbb7b04ff ("drm/nouveau/therm: don't attempt fan control where =
PMU is already managing it")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-fix-gp100-=
hwmon-pwm-v2-0-701cd99b3585@tuta.io?part=3D3
