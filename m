Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D4A5606A326
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 21:55:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=px/DZwhz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BBCAF10E042;
	Sun,  6 Dec 2026 21:55:16 +0000 (UTC)
Received: from eggs.gnu.org (eggs.gnu.org [209.51.188.92])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 72AAC10E042
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 21:55:10 +0000 (UTC)
Received: from fencepost.gnu.org ([2001:470:142:3::e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <j@gnu.org>)
 id 1xaKCK-0000Ie-Sq; Sun, 06 Dec 2026 16:55:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=gnu.org;
 s=fencepost-gnu-org; h=MIME-Version:Date:References:In-Reply-To:Subject:To:
 From; bh=PTszMPTM3KLVxUFnqK4bOhXWrmPY5qBZ89yekh5hcpU=; b=px/DZwhzL79ydCjVy1di
 osN1ateqEiZ51HqK9lXYK87I0wGTnX44VzdOwF5HG3mTugWKCZYv/QJMII7RscuhUnVRojNBPqhnj
 wUALglQb+5LYiQ++J088Z4NfIleB8VOLRBa+WOYQi2F27PKlto9lX/ZCQGddRuqhj0Off1mOextl6
 4AnE3Nz88W5BI8CiwuvYz3AOQBcn3qlD6FifEqgl+WNGCSBLgOh8VKm2FgoWlP9JVwON8qmairoZP
 skY6pszdEmIebdjgYbD6IbVCPthlBWS5E9ERqHbQBNYbj/Mx0CQp0eR9slrv9Y+2M6VCjvJHImuIs
 PEOaedtlfId/YA==;
From: Anush V <j@gnu.org>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v2] drm/fb-helper: Keep blanked outputs off across
 restore and hotplug
In-Reply-To: <sashiko-outbox-251748@kernel.org>
References: <87fqwbit6c.fsf@gnu.org> <sashiko-outbox-251748@kernel.org>
Date: Mon, 07 Dec 2026 03:25:00 +0530
Message-ID: <87o6ayyszv.fsf@gnu.org>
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> From: sashiko-bot@kernel.org
> Date: Sat,  5 Dec 2026 16:53:18 +0000

> Should pan_display_atomic() also respect fb_helper->dpms_mode?

Yes. fbcon pans on a switch between text consoles, which leaves the
console blanked, so chvt lit the outputs of a blanked console with v2
as on drm-misc-next, and so did a pan or a mode set on /dev/fb0. v3
keeps them off across pans too.

> That turns blanked outputs back on without notifying fbcon, leaving the
> display lit indefinitely while fb_helper->dpms_mode stays out of sync with
> the hardware state so a later unrelated restore or hotplug turns it off
> again.

That restore or hotplug turning them off again is the field doing its
job: it records fbcon's request, and fbcon still counted the console
as blanked. With v3 the pan leaves them off in the first place.

> Committing with active set to fb_helper->dpms_mode == DRM_MODE_DPMS_ON in
> pan_display_atomic() would keep the outputs and dpms_mode consistent.

pan_display_atomic() runs with dev->master_mutex held, through
drm_master_internal_acquire(), and drm_client_modeset_dpms() acquires
it again, so committing with the CRTCs inactive there would take a
variant of drm_client_modeset_dpms() for callers that already hold it.
v3 instead skips the commit while fbdev is blanked, and the next
commit, such as the unblank's, applies the new offsets. The outputs
are off either way.

v3 is https://lore.kernel.org/r/877bhm3wyi.fsf@gnu.org, in a new
thread.
