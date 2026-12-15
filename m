Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A7B9606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:34:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Or/oF8VA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 86B7511253E;
	Wed, 16 Dec 2026 08:34:37 +0000 (UTC)
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com
 [209.85.222.172])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 08858112045
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 15:25:44 +0000 (UTC)
Received: by mail-qk1-f172.google.com with SMTP id
 af79cd13be357-94b0803169eso95068185a.3
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 07:25:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797348343; x=1797953143; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=V9Yg8Nyivsd3hylhW+r1O6DKe6TdswPhxL25P3cc528=;
 b=Or/oF8VAfkwn1t79g5yDOjgx3981yvVsj53AZQ1LfEQV5DtFEA7U7b3N10PDI47fPB
 A+6+MiGqDrH2/XucpyyxHX/+GZuWEckkF3GGCs2jBmfeZOrOKqExsILH/hpzCmYskVrE
 FghFanKHymQ6xwiFABTlI1XCr8DPZPgsIAT4OM/Vqj0pDAQ6NtRrmTPezFvbZ8W0jlez
 speyfAi9aAKi2rLe6PyO4nKOlGZge+2kptybpC3GmmEY+l7gFyqRyrgf37Bc09v3DCbd
 Z3mbV3cH16fb8W+ovCs50gD5+9HRzvJOzWt/timrv6DV1JOaQ/+fCMwkjC+Vp4Z1T9Bp
 3lDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797348343; x=1797953143;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=V9Yg8Nyivsd3hylhW+r1O6DKe6TdswPhxL25P3cc528=;
 b=cUNKvbUWd61PfVlxkQWUd/ILoPXoTCDkyimgePXtvWzvcUofA/MINNp8qjCy6NgPrr
 UIq/VLJ/EPmd5waU5edU7YRELzSGb1CPX5hxeiaoC2XqrjGgMzf3JyU4F2FXJ47ZWs/4
 NVq6YNkC2VELtHaGF2XVGABwoavkUNUndZYQbQVHEmVfYNchBvEb4m5DcY6It6dJwsa+
 2rMVychSFGPngjwRM0eqQZy4u8L3A9tvI3qOSrXiIc5cDe+c4Kpu1LTrxRMHq9fG5i3H
 fEd2wiBiPGCQjJJc+W2z6TpGBMif0O3xexFhesx8+Ut+D9Co+xRsw8VH3po8sLDMMn71
 2CTA==
X-Gm-Message-State: AB4q+uFVvyfUqP1JzbhkILWV5obcEF6xQrhEmCTYc6FxGtcDvM6pFSaI
 Ctv7W3Bsu9ibtoJVUTt3hQSyXBGOZ1bCgss5hAlmQaDsvnwkoX7l5Q3qp61aYoa48Js=
X-Gm-Gg: AZFdTZevG13W4ck72yghrSCr1+AagCLD6CUYufBViRkC8wcmBMu9CAxfWIESJZ3GhyT
 SR7XpvZ0cGw5SCstCGx0jhBwJQcDv86NUXEMmNnnFZdijJmHEfgKr9/Js0/NSrwZx3+7arrPxeu
 SVhWU99J/GSdgHRaLoEg4mlxcrjdLnRNIKQDTi3SsmQ0YeMxEiYuYsFGdULvX6TjXGqSE1kDEJd
 a9/DkWcCe4gP3NpbvJiyyP3GHy9UmOStrIh7UhZxsq6U9EbHXDlOf7D0OLugGd9OeoWpm2W+R3V
 1k0VrmcnMb/3PGcSUpQIBtb3WzVrh/FoIK16r63PqK5lZGPBHfSkIOrE1W2T7ywGAazt4Wa5IkQ
 JCD5G9Zks65o4s8Y9kz9QOKivYLByoOq6fqrJlkStzh7iwoOgcquktZfEPCqoRxDn1QCtc+0r7X
 KmIWOQSGwG9VGvpzvNUwwXs+Uu6q80n6ljZUH7sGhGNjaPvEHbfOoTLXP7OrlNwlilynix3rrMv
 DQn/3AsvQef9vAoe5fJuZ64elIHhmcdWWVarIabkO9mFdwuWdQlA2F+pVPp8yQl136qIzvirrvC
 qHWUnTOTUprQaT8mEc3tAx5ue2JQHi0YU8SvgKPAsw8lCBF5wQfM3nSHMcm91hOK7BcnRj5Vqtc
 PL0xEsQqJd7+UTgbChtX7oM03AIuvWFStTGNchQ580ufPUHjyTAV/BXOKM4uNqEY=
X-Received: by 2002:a05:620a:40c1:b0:947:7f5e:2b63 with SMTP id
 af79cd13be357-94b003529c3mr1967977885a.34.1797348342677; 
 Tue, 15 Dec 2026 07:25:42 -0800 (PST)
Received: from freyja.local (dynamic-acs-24-101-237-33.zoominternet.net.
 [24.101.237.33]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94cb2efa402sm138746785a.19.2026.12.15.07.25.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 07:25:42 -0800 (PST)
From: Alexandre Bury <alexandre.bury@gmail.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH 2/3] drm/i915/hdmi: Allow fastset for AVI,
 SPD and vendor infoframe changes
Date: Tue, 15 Dec 2026 10:25:38 -0500
Message-ID: <20261215152539.1736889-2-alexandre.bury@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-269989@kernel.org>
References: <20261215012727.785000-1-alexandre.bury@gmail.com>
 <20261215012727.785000-3-alexandre.bury@gmail.com>
 <sashiko-outbox-269989@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 08:34:36 +0000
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Can updating up to four infoframes sequentially via intel_write_infoframe()
> exceed the 100 us vblank evasion budget in commit_pipe_pre_planes()?

Not on the machine that I tested, an Alder Lake-N mini PC (N100,
display 13) with an HDMI panel at 1024x600.

In practice a fastset writes at most three infoframes: SPD data is
constant, so it only changes on the first commit after boot, and a
fastset can't turn the HDR infoframe on or off. Four would need firmware
that already sends HDR metadata.

To time more than that, I added a test-only module parameter that
rewrites GCP and every enabled infoframe on each fastset, with AVI, SPD,
vendor and HDR all enabled, and measured with
CONFIG_DRM_I915_DEBUG_VBLANK_EVADE. Average and longest update under
vblank evasion, without and with the rewrites (1000 commits each):
- i915, idle: 7.4 and 16.9 us without, 14.7 and 23.9 us with.
- i915, all CPUs busy: 6.5 and 11.6 us without, 14.9 and 41.9 us with.
- xe, idle: 8.3 and 32.6 us without, 15.4 and 25.8 us with.
- xe, all CPUs busy: 6.7 and 31.4 us without, 14.8 and 40.4 us with.

So GCP and the four infoframes take 7 to 8 us, and the longest updates
depend more on the load than on the infoframes. None went over the
budget.

On this machine neither driver takes a lock per MMIO access (display
12+), so this doesn't cover HSW to ICL under i915, which take the mmio
lock on each access, or LNL and later, which take the DMC wakelock (and
on LNL do four dummy writes before each read). I can't measure those.
Batching would need a fastset version of hsw_write_infoframe(), so I'd
rather keep the shared path unless a platform comes close to the budget.
