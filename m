Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10D3B606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 09:36:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=izMvNpXV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 25E6A11293F;
	Thu, 10 Dec 2026 09:36:27 +0000 (UTC)
Received: from mail-ej2-f11.google.com (mail-ej2-f11.google.com
 [74.125.228.139])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E6E2D10E279
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 17:54:42 +0000 (UTC)
Received: by mail-ej2-f11.google.com with SMTP id
 a640c23a62f3a-c556503e58fso37815366b.1
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 09:54:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796838881; x=1797443681; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GwFCB300W2ShpQxeDpfmjKKDNjN0WJr2FDQtaDJbLrY=;
 b=izMvNpXVrtgviCOhw2ozd922toMH8lZkTeN1CFruHrBElTviQEkN5nGEM2b3XFA1Nt
 +Y48fHd/6q52ISgQXrKpkdu7ISHDS8Z+ibAPxim/32fbwGLI2mPGWTxdOqxCTc+vnpJ6
 woKV1mreFqOuzLYOk/y04pXhzFtOSvyXOFwm8H33myxKlvpxyc1w3k4PPO8QSs+eirl4
 4jRB7KwsO6CxkMmRqm2tu/+gwL0zNKEk/QErP/HBmWx0Q8dPs+lSKmf55fuwXfZ+EdM0
 vU98ONWPsUqWu4lYY4phT2y+fn3QouWFNy/J82DLhQNbFJG5C5AFKTfWD9PkC88B8WVh
 DeQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796838881; x=1797443681;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=GwFCB300W2ShpQxeDpfmjKKDNjN0WJr2FDQtaDJbLrY=;
 b=nYmbz/30H0YXTLFl1i+X1OeimCdL5YN+b10PBHCqd+0kN1TQlsb+aIdP57SgeBRpuT
 iCwadp+PJQEZMEASQO3dNI/CsXxt7GPcn2PMkhfNcjXa9WE+j1jkoJeVcy3zAAzpOF2N
 TPRnDhnKAr+IkuX1fdc+GEQKAj58gkdZKUFbbOH7Qa8NCltxkQ4onlbL4ROFlLe1O6Fq
 lCOQWylYHKDJIYJoydOuUneQ4vtdcDyzuNxOIv8gS/Chm7UkEiI3A8D6fwMfd3hFBqEQ
 xnQd7zemSeucdB9J9DYlkAq8gRMOVB5B49wIVo6zS2jTLjNjnzonriQk9Of4YXPJCtG0
 EFjw==
X-Forwarded-Encrypted: i=1;
 AL+hErG0xvx4ukPlL2w3r4a1wG8bOWyi1lCFNAnQmA/hPM8He/MF4KbpYQWNMXBp3np+6duEzTNxq1E3CMo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGLMn9vEL30nq85apnFZBuTqvlOsT0W+MmYK2qY5445CIe20PBC
 UCrU/YEXBaZhXpiwNuMia2hvUpj2cver3vMRajfoDeq0TaTIz679JqoN
X-Gm-Gg: AZFdTZfO9hLCPstO4JS3XMN4okC7d80hAsYylFUsA9oDPvv2/otSA91IRBwUAa8BJ9x
 U3y8LliLbfbNf9JPglvCoWNd3dUNrbZ5FiAzHOBbtH0ta8LCWGCPHkS69Cb7nR1URZ754zYHzv5
 ZkByUHghtCtP1BNONwM3b5PgFygXdZ0pI0/M10VGhBZ9p3qnSCZEE8QCz1CqToXuQgfjgrUa485
 +71FTnFUknrDDAS0FhaVWHZ96bmm76WpP1xl2qSTwhzLNUVvZJmJwpf0En/04nQa5pVQHLHH60C
 KxRzHGmefl9qV5YMydoN0nHpiS1vXcf2VH/yaqvqvkroQoksnVWObdFPSraZvMlBMlNUB+rHT8s
 zzBiDBHT/yqs+n8oPOXEPXqXVkTi9n1Z60l3pgT6LGaCi3aJVAD58juuCPEP/a9IyJkvQf3vGr3
 BSNwWDuYj7HJcaufRknV+owF4z3xxtHizEgellM65MvkMiVsDK0/URDAnMK7LfdFn8GVz15X+5e
 kmECnkg/0l3zMW9u6KPiHYjQYeDZCB4xdRso8NPp+GRNfwbmaepHlQ5oLOcbgBDPQvy1MzWh829
 SbwDqQBX/xZOQE4xxmfroxj+OnyLzw2W9TcPMHrXJxqaISyokshlcFOcOwqqmERUmh1Y3uNNIXK
 GsYm0iGTFLT3XSCSb9tb1ZXsC5sM=
X-Received: by 2002:a17:907:84e:b0:c55:9f2c:c351 with SMTP id
 a640c23a62f3a-c559f2cc628mr161081166b.34.1796838880991; 
 Wed, 09 Dec 2026 09:54:40 -0800 (PST)
Received: from zhongyuan-p1.home
 (2a02-a46e-9226-0-9e29-88a5-c0df-31d6.fixed6.kpn.net.
 [2a02:a46e:9226:0:9e29:88a5:c0df:31d6])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5597983fedsm100658466b.8.2026.12.09.09.54.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 09:54:40 -0800 (PST)
From: Zhongyuan Zhang <zhongyuan026@gmail.com>
To: Dmitry Baryshkov <lumag@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Shawn Guo <shengchao.guo@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH] drm/msm/dp: read the sink again when its EDID was dropped
Date: Wed,  9 Dec 2026 18:54:29 +0100
Message-ID: <20261209175429.291221-1-zhongyuan026@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-257246@kernel.org>
References: <sashiko-outbox-257246@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 10 Dec 2026 09:35:43 +0000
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

On Tue, Dec 08, 2026 at 06:18:57PM +0000, sashiko-bot@kernel.org wrote:
> - [High] drm/msm/dp: unlocked edid_blob_ptr access in
>   msm_dp_hpd_plug_handle()
> - [High] drm/msm/dp: re-running msm_dp_display_process_hpd_high()
>   disrupts active links
> - [Medium] drm/msm/dp: forced-on connectors bypass
>   msm_dp_hpd_plug_handle() and lose EDID
> - [Low] drm/msm/dp: duplicated HPD-high setup in
>   msm_dp_hpd_plug_handle()

These are right; please don't apply this version. Re-running the plug
path was the wrong place for the fix.

Shawn has since posted a fix for another case of the same commit [1]:
.detect() sets dp->plugged first, so the sink is never read at all. His
fix runs msm_dp_display_process_hpd_high() on every plug event again,
which would also cover the forced-off case here, but the bot raised the
same two points against it.

Before I send v2, which direction would you prefer?

1. If Shawn's approach is the way forward, I'll drop this patch.

2. Keep reading the EDID at plug time, keep a copy, and give it back to
   the connector in .get_modes() when the probe helper has cleared it.
   That runs under mode_config.mutex, needs no AUX traffic, and also
   covers "on" and "on-digital". nouveau handles the same case this
   way. I have it tested on SM8550: after forcing the connector off and
   then setting detect, on or on-digital, the full mode list comes back
   instead of 640x480 only.

3. Provide the EDID through .edid_read (DRM_BRIDGE_OP_EDID), so that it
   is read on every probe.

[1] https://lore.kernel.org/all/20261209131935.604069-1-shengchao.guo@oss.qualcomm.com/

Thanks,
Zhongyuan
