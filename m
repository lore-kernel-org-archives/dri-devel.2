Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD284606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 10:59:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=qhTnyG89
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1944710E084;
	Sat, 26 Dec 2026 10:59:42 +0000 (UTC)
Received: from eggs.gnu.org (eggs.gnu.org [209.51.188.92])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8221F10E084
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 10:59:35 +0000 (UTC)
Received: from fencepost.gnu.org ([2001:470:142:3::e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <j@gnu.org>)
 id 1xhPUs-0005Fa-ND; Sat, 26 Dec 2026 05:59:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=gnu.org;
 s=fencepost-gnu-org; h=MIME-Version:References:Date:In-Reply-To:Subject:To:
 From; bh=hEZ8HdZcUSE2NLAEqHa5yZOJWlbPrqtdNBpKmRf2MYs=; b=qhTnyG89H3VcppLuz0sB
 TYCeW/+pjc/OLOJpiPEVxXFXeZR5s42nQIlMpfM68KoC9OQDU4Ya3NwKeBPBGeyauHITKpx8+vnu2
 JJHUETFdgJBb6YTJ5EDJW2Kvak7L2BP7cE2CqX7hm1Qt7DT8MENTLRXNBX4kDmEJRapA5petobHOB
 1og9Cvk3wL4dcTlnkDHq8KQtbO4Cq+xZpJFQz7KxonlnHiIOwzShB7gql9H0h2CkEuHaPCd20Euv/
 pw/26w89A3uwolykOsyUYhnMXGZM2X4tT4sZizGGuYmdEtb8NPkwcCM86cOgp5Qh59jhEjYmgvno9
 xf3aoHvbDFGyYg==;
From: Anush V <j@gnu.org>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v6 2/3] drm/fb-helper: Keep blanked outputs off across
 restores
In-Reply-To: <sashiko-outbox-287661@kernel.org>
Date: Sat, 26 Dec 2026 16:20:14 +0530
Message-ID: <87wlowz57d.fsf@gnu.org>
References: <cover.1798137943.git.j@gnu.org>
 <ec8188d5a559c4e219f3ac3aaaf0606a37d5fa52.1798137943.git.j@gnu.org>
 <sashiko-outbox-287661@kernel.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> From: sashiko-bot@kernel.org
> Date: Thu, 24 Dec 2026 19:39:38 +0000
>
> should this only record DRM_MODE_DPMS_ON when oops_in_progress is set?

Yes. In v7 a refused blank during an oops leaves the saved mode alone.

> Contrary to the comment, fbcon drawing paths never clear
> FB_ACTIVATE_KD_TEXT.

fbcon_switch() sets info->var.activate to FB_ACTIVATE_NOW before
fb_set_var(). When fbcon is active, fbcon_unblank() reaches that code
through update_screen(). A switch back to text mode while fbcon is
suspended skips that redraw.

> Should FB_ACTIVATE_KD_TEXT be cleared once consumed in
> drm_fb_helper_set_par() instead of only working around it here?

Yes. In QEMU with qxl I suspended fbcon via fb0/state and switched to
graphics mode and back to text. FBIOGET_VSCREENINFO showed the flag
still set with v6. After a blank, writing 0 to fb0/rotate lit the
display while the console still counted itself blanked.

In v7 drm_fb_helper_set_par() clears the flag once read. The flag was
clear in that test and the display stayed off. Hotplug still restores
directly because it doesn't hold the console lock to update info->var.

Anush
