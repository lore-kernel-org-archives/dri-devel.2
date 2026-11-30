Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9F76606A325
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 12:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ak+3HRMt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 323C610EF3C;
	Mon, 30 Nov 2026 12:00:03 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CA92B10EF3B
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 11:59:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4EC3460D7E;
 Mon, 30 Nov 2026 11:59:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 815511F000C1;
 Mon, 30 Nov 2026 11:59:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796039995;
 bh=emd+6oDEJrAsemCFVDOh4Twml+7xRWyzGtf2BsavAjQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ak+3HRMtajMPuSUMZVkwNRqhdl2BykI8VOhUGGIs8S4vqumv1BeQ/HiVt6k+IewXG
 X4PeL7OTU70Pd0L21vshcNVtdZ6WOcE4PWGodRVyQkDl5V0cWfVR3eQO31ggwR2lTB
 KGc8P87dXwVEYgE0emooM7+8T+chxzSMxruTh5+w138LqClStjG5sbqKQERngsNtOW
 XAQ+VZEIhcuX1hnaXin0702y7Jw448VfJV01g/ceA5Qqj4SFOHWOhQPdEZjfKmfcV/
 4fnhVAh4J4UduDnPx1AsiE/XWfdmvxWgE94mZFA9ysCUAxXNTaS7KXx2rqT2GV21Nc
 EkXmoWBNxYSKg==
Message-ID: <sashiko-outbox-241003@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 01/20] drm/bridge: Select VIDEOMODE_HELPERS for
 DRM_OF_DISPLAY_MODE_BRIDGE
To: "Damon Ding" <damon.ding@rock-chips.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261130115152.1797928-2-damon.ding@rock-chips.com>
References: <20261130115152.1797928-1-damon.ding@rock-chips.com>
 <20261130115152.1797928-2-damon.ding@rock-chips.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 11:59:55 +0000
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/bridge: missing Fixes trailer for DRM_OF_DISPLAY_MODE_BRIDGE
  Kconfig fix
--

commit 20f3aa93e75cba6636f19349ca39a796365e22bc
Author: Damon Ding <damon.ding@rock-chips.com>

> drm/bridge: Select VIDEOMODE_HELPERS for DRM_OF_DISPLAY_MODE_BRIDGE
>
> The of-display-mode-bridge driver calls of_get_drm_display_mode(),
> which is provided when VIDEOMODE_HELPERS is selected.  So far the
> dependency has been satisfied by the users selecting
> VIDEOMODE_HELPERS themselves (e.g. the Exynos and i.MX DRM drivers),
> which breaks as soon as a user does not, resulting in undefined
> references to of_get_drm_display_mode() at link time.
>
> Select VIDEOMODE_HELPERS from DRM_OF_DISPLAY_MODE_BRIDGE, so that the
> dependency is always satisfied.
>
> Signed-off-by: Damon Ding <damon.ding@rock-chips.com>

[Severity: Low]
Since DRM_OF_DISPLAY_MODE_BRIDGE was introduced without selecting
VIDEOMODE_HELPERS in ba2db93cf3d5 ("drm/bridge: Move legacy bridge driver
out of imx directory for multi-platform use"), should this commit include
a Fixes: tag:

  Fixes: ba2db93cf3d5 ("drm/bridge: Move legacy bridge driver out of imx di=
rectory for multi-platform use")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130115152.1797=
928-1-damon.ding@rock-chips.com?part=3D1
