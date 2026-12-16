Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAC67606A329
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 15:58:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kKODT1Ph
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4A0F1112A66;
	Wed, 16 Dec 2026 15:58:45 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 10308112A66
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 15:58:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 43B78629F9;
 Wed, 16 Dec 2026 15:58:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7DA91F01566;
 Wed, 16 Dec 2026 15:58:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797436718;
 bh=0F1dgmxkHEd0qfEPz7hm6bACQpcqDsZiyb9n3bvZw+0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=kKODT1PhEulIAUO/WXT5KOqA2NaeN3vEuZ7NugOJxZ+nV3cNksNHiQazryP8Rax71
 hEph4YJTgNdjNA72NduK0NCoLzKzXJ5FCR0aXym/RmmxgWzR0Klcaq+lmIPS85ecrF
 3sdOWkmBGfxtg9nZy5UnJLKrMl0Fakg/Ia/6w+1SUB3xVZFINUfVaq/J+GdC/bphc/
 ebPSfS2W3tFDvtkjWGsLlhraaBluGdpic0aPsLFEQcjPgwB04J+ZPEbOb15I2sc12a
 n+ons+JmfgHQOAS0kzL4xiDqSxfK+GG966tThYAs7VTVPi+DN5jtP3L2YgeWqaULdQ
 0jfvORBjdIrtw==
Message-ID: <sashiko-outbox-273385@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 06/13] drm/tegra: dc: Add elements required by Tegra
 MIPI DBI
To: "Svyatoslav Ryhel" <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216154956.405944-7-clamor95@gmail.com>
References: <20261216154956.405944-1-clamor95@gmail.com>
 <20261216154956.405944-7-clamor95@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 15:58:37 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/tegra: dc.h comment misstates DC_COM_PIN_OUTPUT_SELECT
  function count
--

commit 4997a7c77483fc14cb9356626b6871f1af031442
Author: Svyatoslav Ryhel <clamor95@gmail.com>

drm/tegra: dc: Add elements required by Tegra MIPI DBI

This commit adds Tegra display controller register and bitfield
definitions in preparation for 8-bit CPU interface (MIPI DBI) support,
along with formatting cleanups in dc.h.

> diff --git a/drivers/gpu/drm/tegra/dc.h b/drivers/gpu/drm/tegra/dc.h
> index 0cb0515968b35..f6afa48e31b0b 100644
> --- a/drivers/gpu/drm/tegra/dc.h
> +++ b/drivers/gpu/drm/tegra/dc.h
> @@ -272,14 +272,82 @@ int tegra_dc_rgb_exit(struct tegra_dc *dc);

[ ... ]

> +/*
> + * DC_COM_PIN_OUTPUT_SELECT(x) is a set of 7 registers that allow select=
ing
> + * one of 7 functions for each pin using 3 bits. Clearing all bits sets
> + * the pin to its primary function, while setting them to 1 configures it
> + * as a GPIO output. Other functions are unique to each pin. For details,
> + * check "23.7.17 DC_COM_PIN_OUTPUT_SELECT0_0" in the Tegra30 TRM.
> + */
> +#define DC_COM_PIN_OUTPUT_SELECT(x)		(0x314 + (x))
> +#define PIN_OUTPUT_SELECT_MASK(x)		(0x7 << (x))
> +#define PIN_OUTPUT_SELECT_PRIM(x)		(0 << (x))
> +#define PIN_OUTPUT_SELECT_OUT(x)		(1 << (x))
> +#define PIN_OUTPUT_SELECT_F2(x)			(2 << (x))
> +#define PIN_OUTPUT_SELECT_F3(x)			(3 << (x))
> +#define PIN_OUTPUT_SELECT_F4(x)			(4 << (x))
> +#define PIN_OUTPUT_SELECT_F5(x)			(5 << (x))
> +#define PIN_OUTPUT_SELECT_F6(x)			(6 << (x))
> +#define PIN_OUTPUT_SELECT_F7(x)			(7 << (x))

[Severity: Low]
Should this comment say "one of 8 functions" rather than "one of 7
functions"?  The 3-bit field encodes 8 values (0 through 7), matching
PIN_OUTPUT_SELECT_PRIM through PIN_OUTPUT_SELECT_F7 below.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216154956.4059=
44-1-clamor95@gmail.com?part=3D6
