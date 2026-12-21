Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E45F606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 08:57:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jMOOCogd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9AAB510E313;
	Mon, 21 Dec 2026 08:57:37 +0000 (UTC)
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com
 [209.85.210.172])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 901D210EDF2
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 08:57:31 +0000 (UTC)
Received: by mail-pf1-f172.google.com with SMTP id
 d2e1a72fcca58-8e32ddf6faaso1551472b3a.1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 00:57:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707;
 t=1797843451; x=1798448251; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YnCJyxSEFAbuEKDQrdY7xEH5U5qkhasxYx0kA3rBfNM=;
 b=jMOOCogdcpiFiQdSTN4N0egTapJwxeaRSc/7pjkHj+bWghzHs6K2yQu0dYefxTdtTI
 DHr1w8VQVq2Ddqmut3TOSxKxZ4t6h6LJOc2RLu6ylWfUh6iqwf1rDBn6FuKRPn90KXfZ
 Wq8RMBFmZzIY+A5U/rh5UVrqNtHDVucs+YekmRnkcbN7xqQGfsm9oLmu4s+jPDNTbBNI
 n/2KDixGOWV8sQZBjsA49/oNe0ii6RaQ/94NO8n1ZtcxPekROfKnlyHcqILCb5tnM4v+
 yMbJgDIqVpafncnZN0GTThhYaohZMGMXLISi6nywhW2FHw0ux8Gd45Gndy9DFOMxxVTs
 hpaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797843451; x=1798448251;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=YnCJyxSEFAbuEKDQrdY7xEH5U5qkhasxYx0kA3rBfNM=;
 b=QNtcmlFPQ6eLY8Qmp6BxwOulci8g9XgHdtElQLZbgV9FAWQ6ZiKYKjlP8JJZPIxnoH
 aTSUe8JUj2Syn8BXYyqu/XEIT2tWYZpZoLAO0EpiOJMKJEtx6HNWaZadNzZI2oQBixsZ
 qGSOOOVidcBWfyfHHTa7Tb4VVEg5Pbh0YsCFuAJJAuXDPOZEjqotqY9/63uWNbtIkkn4
 hMTQJDBgdOS+r1UsznX9fNTrIYK8HNQC6TQjh8sLfVnHei/1FQLB2J72XYXYGbdyBrP4
 5vvhIL1eaCU4f4e1j5J0g4ekCAOMyKIh+XCooX4xh9k/XrUUOITJ6GxhGTyJQOFtXf+O
 nTYg==
X-Forwarded-Encrypted: i=1;
 AL+hErEgDtLUFnhAAW9pFCL6dHlBFs+CiHNAflx4jOiYl8lEbVt4RzOG4GhzPKibv9XAttmWB02BzLlDiNU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHmaqrD2vAZtmz4wCFfkSDjv+AT6VA3BrWIUx+fvV6g7v9EpWB0
 w2IHnD1lI67RtqSXtzsUJywQSoLvbk1uu/TtWKug19sjdODCMG8pu6G3M3j1bHKAjvU9qWgbbXQ
 rQGiiHdM=
X-Gm-Gg: AZFdTZfmTGavPcPr6v5FXs5K38sE/a96t9wzjxCnyYWpos1PrR8V9VGkHj84y1qOKEK
 G4cTZBK8KueBzZuMX7gEoDzPbmGnxpzGSPlzQIwp0izBLgUtfWXR85xBtmsAGkUj3x07c1vRKSF
 B8F7CEAibYEO7gL+1WQXjtnzsbLlK3GNqJgNBVORgN9aOJRnZyPW5EO+Fn6Nz2GBPRqJJ6tX/yX
 Ij/KvFyL/UY4yTU1kwc7l0afA9rKWoFITf4E+hvlFeEErKoBcIFQyLFa+HJIhuhkz1+bKZK1Bec
 /pJrxvwh87HjeniGwy87Ek1URWGjzo8Dl3jpggcnGRbI7aLlBSD+KHWaFYaOQ7EjU4AOgrnnmQI
 B9buM01znzWDs68ocbflZFhwwk74erxrBq4k1crtqAgwLurttt7J1ry/9oj+/n6aX+RhkO6EhCC
 gzpMZVbCrZEjDmsMlH9AWzpIxyRpcy3DWDQ8+pDEGbHiH5/4r9PMALwwvkcd+fKrKarjqlLroHO
 R1d3Sx97MBn4MW9xlW4Bz8ma5+nxOJPZkhSjFwzQS47Xwf1pBdJrp4EzUSEHLJlSNhNJODDbmPd
 JOjH+m4dJSPcnlgQqxB0FqEG3qBKdpALQ46PbO4sat74o7xOj6FMKXwu1D0AC/DclvZkRZuNmZp
 FRHq7L+Pu
