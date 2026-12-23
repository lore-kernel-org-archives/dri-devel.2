Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32A08606A336
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 20:52:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FRtWchva
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9919410E807;
	Wed, 23 Dec 2026 20:52:44 +0000 (UTC)
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com
 [209.85.221.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 383E710E7E3
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 20:52:38 +0000 (UTC)
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4f06b3122d6so1603216f8f.1
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:52:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798059156; x=1798663956; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+7vAIOq/RIvxlUoW109leLonqaomxN32QC13W7H9v8g=;
 b=FRtWchvabVbfGLYjfi1xYR7NqR704eTNd6BdcFF7c9Lfv9l3DK0vh21LZwnJOE0Wjt
 qFebHBg8VAguv9Ip/tjjZ4EP2kyXoYhkaXBAjEpi1PiuKH5juYaOlbYDryKP+RLZrwrd
 oa7sWwXa0JuBHjJQLy2yu+MwLgE3TsafzOD5+tj0ulNiza+3ZdaNgbe0CyrBxTRHPHcU
 DEUBO8uPPZ2b+gEARWgGfUNykZ5lPQZZalQljalG6JGiz7ySCcJ7r6RUEFVOLw4p0ZVM
 +31mvWIDT7JSzRdiK+qYjChH7Uqv1pt1qHmrsznTiqAFi+7QiOt9N3Fc406xnCZqLgw8
 /TSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798059156; x=1798663956;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+7vAIOq/RIvxlUoW109leLonqaomxN32QC13W7H9v8g=;
 b=TynS/EmLJgTGNFPASQLnDAewcpRpVShIFsNVlyGbmuTFMyDdFxYtLsYKJP2XnI2Qe7
 LPW9AR2pof6thht9SsTnfWQuPFg71dWsgg9w34IQXAsh6zeTrosy7E2E2dgDeRRuxMvD
 BYhiUdbXwYqVafQwg2x+Tz6odjdwmrGVrYBp9C/0jdOXKCymdBAheHVlnAmDPMYsKpqJ
 oUhywgRUXlVqV9sm255MLGFyKN+uTreyOPGNTJmVg3wQED8hSeqN6WVWntoK127v5Dni
 4BV5ODL4LO4B0XOz1Yg6O70t9KiJ59L+JhDuclJqvCkIj6KQDv/iRlXp+pg4ly4+cSKu
 7MDg==
X-Forwarded-Encrypted: i=1;
 AL+hErF9disDG2/IlSHvNoA8uDkURD7JhuheViHhrSvDDEuhYdXGrmudkXqu4PID/xoEnBVQQYlqgNd2ILU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFtOtqgbygfnrQ3lqwmD5/y9xI+Ih5sSpWjpLdUMJqfC6oX4qTg
 j0m6ZQM+C9zX3mOHDCk8vOzbd1oXcXx7Ch4w9eboqafqJ8uMZpEq7g2f
X-Gm-Gg: AZFdTZd7xhDZUdpCKC2AdcLw03DeuVYiI7XV+GpVLBxCoNtYvx5ZM6AGlQpgd0wfbNN
 f8kkiSQfvQTC0fuC80tA8uhwQNKReOzET3vMAsZGVwfYbVesJWjJ2cjqAL8fxXYCVCni0g91LO4
 QrLScmyZvJpOql1JpA41x6rhYXgbjkr7cJHu30lYm7+EnROVEi0CX2hfXq9PaGaPGnj5br2p1/A
 p5BCB6897XNTrIPApAjTI5XNkDd3oYE9CgLrIGR5M8kKdbez58oEMATO1jROI/dxhZYNPkewZYK
 rrEC/zEP1iaeoWg9WHRvBpeEAC1ztsf/HMvl9NvccalxEasFluyrFE01Iq/tfG+OTBvC158977c
 amTatQtATBFqbljmbEDz6N/RnUmj7sge0a9u4gflQarqlTrAnS53Ur6yaqZVSRLDnrTbxI1IsVp
 +UBaKNY8dn7qdAguHkm3N7CEr2SxXSj5HpL2VIrKb4BGb6IlvTjthuhye0EgkMdLMurlAc2Zdh+
 wC4ejOFUQwcaBx6ctGZMCjgbXANvSyUSOh5vynHQFTQnvHwODZ3xJbn37v+2U08yXrU6FawMzxh
 dz0202g+bG6N+ON2T/TlaXn4DY/DEd7/EW1aJyq2wWejlM6m1x+C3vRrErRd8+MkycEoe8wo
X-Received: by 2002:a05:6000:40dc:b0:4ef:e4e8:324f with SMTP id
 ffacd0b85a97d-4f00dbfc82dmr12040296f8f.22.1798059156317; 
 Wed, 23 Dec 2026 12:52:36 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef44748f1dsm30726620f8f.21.2026.12.23.12.52.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 12:52:35 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Thomas Zimmermann <tzimmermann@suse.de>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kamlesh Gurudasani <kamlesh.gurudasani@gmail.com>,
 David Lechner <david@lechnology.com>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v2 0/3] drm/mipi-dbi: Send the damaged areas separately
Date: Wed, 23 Dec 2026 21:52:30 +0100
Message-ID: <20261223205233.1381910-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223201438.1149639-1-angelo.compagnucci@gmail.com>
References: <20261223201438.1149639-1-angelo.compagnucci@gmail.com>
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The MIPI DBI helpers send one rectangle around all the damage clips. On
a slow SPI bus this is expensive: two small changes at two corners send
the whole screen. Patch 3 sends the clips separately when this is
cheaper.

Patch 1 fixes an old bug of ili9486 with updates of 16 pixels or less,
which are more frequent with patch 3. Patch 2 moves the CPU access out of
the copy, so that several clips need only one.

Tested on 7.4-rc7 with an ILI9486 display on an Allwinner T113-S3 board.
Compile-tested on drm-misc-next. The ili9225 change is only
compile-tested.

Changes in v2:
- New patch 1, for the small pixel writes [Sashiko]
- New patch 2, for one CPU access per update [Sashiko]
- Patch 3: send one rectangle when the clips cost more. This also limits
  the work for many clips [Sashiko]

Angelo Compagnucci (3):
  drm/ili9486: Don't widen small pixel writes
  drm/mipi-dbi: Move the CPU access out of mipi_dbi_buf_copy()
  drm/mipi-dbi: Send the damaged areas separately

 drivers/gpu/drm/drm_mipi_dbi.c | 61 ++++++++++++++++++++++++++++------
 drivers/gpu/drm/tiny/ili9225.c |  4 +++
 drivers/gpu/drm/tiny/ili9486.c |  2 +-
 3 files changed, 56 insertions(+), 11 deletions(-)

-- 
2.53.0

