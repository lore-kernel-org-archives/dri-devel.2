Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 339D0606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 19:21:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HHF6L9jt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6767610E7BC;
	Tue,  8 Dec 2026 19:21:39 +0000 (UTC)
Received: from mail-ej2-f8.google.com (mail-ej2-f8.google.com [74.125.228.136])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 61D0910FD9D
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 18:38:47 +0000 (UTC)
Received: by mail-ej2-f8.google.com with SMTP id
 a640c23a62f3a-c5248dd785eso2142866b.0
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 10:38:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796755125; x=1797359925; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rWiXt4P4h3ldIixR2EXntobnkCWxeMj0Ftd2ont09N0=;
 b=HHF6L9jtR5yELyndPHUFHGBOjYPLecRJJ9HOpJn8V7foq1A8TmlD7m9/9smfhZDMeF
 FNhlW2+wUE2cOT/Gw80EUVY2FC2kbt7ry8ZNKuie+yv5l2MwCUP9oNOlHOtLsg0MopU4
 SnRdTM4JWxBzXxfSjr8m99FENMCrQ/BqwIFuZTiFoyETI+YZIPQ3vMpArl1K8/XGJ3kP
 EgrZGChAAtoZkXkJMQ2dlqmQEfOM+zU5pdyCWb+qBosITTKCEM/FBASdB4K7p8Ooc2/n
 7zrQCa11Mfm9cb2LBMce+Tedt0c2hSwKBJZLIMT68lsCV1tl8JqvvT8sGHJ7doSjHSZA
 ZzzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796755125; x=1797359925;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=rWiXt4P4h3ldIixR2EXntobnkCWxeMj0Ftd2ont09N0=;
 b=rrbzasGDvvnf+yXRL058z/EOUE0Hl7LmfujBebdk0jNRhKmDEkBreo0aDyYTkfKeDL
 Ar6rJBVJuQqKYQFSVbBkbSe7m1b9ZfgvpeEjd6zZhTk0rnFo4WrXRTupdiUfv+nU/a+W
 SIXQaluJabHs1ON0/ojuIugbg0+PbIgUj0YeVaHWUMOS7GmOtVHtVnEQDYZ36paM10uO
 8Hf7dvWuPVccus+YSatyvy9lF6AyEm5YNQLgt5pX7TOv7OgR8hOgaetyh6FLBNvB/4BH
 5Bx2c87UgcE/bMGwYd+s5nsg02M1Skhcs57EqWn/+OAJHKyCmwPqJyuFBukvfSosZJRv
 xTIA==
X-Forwarded-Encrypted: i=1;
 AL+hErFBZBgRnC+VIpv0xgRlULoUVzA0NCl/Pz/ITE9FQ2Ct8SpraKbyyqE4xfBQ3S19yy6Lzg5atmnq4XE=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8Z69PHcxcsc1doD8VoaQq8KxcXn0c2R0nsCuTPPVBqv4p3X3ba
 U7FPoY1lnL9jYiLRzBE66L7MAj8LvaMvRsFKirIROviO0KCqbTJIks/X
X-Gm-Gg: AZFdTZeIIFPto2YHXZKNE8Yt3XGMZPsvh1C980FTx7bVDaoRiE3gaEcrrlTIwPTizSE
 rtr6PuZO9pwP3euPzms823a0gCmsg4UmxFotcCyPhWN/SQNc3ZWqy/LVgQaJ+xFGLUdsf7KnE+r
 C6wCInbZCRW9VcYDe79/vG9QbZNrfHjdtkS16KV5LuoMSKL1bGKJDy4JDAZGPyzLaQf4hFEzXkk
 wx1QK3zIME0bbdZDh7qYedaCK8TKSez0wRBf7c5dmpy3XE3Jb83njFR8arW7u2nsKgd7K8b5NM9
 BJN+y4gZIFZBql6af0GA4Acj9MHE84ZoT3eIfVqmI0XfKiiIL1okwKRLGGv9qN46yctHEoqWt7I
 sKGcxxqFPikgerhwHzR/cq9qf6HFH242fkRvUUMYS2bEuEBS+fVEMwhW4KlCRmtheLoaVqGCYL7
 9kWav1+WhfM2ZjII+/tM1dIpoxK8KiDTpinoKvvCJvrw2cFX3A0ZA2LYwlQ6sp9A3dU3bHU6NuX
 x6VYl+4xEwOSlJ4QsDW9GnrboTsXreMi06VKDBUXAkgAZWP9xVLyOZBsZCEaryCGZw/NhXaf9eR
 Ce6jwGzT29ATlAQe7OgyhFMKwRANWVhpBqn/l4l8cKBEhQrkOchyiqOJpQMmwQQ9n9aPTQimSRk
 nWoxBHZzXB0xN+v7Jsq6GVaNQaA==
X-Received: by 2002:a17:906:b791:b0:c55:7e1e:c956 with SMTP id
 a640c23a62f3a-c559648d196mr21700266b.23.1796755125195; 
 Tue, 08 Dec 2026 10:38:45 -0800 (PST)
Received: from zhongyuan-p1.home
 (2a02-a46e-9226-0-9e29-88a5-c0df-31d6.fixed6.kpn.net.
 [2a02:a46e:9226:0:9e29:88a5:c0df:31d6])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5597c51eb9sm1182866b.62.2026.12.08.10.38.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 10:38:44 -0800 (PST)
From: Zhongyuan Zhang <zhongyuan026@gmail.com>
To: xz.ca.cn@gmail.com
Cc: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
 jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
 airlied@gmail.com, simona@ffwll.ch, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/6] drm/msm/dpu: various dpu resource
 allocation/release mismatch fix
Date: Tue,  8 Dec 2026 19:36:45 +0100
Message-ID: <20261208183645.15030-1-zhongyuan026@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261026-msm-dpu-res-clean-v2-0-3d864435186e@gmail.com>
References: <20261026-msm-dpu-res-clean-v2-0-3d864435186e@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 19:21:35 +0000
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Oct 26, 2026 at 05:25:41PM -0300, Xi Zhang wrote:
> This series fixes various resource de-allocation issues in DPU
> resource cleanup code. Aim is more reliable mode set, in particular
> when multiple displays/encoders are connected, to avoid blue screen
> or snowy dsc displays.

Hi Xi,

I hit the blue screen case on SM8550 too (Xiaomi 13 Ultra, out-of-tree
board support: command mode DSI panel with DSC on CTL_0/LM_0/LM_1, DP
over USB-C on CTL_1/LM_2/LM_3), and tested patches 1-4 and 6 on
next-20261207. I left out 5/6 because my tree already carries Beat
Liechti's "drm/msm: fix CTL/LM swap on color management changes" v2,
which touches the same check.

Reproducer: one compositor commit (KWin) that switches the panel off
and changes the DP mode, so DP moves onto CTL_0/LM_0/LM_1, then a
second one that switches the panel back on while changing the DP mode
again.

- Without the series: the monitor turns blue and every frame ends in a
  vblank timeout (29 to 47 after the first commit, 79 to 95 after the
  second, in two runs). Patches 1-8 of Dmitry's "drm/msm: fix SMMU
  fault dumps" v5 alone do not change that.
- With the series: no vblank timeouts and no DPU errors, both outputs
  show a picture. 10 DPMS off/on cycles of the panel afterwards: no
  errors, and the panel image is clean (no DSC corruption).

Tested-by: Zhongyuan Zhang <zhongyuan026@gmail.com> # SM8550 (Xiaomi 13 Ultra), DSI cmd + DSC, DP

Thanks,
Zhongyuan
