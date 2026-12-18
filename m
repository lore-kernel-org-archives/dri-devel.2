Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4206606A33E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:45:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gzcmHedb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4CC6A1139EC;
	Fri, 18 Dec 2026 18:45:40 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C69761139EC
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 18:45:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AF17141995;
 Fri, 18 Dec 2026 18:45:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EA511F000DA;
 Fri, 18 Dec 2026 18:45:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797619533;
 bh=CKfmN9YDjCpAUW7NPISrd6wFdGh3ulquBda1+nhfTso=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=gzcmHedbspVRGXtKaOpbvwHD6L0eabuxA9gvdhGK6/7UzPgP/cEv69lkrulcXgWmt
 zzGC335b0HD77d6QIWvxCfhi/UJMxgjiyhG7Ec8zsXzIwpsTpOgdf5SIalEkfD5/qz
 EUFcpqTcZ2LRn7BEm7qCFWuUdTpzJwUDjKSxq0ABsoFdKHQPqHc7J7nHB/DDyuc/DV
 cN9HYC0u6HTMmi7DuRHr5coBBJrPmBnv0rr463tI4lkexOu6USblJFyVQRDZ42nYfK
 xKITz8vYzeX398qCt8ojKKLW5+k8kBbmRjTYtGxmUpcTR/PA3JS1PBhubWlddHlEvx
 1xfAEAg3wDx7w==
Message-ID: <sashiko-outbox-278440@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 09/42] drm/atomic-state-helper: Properly load default
 value for rotation
To: "Louis Chauvet" <louis.chauvet@bootlin.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-vkms-all-config-v8-9-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-9-009c1c59b71a@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 18:45:32 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm: Fixes trailer cites refactoring commit ab2dd990f4ab
--

commit 516bf0d2288cdfa613905d022e1ee2bf9931e902
Author: Louis Chauvet <louis.chauvet@bootlin.com>

> drm/atomic-state-helper: Properly load default value for rotation
>
> Currently, the default rotation is always DRM_MODE_ROTATE_0 for all plane=
s.
> Some planes may have a rotation property, and the property may specify a
> different default value and supported values.
>
> This is not an issue for "fixed" configurations, but with the introduction
> of VKMS configuration, some plane may only support 90=C2=B0 and 180=C2=B0
> rotations, so the reset state of the plane was wrong (forced to 0=C2=B0).
>
> Fixes: ab2dd990f4ab ("drm: Add __drm_atomic_helper_crtc_state_reset() & c=
o.")
> Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>
> Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>

[Severity: Low]
Should the Fixes tag point to d138dd3c0c70 ("drm: Add support for optional
per-plane rotation property") instead of ab2dd990f4ab ("drm: Add
__drm_atomic_helper_crtc_state_reset() & co.")?

Commit ab2dd990f4ab ("drm: Add __drm_atomic_helper_crtc_state_reset() & co.=
")
only refactored __drm_atomic_helper_plane_reset() and moved the pre-existing
DRM_MODE_ROTATE_0 assignment without changing behavior.

Per-plane rotation properties with a configurable default were introduced by
d138dd3c0c70 ("drm: Add support for optional per-plane rotation property"),
while the hardcoded reset assignment dates back to 25aaa3a1e5db ("drm:
initialize default rotation value to DRM_ROTATE_0").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-vkms-all-c=
onfig-v8-0-009c1c59b71a@bootlin.com?part=3D9
