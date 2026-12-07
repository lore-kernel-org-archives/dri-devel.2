Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50169606A321
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 06:55:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=Y1nPyuNo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AB97C10E87D;
	Mon,  7 Dec 2026 06:55:20 +0000 (UTC)
Received: from eggs.gnu.org (eggs.gnu.org [209.51.188.92])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 56DF110E87D
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 06:55:14 +0000 (UTC)
Received: from fencepost.gnu.org ([2001:470:142:3::e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <j@gnu.org>)
 id 1xaScy-0007LA-AR; Mon, 07 Dec 2026 01:55:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=gnu.org;
 s=fencepost-gnu-org; h=MIME-Version:References:Date:In-Reply-To:Subject:To:
 From; bh=KKpqcy83Bpu0p6wyYHwOp32MAb/5VKz3dLvaC2OhSPk=; b=Y1nPyuNolC2ZhePrtJX1
 Gwlygrc4YZkOntwSeTdmOee8SMlTx1gax7d1jV++mojgQS5q/Ckqa0m1jxiSe0w5YeDg9brYyRMXS
 1CpCXB2e/Nao/pOwqVtW2XB4tva6GNkvTtZgm3zIe2k077Kqaz25/YL8wlDcGYsszBUdF41fR05Hr
 riJP2WTqOmout4FVLOtSyxZcQ62exKD1WqIxf7dHlXWiIJwo1D9qerTSfZ8RMzHXIlBNAzW3v/t7X
 GnAKi+efvr5U5UCr0+X71y0G2RjyT7UKqADPV94T2MsPxfR/iiD8W9GC2w/96voq5tXCiIl7CXWC/
 Det5pRoNTzLShw==;
From: Anush V <j@gnu.org>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v3] drm/fb-helper: Keep blanked outputs off across
 restore, hotplug and pan
In-Reply-To: <sashiko-outbox-252951@kernel.org>
Date: Mon, 07 Dec 2026 12:24:45 +0530
Message-ID: <87jylltway.fsf@gnu.org>
References: <877bhm3wyi.fsf@gnu.org> <sashiko-outbox-252951@kernel.org>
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
> Date: Sun,  6 Dec 2026 22:15:43 +0000

> [Severity: Low]
> Can a hotplug event while blanked still take the force branch here and turn
> the outputs back on?

Yes, while FB_ACTIVATE_KD_TEXT is left in info->var.activate. I couldn't
reproduce it, since it takes a switch to text mode while fbcon is
suspended, but the source shows it: drm_fb_helper_hotplug_event()
restores only once it has checked that no DRM master holds the device,
so the flag made no difference there before this patch, and with it the
forced restore lights blanked outputs and sets the mode to on. v4 has
drm_fb_helper_hotplug_event() call
__drm_fb_helper_restore_fbdev_mode_unlocked(fb_helper, false) directly,
as you suggest.

> [Severity: Medium]
> Can skipping atomic validation here latch invalid offsets in client.modesets
> and prevent the display from unblanking?

Yes. With a 1024x768 and an 800x600 head, so that xres is 800 and
xres_virtual 1024, FBIOPAN_DISPLAY to xoffset 224 on a blanked console
returned 0 on v3, and the unblank after it left both CRTCs inactive on a
console that counted itself unblanked. Without the patch the pan fails
with -ENOSPC and the unblank lights them. v4 checks the offsets with
drm_client_modeset_check(), as you suggest, and gives -ENOSPC and lit
CRTCs there, as drm-misc-next does, and the same as v3 at every other
step of my test.
