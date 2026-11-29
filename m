Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AEFE606A327
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:17:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b3MD/7Dl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B02BA10F1B0;
	Mon, 30 Nov 2026 15:17:21 +0000 (UTC)
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com
 [209.85.221.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A89ED10E512
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 09:38:34 +0000 (UTC)
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-48dfc0421d9so8586325f8f.1
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 01:38:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795945113; x=1796549913; darn=lists.freedesktop.org;
 h=to:cc:date:message-id:subject:mime-version
 :content-transfer-encoding:content-type:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RHw9mRGDQ8OihYPBsAutX8aFwDq+KGLyaDqzyUHqSpU=;
 b=b3MD/7DlkFBU7UH+ebQ4phiORI5CkZ3OFIrEroG+dec7ue12TC+J3OyeKhfu/Qp24X
 t6LHpQt7kINrYN25W0AYbGAQcy1V8WPKD3u4p64Gz2jIOLsFaItEC62rOFSXi1v5IMAT
 xYBj7Jeb6lSy38FcM0kwg6iDzegGlZrHxHMq84Lt3H7YqrOKeAFq4s7fNWw8USgvqdb1
 MjlgNo63ne/85HN9gyk8G2IWaDScwIcBy1VGNn21mWD79/3XABE36IBuvuL0ZoNrD7d4
 8A3JIvqpdP456cY57H/MAkzfCAICiJrUUDhtlwcb/iFetaPlDOn6Zanm3fEcMQOtSMj3
 7ewQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795945113; x=1796549913;
 h=to:cc:date:message-id:subject:mime-version
 :content-transfer-encoding:content-type:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=RHw9mRGDQ8OihYPBsAutX8aFwDq+KGLyaDqzyUHqSpU=;
 b=gaPLJnOlMZzFTSeqvSnt7aVoKqYk1MFhOTSX1nKmttmIrsFuXxyALqYBz4feTnShHm
 IdsClzKhutziCqk2O6SolLL/b2aDtJCkyo1qxCPUK7AnzPhp3Sm83Q4Lv4S2SIWsqQEB
 WdkIdYDspkEUJENok5kkE9Zl7Xy2B7fpXUyMLmD+5Ph5Hp31gZrKMEBicMornvJPilgH
 fF8P7TRwf3Eh9E34a/i7YYAWpoKCwaPmCez6Xzsa2JtuOVJGzdbtzMFd6Z8NIjWV9sVG
 +jHxn9vlS2hLLpEZv2FSgXZD2nFeZGGUlkTG0OBxsbvnctwz2PCUfDlnOo3AXDr4my8K
 Q4SA==
X-Forwarded-Encrypted: i=1;
 AL+hErEWH6es6DBQO5NA5CtQ//SUrNNpFJRWHMZw9OnFScXC1TX0k3X1Vm+BjbAI1yvWrApqRfc+PBXhAFQ=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/MW/gP/V5g8ULm6tDuztqvTkzoTE34FkAuP0s+xs9jl60ctShk
 7LMVy8xRH/qyr7uQZtTZQWBqsjJ76OWWpHmV+VVxCVSPyqe6qwOlhhk=
X-Gm-Gg: AZFdTZcy8kUYQ3+gMQeBqSu8VwdlmEeQyZqdCRBPpoGgOjFeLAJwtSfL9w2y25jBCup
 xsK9tDbb3aXTOnh/dYACgPk/4z3qZtNXfyQ/UiJKEcM0aztdgSVbi2VD90c0zNlcI6wUZ7sh1fJ
 rVP59JAebuEcT/U5DBQGBNrvMeGoPMi50ieI0SWBCeIgaxtYeX/5+ZPAB4q+MblxRusDfXI0L0L
 DDS7mDTuAvJvMaOjbsw+XTjQNGgpq6chXzkOOlIJvE4E2k/5aNZWtrp/+J/hnOvZL8AIxAb03D0
 IBrsIBqBGQeICibTOfFt3Lxv0Pt0Fnso8xl5aD0+b9bo8AWnluJqFuIsUQAe+PHb2ogv3MaXkH2
 69c6Re3Hr0wcabG2TivJfqc0Rlv2k4qGzw5Fu0wCU2HUHo3DnQUBa4aSpnrCR49bi0dVLgr45d1
 KtJisjD8M2/iY3Yah2LoQEswRaCtbHXbxfdLkemlU3hCEpd84U6sqLAhbH/IRZI6GOOT6s+LvzN
 rooTMwNnFma0pGbXvQ55AKCZkqWlRLqfZdAo+DlxlP2e/uqvu73STWstZstSJbds/fOj18M/pRD
 SsEOtJDC99BRJ/KwdVKN+kZHYRWvCEajjEpfognwAUSBfjt1dDWv/p+edsgjm/XF2lu1Iy+YloN
 8p7Zz
X-Received: by 2002:a5d:5d0e:0:b0:48d:f831:2681 with SMTP id
 ffacd0b85a97d-4abb7d465a9mr65540162f8f.38.1795945112814; 
 Sun, 29 Nov 2026 01:38:32 -0800 (PST)
Received: from smtpclient.apple ([151.35.243.10])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b9add26sm58407009f8f.44.2026.11.29.01.38.29
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Sun, 29 Nov 2026 01:38:31 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: rk3588: VOP IOMMU faults at boot while the firmware window is on
Message-Id: <16FDB47B-9986-417E-B081-89A381BE9411@gmail.com>
Date: Sun, 29 Nov 2026 10:38:19 +0100
Cc: Chaoyi Chen <chaoyi.chen@rock-chips.com>,
 Damon Ding <damon.ding@rock-chips.com>,
 Jagan Teki <jagan@amarulasolutions.com>, Lucas Tanure <tanure@linux.com>,
 Jiaxing Hu <gahing@gahingwoo.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
 iommu@lists.linux.dev, dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org
To: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>, Heiko Stuebner <heiko@sntech.de>,
 Sandy Huang <hjc@rock-chips.com>, Andy Yan <andyshrk@163.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Mailman-Approved-At: Mon, 30 Nov 2026 15:17:20 +0000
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
X-Spam-Status: No, score=-1.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On a ROCK 5B+ (RK3588) booted from EDK2 with the display on, plain
v7.4-rc4 logs this around the VOP bind:

 platform fdd90000.vop: Adding to iommu group 7
 ...
 rk_iommu fdd97e00.iommu: Enable stall request timed out, status: =
0x00001d
 rk_iommu fdd97e00.iommu: Enable stall request timed out, status: =
0x00030b
 rockchip-drm display-subsystem: bound fdd90000.vop (ops =
vop2_component_ops)
 rk_iommu fdd97e00.iommu: Page fault at 0x00000000e6810000 of type read

Bank 0 stalls. Bank 1 is paging with a page fault active, bus id 0xc,
and never stalls. The stall lines and a page fault come once more
about 13 s into the boot.

This looks like what Jagan Teki reported for RK3328 in 2023 [1], where
Robin pointed out that resetting the IOMMU while bootloader framebuffer
traffic is still going through is a problem of its own. Lucas Tanure's
PX30 patch from 14 Nov [2] deals with the same kind of master at reboot.

What I traced here: the firmware leaves one window enabled (Esmart2 on
VP2) and it keeps reading its framebuffer. Paging is first enabled from
the IOMMU's runtime resume, the read faults because that address is not
mapped, and the stall times out. b10d5920cafa acks the stale fault, but
the window is still running and faults again at once. A 7.2-rc5 tree
without that commit logs the same two lines. Jiaxing Hu's patch from
23 Nov [3] does not change them either: both banks report paging
enabled, so its check does not trigger.

As an experiment, on a tree with Collabora's rockchip-devel on top, I
disabled that window, put VP2 in standby and waited for it before
letting the IOMMU enable paging. That took 22 and 31 ms in two boots
and the two lines were gone in both. The hack does it from
rockchip-iommu.c by writing VOP registers, so it is not a patch. I can
post it for reference.

Where should this be handled? The driver has no get_resv_regions, so
iommu-addresses on a firmware framebuffer node would not help today.
The reset that Collabora's tree does in vop2_bind() comes after the
first paging enable: with it the page fault line is gone, the two stall
lines stay. Or is the firmware expected to turn the display
off?

One board, one firmware (EDK2 v1.1.1 for the ROCK 5B+). The plain
v7.4-rc4 log is from a single boot; the Collabora-based tree shows the
two stall lines on every boot.

LLM agents (OpenAI Codex and Hermes) wrote the instrumentation and ran
the boots on my board, and Claude helped write this mail. I went
through the traces quoted here.

Francesco

[1] =
https://lore.kernel.org/all/20230330131746.1475514-2-jagan@amarulasolution=
s.com/
[2] https://lore.kernel.org/all/20261114133738.52817-1-tanure@linux.com/
[3] =
https://lore.kernel.org/all/20261123235154.315460-1-gahing@gahingwoo.com/
