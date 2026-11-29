Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3F71606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:15:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PjzOjMH9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AE36410F188;
	Mon, 30 Nov 2026 15:15:25 +0000 (UTC)
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com
 [209.85.128.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 86E5510EB9C
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 01:14:27 +0000 (UTC)
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bba5e17728so36327775e9.2
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 17:14:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795914866; x=1796519666; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JaoipX89hVoB/h8jH7GmWq4A4TV+4eK9hUQuNQb01nY=;
 b=PjzOjMH90jFsRsJBaCMKM3g3Vuq3oMh+p34wW1NGEMOWehJ4QdQSGQwhSoTLdQDHVq
 UsYJuEZxu4cgkc0Fqc+8/iQPhg+CpM5RktPGBFk4oRKwW7ordRMOggkTnLexzrg8TvMN
 N7SD7aHBulVSIUtjODe4t9aXoxM4UlzePfHfb1/jEic6rlYhPPcmDREr06sY//M3TtPv
 KvepJ4V7CH6s0phgJM/A0xdSH2Exg07MMR9PxlXaJF0oibcfhd9kLFIlfiyQNWfRTirm
 cMlC2UDOOBcl3s5OtHn9znt5z4Ao1/HrZcoRf7t8jFVBum6TtK5Frg3ejv18DoDih9Db
 MnLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795914866; x=1796519666;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=JaoipX89hVoB/h8jH7GmWq4A4TV+4eK9hUQuNQb01nY=;
 b=EHxtUBxfXQ1oRWnuhLCrwzcDHJk/igXG7Te5qfEsZaOjKguSzKy5qjcaNwjF/lg6H+
 +qEfZpHHql7WpuS6BlznbgQEnCBv8naAaHYHdDgDpWG90dvCOZDCrC6YP/gcoYuViKTD
 5TlJuFIcvfPXVkmIQ20ZdwYCVbgksd7ky1+CW+wZ1KzC7lRUxUtCFqBfkwUQBw/VaF87
 5t/rXH6jf/6Dr3roscdnlwLPEjBVSTxbyCEWuMl3UQjn2E8I7lJFNyhLbznY+B/il3BR
 5Us/Rkbvh1yEo2VpUnQeCgxxuxBRQ7PK43jrHO+tLxhC4Bndqzz0cCiGiosMsdjLLsv2
 B0WA==
X-Forwarded-Encrypted: i=1;
 AL+hErG7Vp0lZSJsBxYM/0HaHEXPlxrKxmli4qKzAtrzBGxKka8B9rYLUcMLb/PpffuX2pf/2XfEKlFym+g=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z98zw3VLxTvvE3ApKGAqghUAaApGAsLf82c7uNWFAnuH3cwfEV9
 BRuklwyhjbbIYhlt8xPRAVrOLjcSrgxl/B1FYm+TOC8VXMwKXtHJYmjs
X-Gm-Gg: AZFdTZeyohKoJWTfr12L2NE1G2wRnSynrHs64VpDC0R/rhcl7j/R7UmTaHuSm0gXaSz
 am3s9ltkKdcA9wRUtB7QOZJS6B03cS6wsvyn7jDaaVmfz3o+xEFTqU3fN4ukhR/qH1cHLVoWY2f
 3WAGJGnsLLxeOLrL0lTVizOzs15nLgJAOlKvseGs6VQnyO/JV66W8VUrVJhK/5HS9qg4REmVKkx
 dB6FLxf8DNMZoiWEk5UsrhcVLommDe+6PKqK5zywyHDu7Ukz1ZICcy5psXtoZSY4XyKykDd+nk7
 JJklycUu/OFVMy35BH3e61k9aVBQruOq8iDOljQq4GKXwKnUJn4hXYMwn4svztYPZCf2aAre+Dt
 qKNdnfQW4hcEm/LVr0gaoe7SDaaocNhxdMP1WNyVtGDsrquTg9UXB6sCqArqsumcbH8/tmX4aJ2
 xDdyMwpp3r1uM/DfXdubL70ZAQb1NWQwpSrYkwgiJncXLG7y2EVb+LsrotXLDJHO4i7OyI82PR+
 Dx1Ao95Lj4pTHY3FH2ppCT4x/zOiac0fEnOhpE7cIaDzLt8EQSPTjR4PTKRihA0xixuNAruOHJn
 V3C+3jUY1QoWF3iX8rI5eAnPLeeVwtb5I1d4Rb8WNAtIskCaGOWGFJPDm2jtFIEc/UYJPbBcFL4
 =
X-Received: by 2002:a05:600c:670b:b0:4a6:30c3:1114 with SMTP id
 5b1f17b1804b1-4bb88922df3mr554005625e9.12.1795914865840; 
 Sat, 28 Nov 2026 17:14:25 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de.
 [188.245.103.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb906d6a13sm477160375e9.3.2026.11.28.17.14.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 17:14:24 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Vladimir Bely <vlwwwwww@gmail.com>
Subject: Re: [PATCH] drm/msm/dsi: skip dsi_wait4video_eng_busy() when
 BLOCK_DMA_WITHIN_FRAME is set
Date: Sun, 29 Nov 2026 04:14:22 +0300
Message-ID: <20261129011422.1009919-1-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-239188@kernel.org>
References: <20261129000502.983904-1-vlwwwwww@gmail.com>
 <sashiko-outbox-239188@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 30 Nov 2026 15:13:06 +0000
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
X-Spam-Status: No, score=-4.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FROM_LOCAL_NOVOWEL,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for the review. Indeed, BLOCK_DMA_WITHIN_FRAME arbitrates
command-mode MDP vs DMA rather than video-mode BLLP, so gating the
video-mode wait on it is wrong and skipping dsi_wait4video_eng_busy()
unconditionally would risk triggering DMA near the end of BLLP on
other video-mode panels (and dsi_ctrl_config() was renamed to
dsi_ctrl_enable()).

Please drop this patch.
