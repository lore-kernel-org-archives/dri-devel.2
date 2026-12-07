Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B197606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 13:59:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=RHNUNbss
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E28E610E5B3;
	Mon,  7 Dec 2026 13:58:59 +0000 (UTC)
Received: from eggs.gnu.org (eggs.gnu.org [209.51.188.92])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E8EB210E5B3
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 13:58:52 +0000 (UTC)
Received: from fencepost.gnu.org ([2001:470:142:3::e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <j@gnu.org>)
 id 1xaZEr-0005Cv-RA; Mon, 07 Dec 2026 08:58:48 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=gnu.org;
 s=fencepost-gnu-org; h=MIME-Version:References:Date:In-Reply-To:Subject:To:
 From; bh=ICAI66dddjWIivBPxjUZijtF53PM/9RxAWIn2zfhnlk=; b=RHNUNbssGamxC/qSeqj1
 sfOTeKi6aycEPTHqWzHTAbtt5IPD77b98pOYKXt5ODyyejfkzltI/RsZOtSBXr47GP4XGz9JoEgBH
 2EHyEkQ5znNA+8umvpJZ1kEUP1s0dPe/R4RZc0xQoiHHMegDajCvDmxTGmMeDPHXkrqkrwOABbHQE
 5Gxr9DdVYKIidw3hnht+K6WplAaBICLjyraPY/X1NzJBeIqF4e6Ht7gd0tRmqLshtQBAccDjc5AYb
 8uBW/OsRrm/G0TDSqRcYo4TFGCMmDDAAOuojHB0UxhfvS00zd/VnClvJZdTxu4VJOncx0EFw/JBBV
 HI/d+7gfX1peDQ==;
From: Anush V <j@gnu.org>
To: Thomas Zimmermann <tzimmermann@suse.de>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,  Maxime Ripard
 <mripard@kernel.org>,  David Airlie <airlied@gmail.com>,  Simona Vetter
 <simona@ffwll.ch>,  Rob Clark <robin.clark@oss.qualcomm.com>,
 dri-devel@lists.freedesktop.org,  linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] drm/fb-helper: Keep blanked outputs off across
 restore, hotplug and pan
In-Reply-To: <39dd7f51-4d9d-4c94-a4f7-65705840272c@suse.de>
Date: Mon, 07 Dec 2026 19:28:11 +0530
Message-ID: <87tskpnqfg.fsf@gnu.org>
References: <87y0a1vbsx.fsf@gnu.org>
 <39dd7f51-4d9d-4c94-a4f7-65705840272c@suse.de>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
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


Hi Thomas,

> From: Thomas Zimmermann <tzimmermann@suse.de>
> Date: Mon,  7 Dec 2026 11:01:36 +0100
>
> That wall of test is terrible to read and I've fallen asleep half-way
> though. Please cut this down to the important parts.

Sorry about that. i=E2=80=99ll make sure v5 has a short description in each
patch, and short notes.

> It sounds like there are two cases handled here: DRM interacting with
> fbdev (via lastclose and hotplug), and fbcon interacting with fbdev (via
> pan). That could be 2 or 3 patches, each explaining its own case.

I'll make it two: restores, at lastclose and hotplug, and pans. Having
hotplug restore unforced, rather than through drm_fb_helper_set_par(),
goes with the restores, as it only matters once they keep blanked
outputs off.

> If I understand this correctly, the fix here is to maintain some state
> behind the back of fbcon until it unblanks by itself. Right?

Right. The helper remembers the last requested DPMS mode, from fbcon
or an FBIOBLANK. Restores and pans then keep the outputs in that mode,
rather than turning them on without fbcon knowing.

An unblank sets the mode back to on, and so does a forced restore.

Anush
