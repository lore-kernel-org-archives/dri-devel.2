Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BC2E606A68B
	for <dri-devel@archiver.kernel.org>; Fri,  1 Jan 2027 15:24:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pFaUNkAr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A3F8F10E4C0;
	Fri,  1 Jan 2027 15:24:30 +0000 (UTC)
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com
 [209.85.214.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A678B10E183
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 15:24:23 +0000 (UTC)
Received: by mail-pl1-f173.google.com with SMTP id
 d9443c01a7336-2f743644693so49526695ad.3
 for <dri-devel@lists.freedesktop.org>; Fri, 01 Jan 2027 07:24:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798817063; x=1799421863; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=SNqpowSJQiFslX9VoIVRjrS8Ez/SCKOenpJZGqjObUs=;
 b=pFaUNkArVFUoyic+vZfnJ6vJ5ih8l6FfQmG/pAcAUpjDTWA51+ou5ql4OToiRvUxfx
 RLOQqqgS4vP5EihT4qSeaQ+NqOyVpdwzGRfyZPgV857cWeAcjwFZ7Dv9bT6jwF1MI7XO
 5LsZ2mw1k+Zq7/rQNs+BfumOFfdfw0dhVLEMO61Kpw2mq3ocHNEb0Cr979nUPeCWxtP9
 H8YdNDNx44wq92+YbpFBvjCxMn/tSjbP3j5LtUEORMXschcQL02c2fOCevuLv7P1aU4q
 QJSZrQUl/Po/BD17tHN4gwV2La6uzL0MjQHRn8qEdjRzkjK01CUO9mnm6LgUGL1Er2O5
 6JtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798817063; x=1799421863;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SNqpowSJQiFslX9VoIVRjrS8Ez/SCKOenpJZGqjObUs=;
 b=kwPYrE5MCGa8w/MBez9cokUOMOfMGq8Gjyz7+PT5cVLvwrv/ZGYc/p/AVQcwphRxe/
 JvoaEoh0jQugkqusEhiIqitVb6BsSerk4V537qInvDik8Lf6dNAGQpAPnvXAQumUqmW9
 LCRCFBR/Ry5t0Qj7k0cJa70Y9SoSrzpkm+dmdULt8aCixBsCdqrykcGE6bhZDuC6JtYF
 qFA3vMkeBQqgixXHcbk1rj81UAIRPNrqZRC8RSeSr5Hqpb2n0GtrBFLgc1jFYp6bG7Nn
 J9YTf/+rYefkX96epO14/0MShb92FiDvi1ye49bNLBVdQSI8gQjBpqbIcAlSMRk9uYkP
 Qt1g==
X-Forwarded-Encrypted: i=1;
 AL+hErFHEw2C6fju3zqHPWcufAQvwHDoVHfHeaIYdjQXX5U+iTHOBHRKaRMoGyYJMFhrD1zcUUGC125rVqE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE6cuoMjNQ2MaStyMVvSoQpyp3JwsafSamhmYmC9UBJ8Ty3zVZI
 bYNYQdRqi3Fc1W/XgK0xfrbgwbo0hzIRjR9due/dm9rVH9USQppuEeU=
X-Gm-Gg: AZFdTZciVbA7mJaYX9x9Bk4FC5Gw/DgFGWtdk0ENpeoCbS3xqoNrSsdJUfIjZm1q6Sh
 nrUT1haUanMi9W7a4EBEJNbiJrq/ssH0wqbjvxz34PQ0aF1xFH/aFdEnY3plVk6/6jLkFYllPmE
 fLbYC8tryYsEgUnebObDOCWcGdX4rX1xzIje2YOvA0FpxRLXhBVlvLaQ/RSwqeAb6a2BvgaeOQh
 YFeeKHtlAINQzY4HKkvPF6ydXLX01wuZZyy3Kjoi+x8wj97n2149b26u0I5kN+e6CT5A69yHF1J
 z4YNI2gCTxTMvg20+XL0e51pIEAVD288D0UFrUrWCak1kerManxpDDbn8HSQyDj9ySjPiLr0J5K
 3lkVAhYc52xzLTDXL+KzTCiER96hbAk7H0j6ftGqPTALOA6JKSIC7VXIpt7VJ48F6K/lSnw9qnB
 C48qdVyFqhQEoM9L7ztfNYsjFOSWZHFpyxKPkcalales6mpp5DrUHDGpAvteZPkn5Vt5Eyp34Sb
 hNIdqudueXYE2Q0TRaW8tmZj6wLjgY91Wk1pSwMxMYELjZEqq0VOpAARYSMOHyD7A7YppRSeTqi
 7l5XOS2jSb5SHHFXDjg2YMpSgefnGU3M3uv4ZL/OhaQNK4Kg0ZnWl6RKi38orYTTqWSLZ0c5I8Y
 MhTlIWCca
X-Received: by 2002:a17:902:d48e:b0:2f8:271a:e0ba with SMTP id
 d9443c01a7336-2f8271ae26amr129170885ad.60.1798817062990; 
 Fri, 01 Jan 2027 07:24:22 -0800 (PST)
Received: from CONGTHANH ([2001:ee0:8202:a50d:9dc4:e2c:3c5a:e940])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f7ee188cafsm138273355ad.23.2027.01.01.07.24.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 07:24:22 -0800 (PST)
From: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
To: robh@kernel.org,
	tomeu@tomeuvizoso.net
Cc: ogabbay@kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] accel: ethosu: Job timeout fixes
Date: Fri,  1 Jan 2027 22:24:12 +0700
Message-ID: <20270101152414.685388-1-congthanh.ml.2509@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.2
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two fixes for the job timeout handler, based on drm-misc-fixes.

On i.MX93, 16 of 45 job timeouts hung the board. With the fixes, none of
204 did.

I made the timeout handler wait up to 30 ms for the next job to start. It
cancelled another client's job in 22 of 27 calls without the fixes and in
0 of 27 with them.

Tested on U65 only. The soft reset never failed on the board, so the
fallback in patch 2 was only tested on an emulated NPU. The two issues
fixed in v2 were also only reproduced there.

Patch 8 of Rob's v4 series [1] touches the same function. I can rebase on
it if needed. I can also send a reproducer in private.

Changes in v2:
- Patch 1: Pause the scheduler instead of disabling the IRQ. This closes
  a remaining race, and the IRQ is no longer re-enabled with the clocks
  off (Sashiko).
- Patch 2: No change, only rebased.

v1: https://lore.kernel.org/dri-devel/20270101122322.637080-1-congthanh.ml.2509@gmail.com/
[1] https://lore.kernel.org/dri-devel/20261029-ethosu-fixes-v4-8-4aa25e22578e@kernel.org/

Tools: Claude (Anthropic) assisted in spotting these issues and drafting
the patches and tests. All changes were reviewed by me and verified on
i.MX93 hardware, except as noted above.

Nguyen Cong Thanh (2):
  accel: ethosu: Fix race between job timeout and completion
  accel: ethosu: Use a soft reset on job timeout

 drivers/accel/ethosu/ethosu_drv.c |  2 +-
 drivers/accel/ethosu/ethosu_drv.h |  3 +++
 drivers/accel/ethosu/ethosu_job.c | 21 ++++++++++++++++++---
 3 files changed, 22 insertions(+), 4 deletions(-)

-- 
2.34.1

