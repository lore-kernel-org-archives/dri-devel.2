Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32E18606A31D
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 21:39:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jtEXt5FU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 94F9810EB2E;
	Sun, 13 Dec 2026 21:39:15 +0000 (UTC)
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com
 [209.85.210.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D45E210EB2E
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 21:39:08 +0000 (UTC)
Received: by mail-pf1-f175.google.com with SMTP id
 d2e1a72fcca58-8c700d6cc0bso1178788b3a.1
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 13:39:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797197948; x=1797802748; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ok1SjJ39rKAMzPqZl8cywjp39BVIvEVesPRnB69PFaM=;
 b=jtEXt5FUSLyUMs66Jr6irHQLszJ1jdwNxTdZZsHz0aeGmhd4kKy+e7ZsdM2r0/40ZB
 ND0qegyAo9ptgKovXBhtylcUks3YnHQxXSQHp4BCGcYsBmRMYY7G6fPKblJsmmWk7fWJ
 esIZIT7yJFtgvZ6yzqsxykkHAvOT9J7a1JGHHiHGU8mGChsIgogVZDmgsvg6UIzVOCEI
 HqJtPe1EswkX4d7386K0g5thXNm+BAVVC97y1Si0e98gtEq+YFb+hOwCvWIGggzAhux+
 /EQiIijTvJfrbT2ZXjlDYuekPwk3e61D5N4K/gavkOuf/a4JFPcLSN+glP/yQLn1IT12
 TQfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797197948; x=1797802748;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ok1SjJ39rKAMzPqZl8cywjp39BVIvEVesPRnB69PFaM=;
 b=dqaaJ2QThsCTEoPLDaTR9dw71V5OzUgk/8jH8+kXzicQDolVucG6D7O2CQ51kiq2yl
 zQSYxUtz4Um3ZM8ZjbGuHJcQcmTkDPJMGfH7PpCtfxebGcG9wlF7c5p39ydjkRPmorra
 ybMEaARhb6+cb4wWaxb1UodTHHtuAY61dy7ohUGBY0SGbJPl0i7vtiawcFu8qGP4/cdU
 s+EarISumFvbmVM8mu/SBlZ0NgPTiB+/dO5sidzzLthAoX/Dd4DXEEBbvRKHPoi2lEjo
 hm9RW6qgLBI09eR2lhFR4hstuRY3GxhwRzwiMlu0XWYgQdCyaygsR0vL/Fv7TCMAOdSU
 sLsQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE+ML1z0mm3FdhJweNrUgOq3AHgWbXG9wKGFhRFhAsjhGcPi4EVM1VrWQZsOeihOVuviN630ueG0rU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHZShfHEf5BmGtuhOG815d9ybGCy9Nb/pSWdMlTui8Lgs6GgIAh
 Y4As4gvliJVfqVWuce9TKxrpVUa5HMqq7Yri+derVw3Am+YXbh9C/qU=
X-Gm-Gg: AZFdTZcmwXqjqLcgUMcSPBtAwMN5+1NcSTWhhw8RjqfFq+kNsd8LMZU/+AACoBeEgCj
 Zn9Ze1R/Uq/7iT9cFyFnvWM2RoOcO6oivRAVjnchMojwxCLhUsAlFKCktsT4CvAT5f5G180jxXX
 oUJLI2jdCwJBIYmwtMWTfIdLs87ojtJ/NfaDcFD1JX+WkBJjW7oHqL36R/JEAPFIWdtTKg//mh1
 LNThIK1G9pPkDqUfF3Yg5Ia0133uYiJvuNK/YHo5KiwYGZbZk75iQJKzc5ZPBcPHBuy6UwhMMMa
 3mhFvXdWsKRxRFKmdNPO5VECWzDa07PRI59AUcMKXWyizlQ+Sr1izghdMjm94n90UzgULyRa2pN
 c1W1O2RYjM3nCk+JdYUOYS+70H23nZBnQ5lMZCZJHUfwEOLr6jONE9cKVfwhdjs53WEziS1z7eY
 Ag8uRw6ZQuCVCITbixpKFmy+M6q6RdO9D5eTEP4Mg+P5TpW/ZEcfPp8JSyi/xfGsnidckNIueGZ
 ziUZZQOnl36ooO5zEk/O8yW1ZvEsRSRNaylC/Wpu1WSAaigldne8gGkSWeldXlnDwsvBWJZskno
 PArAU3yJYxtIcwhGDXC2VVtSb47scwmD+b71nSjmILI1D/VVVTOrlQco0n237RHSxzOE
X-Received: by 2002:a17:90b:3ec4:b0:3b5:7d57:11ca with SMTP id
 98e67ed59e1d1-3b8dd377acfmr3034507a91.37.1797197947886; 
 Sun, 13 Dec 2026 13:39:07 -0800 (PST)
Received: from freddie-kane.lan ([71.212.222.246])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ea44c9e413sm1896206b3a.22.2026.12.13.13.39.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 13:39:07 -0800 (PST)
From: Burke Cates <burke.cates@gmail.com>
To: nabige.aala@oss.qualcomm.com
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org
Subject: Re: [PATCH] drm/msm: serialize cross-CRTC SSPP reassignment to fix
 underrun
Date: Sun, 13 Dec 2026 13:38:58 -0800
Message-ID: <20261213213858.1490372-1-burke.cates@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201-underrun-fix-v1-1-23af33abd2d7@oss.qualcomm.com>
References: <20261201-underrun-fix-v1-1-23af33abd2d7@oss.qualcomm.com>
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 04:29:02PM +0530, Nabige Aala wrote:
> SSPPs are shared hardware resources. When a virtual plane moves its SSPP
> from one CRTC to another, the reassigning commit can take the async
> (legacy cursor) path.

Thanks for this patch. I see these underruns on an ASUS Zenbook A16
(UX3607OA, Glymur) with a 120 Hz eDP panel and a 60 Hz USB-C monitor,
also without the legacy cursor path. Your patch stops them when I move
the mouse pointer between the displays. Both of Sashiko's points do show
up here, though.

Moving the pointer under Hyprland, which from its source sends one
nonblocking atomic commit per output, with the underrun counters from
debugfs:

                    pointer left     underruns
                     DP     eDP      DP    eDP
  no patch           51      50      14     13
  your patch         38      39       0      0

Without a patch, most moves from the monitor to the panel visibly
corrupted the monitor's picture. With yours I saw no glitch.

First point, the wait on every update: the panel drops to the monitor's
rate when both displays are busy. vkmark (fifo) on both at once:

                     eDP       DP
  no patch         119 FPS   60 FPS
  your patch        60 FPS   60 FPS

A small KMS test program shows the same: eDP stays at about 60 FPS with
your patch, even when no plane moves, and at 119.7 with the patches I
mention below.

Second point, a handover within one commit: the same program turns off
a cursor plane on eDP and turns on another one on DP in one commit. 50
such moves with your patch gave 4 underruns on eDP. With no other DMA
SSPP free, they gave 7 on eDP and 2 on DP. The numbers vary a lot
between runs, so they only show that it happens.

I have two patches that cover both points. I'm sending them as a
separate series with you in Cc, since two patches don't fit well in a
reply. The first one uses your atomic_commit_setup hook. The cover
letter has the results and the test program. Anything in the series is
free to use in a v2, and I'm happy to test one.

This was on one laptop, with v7.4-rc5 and out-of-tree Glymur patches,
including patches 1-3 of Dmitry's "drm/msm: fix SMMU fault dumps" v5.
The kernel with your patch also had two M31 eUSB2 PHY patches. I don't
expect them to matter here.

No Tested-by for this version because of the frame rate.

AI coding assistants helped run these tests and draft this reply, and
wrote the two patches and the test program; the results are from the
hardware runs.

Thanks,
Burke
