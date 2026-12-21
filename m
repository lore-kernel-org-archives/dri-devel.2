Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1ACF606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 02:43:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XOPEOchW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 238B510E05A;
	Mon, 21 Dec 2026 02:42:56 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 55E6710E05A
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 02:42:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E0B23417F3;
 Mon, 21 Dec 2026 02:42:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B30B01F000D9;
 Mon, 21 Dec 2026 02:42:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797820969;
 bh=pAlXzdt/nwYvxL4ZlDS2c7tjHzLhL1fzZjNPJnPe1UY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=XOPEOchWURtfXOlaFRQLbBxC7owCcLV5xFiPY3FBwS01OK+uvLT4F2TqgJZRz5mAh
 dX+H56LDfPWxTy94iM3X7vJY6NRVCCrfsLkiH/x75xq0WCvUNe39EQfBMOCfSPHbzW
 2AP72KHICm5hglVNK1+0/EcUl9Y2YOAiAvTZarUSxHuRlPr7C9u7Y4TPd3BzczFYBe
 piWN7+/R2jPppY9aLjmmD27XO9KX+ed1juNkJKMYlMYgw60122f4R6HsNs6g8Ss6ql
 9YCHMKswXriUhT7CdNn/5pEEOKqlvCDoCBXBKMxlt82UI34AjGgNW+CxIFXZH6A4at
 Ndc5HGeu4D9FQ==
Message-ID: <sashiko-outbox-280864@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/tegra: Initialize the polling helper after the
 outputs
To: "Alexandre Hamamdjian" <azkali.limited@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261221-tegra-drm-hpd-poll-order-v2-1-dae8f10d075f@gmail.com>
References: <20261221-tegra-drm-hpd-poll-order-v2-1-dae8f10d075f@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 02:42:49 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/tegra: missing Fixes trailer for commit e2215321ff18
--

commit 02068e1dd076d599098253163732679d5d7853d2
Author: Alexandre Hamamdjian <azkali.limited@gmail.com>

> drm/tegra: Initialize the polling helper after the outputs
>
> drm_kms_helper_poll_init() enables hotplug detection on the connectors
> it finds, but the outputs only register theirs in host1x_device_init(),
> which runs after it. Since commit 8e9c475060bf ("drm/bridge:
> display-connector: don't autoenable HPD IRQ") the HPD interrupt is
> requested disabled, so it is never enabled and a cable is never
> detected.
>
> The order dates from commit e2215321ff18 ("drm/tegra: Implement
> race-free hotplug detection"). Initialize the polling helper once the
> outputs are there and the initial state exists, and stop it first on
> the error path.
>
> Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>

[Severity: Low]
This fixes a bug in the polling helper initialization order cited in the
commit message.  Should this include:

  Fixes: e2215321ff18 ("drm/tegra: Implement race-free hotplug detection")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-tegra-drm-=
hpd-poll-order-v2-1-dae8f10d075f@gmail.com?part=3D1
