Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0DE460A260E
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 16:29:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S5LJKoAm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 03AB510EE1D;
	Fri, 11 Dec 2026 16:29:02 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 489EF10E9E1
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 16:28:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 31B7B406DA
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 16:28:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 031B61F0156D;
 Fri, 11 Dec 2026 16:28:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797006533;
 bh=Jv0Uk1aTRfcFqCPIuMmnz+Z2wGJ9LqaO/DKEcB5X8Q0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=S5LJKoAmwSIOhxh6TAe5PfMszCzHCYaqIQfyNkPhv2iU3bce9bQ3NFj8dJfL9SPfI
 +Oy+qYBZmKRihbaxPXgBlQC3XJFSxkSh0eRKs8NfAz+nZ50B5VDeXdXjLm0jXRiRst
 PUKUJpxKqx5XXfx5uttZF6LFVb/FobO2RcXJ71KqwLTdkSNq40a+NVRIjSxqQy3Rs1
 9SU/mrcPbHDe0Kf+zWt5aA0MmiNackbC5L35om3LKNAcEepZ/tKP4X+PJi6nOHrOu+
 WqNKa0o+qXrls8UfYlaNtH1gh1PyxlWb2xVc0n0nE/F9JrlMrhYpNaTn/0Zw/fWnM2
 8ZXRwrKNQJ1Sw==
Message-ID: <sashiko-outbox-263952@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 04/30] drm/atomic_sro: Create documentation
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261211-drm-state-readout-v11-4-7f0b26824fa4@kernel.org>
References: <20261211-drm-state-readout-v11-0-7f0b26824fa4@kernel.org>
 <20261211-drm-state-readout-v11-4-7f0b26824fa4@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 16:28:52 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/atomic_sro: blank line after RETURNS drops kernel-doc Return
  sections
- [Low] drm/atomic_sro: DOC overview states readout runs at registration
  time
--

commit 2dd3bd760604474c6d4b570eb2bcf11d84ef111a
Author: Maxime Ripard <mripard@kernel.org>

drm/atomic_sro: Create documentation

This commit adds a DOC: overview section to
drivers/gpu/drm/drm_atomic_state_readout.c and wires the atomic state
readout documentation into Documentation/gpu/drm-kms-helpers.rst.

> diff --git a/Documentation/gpu/drm-kms-helpers.rst b/Documentation/gpu/dr=
m-kms-helpers.rst
> index d64f941d34f5d..b75bde712faf3 100644
> --- a/Documentation/gpu/drm-kms-helpers.rst
> +++ b/Documentation/gpu/drm-kms-helpers.rst
> @@ -82,6 +82,23 @@ Atomic State Helper Reference
>  .. kernel-doc:: drivers/gpu/drm/drm_atomic_state_helper.c
>     :export:
> =20
> +.. _drm_atomic_sro:
> +
> +Atomic State Read-Out
> +---------------------
> +
> +.. kernel-doc:: drivers/gpu/drm/drm_atomic_state_readout.c
> +   :doc: overview
> +
> +Atomic State Read-Out Reference
> +--------------------------------
> +
> +.. kernel-doc:: include/drm/drm_atomic_state_readout.h
> +   :internal:
> +
> +.. kernel-doc:: drivers/gpu/drm/drm_atomic_state_readout.c
> +   :export:

[Severity: Low]
Will kernel-doc drop the Return section for the exported functions in
drivers/gpu/drm/drm_atomic_state_readout.c?

All seven non-void exported functions (starting with
drm_atomic_sro_device_can_readout()) have a blank comment line between
the return-section header and its text:

drivers/gpu/drm/drm_atomic_state_readout.c:drm_atomic_sro_device_can_readou=
t()
 * RETURNS:
 *
 * True if the device supports full hardware state readout, false
 * otherwise.

In tools/lib/python/kdoc/kdoc_parser.py, KernelDoc.process_special()
ends the Return section on a blank comment line and switches back to
Description.  KernelDoc.output_declaration() then deletes the empty
Return section, folding the return-value text into Description.

Removing the blank comment line after the header restores the Return
sections.

[ ... ]

> diff --git a/drivers/gpu/drm/drm_atomic_state_readout.c b/drivers/gpu/drm=
/drm_atomic_state_readout.c
> index a9c4e383397a6..29aa790d165e8 100644
> --- a/drivers/gpu/drm/drm_atomic_state_readout.c
> +++ b/drivers/gpu/drm/drm_atomic_state_readout.c
> @@ -16,6 +16,43 @@
>  #include "drm_internal.h"
>  #include "drm_crtc_internal.h"
> =20
> +/**
> + * DOC: overview
> + *

[ ... ]

> + * The SRO lifecycle has two phases. The first phase is the readout
> + * itself: at driver registration time, each KMS object (CRTCs, planes,
> + * connectors, bridges, private objects) has its
> + * atomic_sro_readout_state hook called to populate a
> + * &struct drm_atomic_sro_state from hardware registers.

[Severity: Low]
Should this say "at driver initialization time" rather than "at driver
registration time"?

Drivers call drm_mode_config_create_initial_state() during
initialization before drm_dev_register(), and drm_dev_register() does
not invoke any SRO readout hooks.  Saying "driver registration time"
here can mislead driver authors about that ordering.

The surrounding docs in drivers/gpu/drm/drm_atomic.c and
include/drm/drm_mode_config.h also describe initial state creation and
atomic_sro_readout_state as happening at initialization time.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-drm-state-=
readout-v11-0-7f0b26824fa4@kernel.org?part=3D4
