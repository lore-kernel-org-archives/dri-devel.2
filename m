Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD91E606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 13:35:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QbdtMll2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 239D310E59C;
	Mon,  7 Dec 2026 13:35:10 +0000 (UTC)
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com
 [209.85.214.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DD26710E9FE
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 13:35:03 +0000 (UTC)
Received: by mail-pl1-f174.google.com with SMTP id
 d9443c01a7336-2f04fab527eso30153835ad.0
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 05:35:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796650503; x=1797255303; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jSpTKKLMz/9/a7tObBskb76YEpArNixWrJQ51XgU+6o=;
 b=QbdtMll2oDV1luQMWy22PBet5baC8boKPvDEX9ZaGyNa5dpjWY1s0mNpu4yJEDsFWe
 w2vKM26kLDy0tD9DSaEm2nL9qMd3c7kfpfrHhwUOaPOIoSz2gOZ0T8Fx5XqKQc5VzNgY
 FlHX0o9dCis12xuVwkkm7/sUjAputWeJwPELoNQAFxtjDA4CUoPoVnozapX+uEa22LGQ
 WYzb7dA8PE0jiYWT98bp08obTI39XbDJlrTXabcBqENjyynCQ9ecyqnCM+IQJTRzqXD9
 mIpT3iGxwGWQovyvrGNWAu4bdUhaMM2YOCnls1MlwdVz1HWE8K7gKy8PVe2DBDks4DyP
 v0ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796650503; x=1797255303;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=jSpTKKLMz/9/a7tObBskb76YEpArNixWrJQ51XgU+6o=;
 b=VF+FBmBu8Bl0MJVJbjZMwFNxT2tuSETATMX77M8WZPV4SiLgh/ZdMFZlpM6vChPKim
 QhJ281UjaLSiEMLlEO2+XGTxE3ftlEmO3JRH8mvot1yHz0q1qiHX0w+A1Ai5RMuJV1Jy
 AB9AVAjsrXdEtMlPLIzLHSjTg8DHg7fuqCrSJspz+DJE+om7yMsrZs/pTSK15PZGx08a
 XbM3BVCyswT1eIrFHiQsUHv2CxpLQk9Uj5QKPsbnMosJFYgxmutMV10kiP7chp20aiLA
 R9TWb8sjtbVG5EzDM8p9sXZyTP1d1ADxrvDA2O2zch+TQd/Nhz60nCv0v06XOjImkjbZ
 IyKQ==
X-Gm-Message-State: AB4q+uHmyQ9pgpXpoSUS0EG3w1YU9Ks4WHCJ2bJYNlDsrqS1zqzG39kD
 gvnUk/a3ZT2ynHhkMZsbawCtHx9EUqDJB2b03kYsTch1TzL+aDc1JGvk
X-Gm-Gg: AZFdTZcMoDMO8CeuziltAHkbnJ/FvIpxLv8jURfCuBvve2q9Ac9YYspMczfF0PjEVah
 gTl1RigGS8EsD3Z6HhbI/O60usnSXE1Sprbq6qR0a0Tl1mckuOzYjfrroNFpdmcNM6hAIvEnIgb
 +PgQDosttCmvQtgODLLOXlgEU+g1GvYaV4DNXQPCgSEYr46/l9I/y+JK2janQuzOJBi2I+O+MH3
 eDZdGFYfUGtuPSkCQfWACMn17QbjVgXX24AhYu0qzlXcyAPfRFlj2u96ihGsDLWEOaZTftPWgWA
 xNit8YQtaDy6iR26DT7J6WIjdTs5HwGKE1la0aLguOpwgnpCB+mH1xZODfMKOoSW81GgClG6Vpr
 Q3Yze111Hqy+JQorL5/869BbJ9FdDqGhgJAGZ3UjCkxFc0lWjr8HY8wkxt0y1oxRW78COhlRipn
 nFZNOxUALImHy2EikfsMmJn9ANsRmawUkp5+bIqBrdWghSVUQ0yFDGFgDG5KautG7c/hU5NfY7g
 UWZNuuG9D2nWF3NyryKmFO4QvlTQ80CYEZN74FSHMnUPgBOPi5qp3+ZJDo+B0bYnG8TzIkoOf39
 nRYpqbYUHObIW6r8yWu1uOM3wOpF79LAbBzXGfQ=
X-Received: by 2002:a17:903:b8b:b0:2ed:fd82:e905 with SMTP id
 d9443c01a7336-2f1ba16eb86mr107951575ad.31.1796650503203; 
 Mon, 07 Dec 2026 05:35:03 -0800 (PST)
Received: from arch.localdomain ([152.175.35.65])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b791c0f1sm51307335ad.30.2026.12.07.05.35.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 05:35:02 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: sashiko-bot@kernel.org
Cc: dri-devel@lists.freedesktop.org, jerrysteve1101@gmail.com,
 sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v5 RESEND] drm/bridge: analogix_dp: use
 devm_phy_optional_get() for the DP PHY
Date: Mon,  7 Dec 2026 21:34:58 +0800
Message-ID: <20261207133458.440966-1-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-252168@kernel.org>
References: <sashiko-outbox-252168@kernel.org>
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

Hi Sashiko,

thanks for the review.

> Is this comment and the commit message accurate in stating that only
> RK3399 uses the built-in PHY and that the other supported Rockchip
> variants describe a separate PHY?

It is. Note that commit 2ebbeea89df4 ("drm/rockchip: analogix_dp: Add
support for RK3568") only adds driver-side support (the chip data and
the optional avdd-0v9/avdd-1v8 supplies); it does not add the RK3568
eDP node to DT. The DT node comes with the eDP PHY series:

https://lore.kernel.org/linux-rockchip/20261114083339.600986-4-damon.ding@rock-chips.com/

and it describes the separate Naneng eDP PHY:

	edp: edp@fe0c0000 {
		...
		phys = <&edp_phy>;
		phy-names = "dp";
		...
	};

So RK3568 is not another variant using a built-in PHY: it uses the
separate PHY exactly like RK3288, RK3576 and RK3588. RK3399 therefore
remains the only supported Rockchip variant whose eDP node has no
separate PHY, and the comment and commit message stay correct.

Thanks,
Jun
