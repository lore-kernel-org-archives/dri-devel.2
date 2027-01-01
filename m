Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B613E606A684
	for <dri-devel@archiver.kernel.org>; Fri,  1 Jan 2027 12:23:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ePczOnNZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 078EF10E452;
	Fri,  1 Jan 2027 12:23:33 +0000 (UTC)
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com
 [209.85.210.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1831710E0BF
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 12:23:27 +0000 (UTC)
Received: by mail-pf1-f180.google.com with SMTP id
 d2e1a72fcca58-8dfd7870927so5340435b3a.1
 for <dri-devel@lists.freedesktop.org>; Fri, 01 Jan 2027 04:23:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798806206; x=1799411006; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=a58U6NwUcuPhXbc5uYlWHdAxFlM/mZAb6EyGHGFPohs=;
 b=ePczOnNZqe/ZnDARv4EU+dZWZeMTIC37P+uq5megdwsAykLM737pgWlr3mz0zMkUc0
 5pRXBoc4UzsqV+15Z/yaZPqUgv9jqWqwqLt0F0uOyPsxQWVZ5Gr3OkZgObZqxVJD/+N7
 psE6vwhbW1OW1Kw+nqspZ5DHglTmS2LciVHyo8y+cNp4jUrA0jnwhvv7xM9JJGvgN5DX
 V31+QF3Joex5Pg/MzRXMSLY5zN0MadGphy2BbzXOapT8f7+BjyeCcYlbo9pbyHUlI9YL
 O0SiowosQveqUjdNOUQ0RGum4iUwf4aJ2rdPzVvZPAe7/kILrdNMULoiBWI69UdOKmzh
 mK9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798806206; x=1799411006;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=a58U6NwUcuPhXbc5uYlWHdAxFlM/mZAb6EyGHGFPohs=;
 b=PMBXL2ljFWfI5xG72XBZrHSdhJ9TaQ9dIjlfh8Uw5qNqVD+4+50IDeGjiOz9UQnDpl
 bfw/qq6mYoxIT3zNFTvljXyZ9fTuQLBWKppFFpicjMZZC0mde8/qGn3dti+lbmQD4nFR
 ITMBEcJxmDL+qhZBb/OoMwjD4U6afu2fhS9Sa0OcgMIUAmcGsqLDlmAr1EFBehmU9yyr
 x9u9LmnA2iPV4MZzfGjeTeNTL+06in+2KzusKAXKeNYjrxPysYd+iDBxjPtztk5YpB5F
 ly8G90+Fn8YYmZ046/XAD3b7+NQpQnlMXqn7+YMpchXin60opSOTo5DLcBTzbHWZdOpK
 c2ug==
X-Forwarded-Encrypted: i=1;
 AL+hErH+dvH4QtwNBClA1091pZ8ko+zrZyV5Lw6rbYz57j9KR57gplrAe9CzoinOoUL/dXSiuecPypQZyqE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE+Mf//kxdctKGZVe2TyJZZ8nbPN9Yz3ge/av1dXOuwXnF67ueM
 ULmKJwf8bcNJx1MEvT0wXqj11NviMwCLWqNQSNKefOXVyFaz4ElC8zk=
X-Gm-Gg: AZFdTZeNqZPmyd8kk8QKhxjbdn36uilYKJWicSiJSCRz9yjLSLHLKMYVWjVz8sbs13L
 qOYhYrKYrhPLTJm1W5+/MFlSVdrXYXsV7RlUH0t72jve8Hbq66fSmdg7+mAN9Zl1e1GPuNnxftX
 wCP43dmDOYB2PPAJ94qd8cy+O8H8US87DWBUj4jC6cG9fkf/mg4QwtM9FI41sN4jNlUU64mV5La
 MgeOGI1F9VQkdoVnq5s9dYnn8Qd48mxE9HInnwePz6SoMOO9OMhnHby1LaqQ9eU+hqpngk24gB7
 yBnieVbfNdA6gLUN3xwroHEB5vdPEaN9ibPwIztM70FA/oLFumWb0lIM2OOPKvn9yPLRWyV/ppB
 dYPOymQFqGgv7DIMuToKqmWVAlz4XNZemYOcrSsKfjGGRc8jUiAi9SRKenOsc0ft4iLX4nvolXw
 Hxq8hqOBPzlxDlPdK5O3wGaUQs5uiAUY5DgtZx8BLajozWg/DGmw5fWw6jO1g/kC+q96xVzZzsQ
 wNXwB1QQJcBaaBBLj7X/K3hJPD5BawScXuTcna9iSqV88JapGUsYnsK2j/wZ/42KigrRGi4kkvt
 q5K4O9qIXJHi3VSDnF4uoJkrOhHzT8tuc35vrmEaawKA9bu8gCuXfPSir+zCTw==
X-Received: by 2002:a05:6a00:1708:b0:8e0:632:bf4 with SMTP id
 d2e1a72fcca58-8f274c08aabmr25274978b3a.3.1798806206493; 
 Fri, 01 Jan 2027 04:23:26 -0800 (PST)
Received: from CONGTHANH ([2001:ee0:8202:a50d:9dc4:e2c:3c5a:e940])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462525e9sm29075211b3a.21.2027.01.01.04.23.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 04:23:25 -0800 (PST)
From: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
To: robh@kernel.org,
	tomeu@tomeuvizoso.net
Cc: ogabbay@kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] accel: ethosu: Job timeout fixes
Date: Fri,  1 Jan 2027 19:23:20 +0700
Message-ID: <20270101122322.637080-1-congthanh.ml.2509@gmail.com>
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
210 did.

I made the timeout handler wait up to 30 ms for the next job to start. It
cancelled another client's job in 22 of 27 calls without the fixes and in
0 of 29 with them.

Tested on U65 only. The soft reset never failed on the board, so the
fallback in patch 2 was only tested on an emulated NPU.

Patch 8 of Rob's v4 series [1] touches the same function. I can rebase on
it if needed. I can also send a reproducer in private.

[1] https://lore.kernel.org/dri-devel/20261029-ethosu-fixes-v4-8-4aa25e22578e@kernel.org/

Tools: I used Claude (Anthropic) to find the bugs and to write the
patches and tests. I reproduced the hang on my board, reviewed every line
and take full responsibility for the patches.

Nguyen Cong Thanh (2):
  accel: ethosu: Fix race between job timeout and completion
  accel: ethosu: Use a soft reset on job timeout

 drivers/accel/ethosu/ethosu_drv.c |  2 +-
 drivers/accel/ethosu/ethosu_drv.h |  3 +++
 drivers/accel/ethosu/ethosu_job.c | 18 +++++++++++++++---
 3 files changed, 19 insertions(+), 4 deletions(-)

-- 
2.34.1