X-Received: by 2002:a05:6a00:bc83:b0:8df:ec3b:5970 with SMTP id
 d2e1a72fcca58-8f245ed47edmr3705617b3a.3.1797843450998; 
 Mon, 21 Dec 2026 00:57:30 -0800 (PST)
Received: from zjn.huaqin.com ([103.117.77.128])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462a0f5csm4674727b3a.57.2026.12.21.00.57.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 00:57:30 -0800 (PST)
From: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
To: sashiko-bot@kernel.org
Cc: intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, cengjianeng@huaqin.corp-partner.google.com
Subject: Re: [PATCH v9 1/2] drm/edid: prefer the highest vrefresh native mode
 for adaptive sync panels
Date: Mon, 21 Dec 2026 16:57:22 +0800
Message-Id: <20261221085722.2553170-1-cengjianeng@huaqin.corp-partner.google.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <sashiko-outbox-281158@kernel.org>
References: <8613e43fc3c2e4454bae0f10f388fea68fc27e11.1797838830.git.cengjianeng@huaqin.corp-partner.google.com>
 <sashiko-outbox-281158@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sashiko,

Thanks for the review of v9 1/2. Responses per finding:

1. [Medium] per-panel quirk mutates preferred mode for driver VRR policy:
   Acknowledged as a design trade-off, no code change. Same rationale as
   the previous round: the goal of the quirk is not only the i915 VRR
   anchor, but also the userspace-visible preferred mode, which
   compositors pick for the default configuration; without it the panel
   stays at the low refresh rate by default. The quirk is the opt-in that
   limits the change to the five eDP panels known to need it. The
   promoted timing is one of the panel's own descriptors, and if the link
   or dotclock cannot drive it, a user selecting it explicitly would hit
   the same limits. Happy to move the selection driver-side if Ville
   prefers, but then the userspace-visible preferred mode would still
   need a fix somewhere.

2. [Medium] post-DisplayID fixup scans non-descriptor modes:
   Fixed. The fixups are now bounded post-passes:
   edid_fixup_preferred_max_vrefresh() takes an explicit [first, end)
   range, and _drm_edid_connector_add_modes() scans the two descriptor
   ranges separately, the base block and extension detailed timings and
   the modes added by add_displayid_detailed_modes(). When the base block
   had no preferred mode, the base detailed timings are scanned against
   the preferred mode found in the DisplayID range (passed as a hint), so
   a valid higher refresh rate detailed timing is still promoted while
   the CVT, standard, established and CEA modes in between are never
   scanned.

3. [Low] DisplayID/vrefresh fixups ignore base_last_mode boundary:
   Fixed. edid_prefer_displayid_mode() was removed entirely and its
   handling was consolidated into the same post-pass helper, as you
   suggested earlier: the per-mode DisplayID preferred flag is handled by
   the post-pass over the DisplayID descriptor range, and the base
   detailed range is scanned against that preferred mode. The preferred
   lookup and the candidate scan are both bounded to the requested
   descriptor range, and the PREFERRED flag normalization now always runs
   when a valid preferred mode is found, clearing stale flags left on
   probed_modes from an earlier probe consistently, so at most one
   preferred mode exists across re-probes.

Updated patches follow.

Best regards,
Jianeng Ceng
