Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F9CC606A336
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:12:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FoEIKcBf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 53FF81124C5;
	Wed, 16 Dec 2026 08:12:44 +0000 (UTC)
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com
 [209.85.221.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 967F41124C5
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:12:12 +0000 (UTC)
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-4ac109a8a12so1182263f8f.3
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 00:12:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797408731; x=1798013531; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nVVLRREHrtbwsUjzbxmcE8oQA/JuY3lqXwZKWSWz1qw=;
 b=FoEIKcBfjM8f1oLXrAPvkbdIseZwUyP1p2hnFWHIbamT4l6+LS3y2os30ytyyBzSAU
 QhSI5htuhVCEkkU19i593Q4wY5QRiyyWdopHD44uVAplJizASROsoUTe7ry5NGSiYFn4
 ctcuLBbEhMHy6wJEmedTc8wIe4ZxFamZXV24dhD/c32Z4eug4G4sqh8ptitvQYZDFUtp
 Bz5z72qGf9TaqTUUax5MKsDpvmueFBN/vHigT9Euhum3Ya9IBXyqdP42JDYQfaoQtskG
 n+gWqkdfWuaMLA8Jl9ZbuP85KoC1+ikB1lIJ1Puu2O9R6iC73cWg6mwUl7bR3jWnRKCw
 mESQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797408731; x=1798013531;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=nVVLRREHrtbwsUjzbxmcE8oQA/JuY3lqXwZKWSWz1qw=;
 b=d50MayH+dH51jGG+bw7CkMpwhroicE8HCCuH+LDulpBqrm0T0W9AsYrCZ9/704Hp9G
 RdSxEVHJ4LLCqvNQQN0YLDW5W/REZy5goiAUYyUEc5ZHtWh03mF7VXwl6ZRSpXtFMJp3
 5KseHxi5DYq91vY1Opr6BeYjE8DJIo7hkd6P90z3/HA6dxbqNTqZRorGc6Jp6HM8H/7q
 Ijz5wafszRfOlpSCZAzeWMEHoCe/NcLs/AGsh9yIUaWE5ABbaZ0wTdh/uQ7fhaOhCnHE
 CvFtaXb1kYcxrGsqZvGtZOWpzrX4FrT0WoiRjiRSaPe2GSsS5Odiwz20H1gFiiwthOVN
 0dww==
X-Forwarded-Encrypted: i=1;
 AL+hErFJa4B6SYLa4mnRce8bTRccRkd65ebpYH7enFhc6yRGPllxq7XPfYWyrpbYGPfYyCTuD4APTF07qXs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHjmU9UX57CeP5zGRlAGsn3+bmtm5HSPMmIQrtjVPiqnmqd5dN9
 MHHBAXy0YFfPI+RA9TnsoTxmSCHj1RktkNgr9dv0aUR8MCBfuKKRitOC
X-Gm-Gg: AZFdTZexZ180CXxdOQyaZeuyIn+iRyZZZIli+CdZY7/VQ7XkTHVtUg+M5gq+hYYVbrW
 609NRoK/szKfTfXNU3JRu2PEGN9BN9CKg12RoQSz+PoooWH43bSmSURLwkwXdpagBLTGQeAW0lg
 I3TrrNzIEjy8GFyDNPxsjAl2sVfo3krRUVh+2On4FDndEQb2AXNovIgGsRJxJP3EuyqT/lEQ8N+
 u6tYFzvL0dLwt9tUL3S8fZRNz4uCym8oOZzA6p8xqATS88wil1tkAuBOQQq6Xj/yT7Up+mTzyA5
 nGPUjoo0fnkL6mo+o1x778v6JAyXe8PFUZsn+Hx6MRshliIYgyb//CtfAuf11BWgIWwvOadit1/
 c1W2Yw7JbOOxosy4UbI/fWixP7Esc8I2gs1VoDZGrMTz3/1KSblxcso/thmJg4F8S+5Oy5tGanK
 RygTXeKASNBmD7RBovIvEsITwVeE39n/1i3393pBxshgBZ5Uq23hnhPQVAE576ArXh5EKSJVho2
 UTPi8tjzalD0CXQ96giNDudNrJ8kQ5k56UjizAY6E3v0TYYiPTTqKz7pKXT/9qZFa5JOawE6w/K
 FYtRIoS4OMsLSrm0fCo6Aeizvv25CMiHO4Kq3yk8hlUEla7KdMAws5bVszydCy9yOQOvRhm2Yeo
 xmELdwULu2rq0MQ1fJMOG
X-Received: by 2002:a05:6000:2310:b0:4e4:b28e:f16e with SMTP id
 ffacd0b85a97d-4ea5cad0f2cmr3711210f8f.43.1797408730963; 
 Wed, 16 Dec 2026 00:12:10 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c8e6f9bsm3783207f8f.54.2026.12.16.00.12.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 00:12:10 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: chaoyi.chen@rock-chips.com
Cc: Midgy BALON <midgy971@gmail.com>, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 tomeu@tomeuvizoso.net, heiko@sntech.de, ogabbay@kernel.org,
 joro@8bytes.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 xxm@rock-chips.com, gahing@gahingwoo.com
Subject: Re: [PATCH 00/15] RK3568 NPU support for the rocket accelerator (RFC
 v5)
Date: Wed, 16 Dec 2026 09:12:10 +0100
Message-Id: <20261216081210.2333416-1-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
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

From: Midgy BALON <midgy971@gmail.com>

Hi Chaoyi,

Thanks for the review -- v6 (sent separately, [PATCH 00/13] ... (RFC v6))
addresses all of it:

- Cover: subject lines are rejoined (they were split by format-patch line
  wrapping), and the series is now ordered by subsystem (dt-bindings, dts,
  accel driver, iommu) so each maintainer can pick theirs; happy to split
  into separate series if you prefer.

- 03/15 (RK3568 SoC support): you're right that the noc_init callback was
  only adjusting the frequency.  v6 drops the probe-time rate change
  entirely -- the compute clock is left to the DT assigned-clocks
  (200 MHz) and later devfreq; the NPU runs jobs correctly at that rate
  with the power domain doing power-up and NoC de-idle.

- 04/15 (reset before detach): comment shortened, and your Reviewed-by is
  added as offered.

- 05/15 (keep domain attached across jobs): attached_domain is now
  cleared to NULL in the error path (right after iommu_detach_group), and
  the long comments are trimmed.  v6 also caches a refcounted
  struct rocket_vm * instead of the raw iommu_domain *, so closing the
  DRM fd can no longer free the domain while it is attached (that was the
  postclose WARN_ON in rk_iommu_domain_free).

- 14/15 (iommu): per Simon's hint, the DTE being 32-bit only constrains the
  page-table location, not the PA in the PTEs.  v6 therefore keeps the
  40-bit DMA mask and only adds GFP_DMA32 to the table allocations for
  "rockchip,rk3568-iommu" nodes.  (The NPU's AXI master is separately
  32-bit, so GEM buffers are still kept below 4 GiB by the rocket driver
  patch.)

Tested on ROCK 3B (RK3568, 8 GiB) with v6: conv2d-cal int8 maxdiff=1,
MobileNetV1 int8 top1 match, 99.2% exact, ~129 ms NPU vs ~156 ms CPU,
no faults, no WARN on fd close.

Best,
Midgy
