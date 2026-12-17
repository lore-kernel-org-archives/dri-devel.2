Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D43A606A338
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 06:31:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uuSKgrRT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E1ACB1126C1;
	Thu, 17 Dec 2026 06:30:54 +0000 (UTC)
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com
 [209.85.210.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 165E310E6A1
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 06:30:49 +0000 (UTC)
Received: by mail-pf1-f181.google.com with SMTP id
 d2e1a72fcca58-8e0bcaeed37so292528b3a.0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 22:30:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797489048; x=1798093848; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QlCUoKvai7ghuk03OOzSowvqbFQNTjgB93dIxz3uYtc=;
 b=uuSKgrRTv7bhXxY5wmPVAmM+HbZOiM5K3jaaXxiDO/bbgORtXs2WTpKl51L7wXUtHp
 XifMSbpJQWkAccfXu+7RoC9xIGNifPiW/5u4gAjc9KzSgRgx+AmsmkCUVF6TxkoL7iIR
 AkGxm6BcDbaQIBmElsa9DmLQsX3yjXg4We0H3mATwoF0Wpz72ZvCWC3Gja3UsJ44omsr
 saHITlpWY6cTq6rNYZjDwuR7RihQcrZy9RXkInltDCkF24FFS+lNSG7YfOuDxTjhZmdJ
 ikVAWfkJOgR2UwNaJNtreCIL47bPmTwHarAwkn/ORFLmgPdRKLv2eqpiuaGEhEB2WovL
 wM9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797489048; x=1798093848;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=QlCUoKvai7ghuk03OOzSowvqbFQNTjgB93dIxz3uYtc=;
 b=KjUMvI4CkBXKdsr4MM40FYEZ14doQ2U7LMaVInUPIfuv6VSUv+9Cd3d/QwDeN/fFte
 zf4hYZ8C82GljG737g3gybEDCB04l32a4rxbDRxWEfR510adVkFfi8rs5s73z1bO1ZvL
 sZ/ErUvs6h/EiaQFHuPxDsPh3rPzR/i8xd3Ti7TyheUMZU87kCazCDwr9NOR2+wlewpj
 xs+s8PYOE0AMqRbhTySePyRz8FnaTtfoUYaflMyng21cw17abISXMurGCZaDoqjXnrMy
 +kv9m2Vf0L7M9m8GVHkBjWnPWm964dXa2Y2P4au5B9MHzcx1CUnZ2zNbYmTanad5ENec
 MJXw==
X-Forwarded-Encrypted: i=1;
 AL+hErExqv7OnRHL9PpSlXmd6M8HWGBQv6JwY3P9MAI+WgoNdJshkw3GmVsbM0jeXijEXF75StRU5E6uJbE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFCpITv8UqfHEd7fFGqnkxIRQwbCvfZDPC44X5rhXQ5fQOQ5oTl
 MSeCU1EJ9jEB3q4HPNj1pgsAz2l0v+NGjD+KvtvDQ/Oz8MYrbv3mlnI=
X-Gm-Gg: AZFdTZdVETqrbj/j3WTQ/IcIhk7CvstKybEqfH4+M6hYPol9vcqHM0YxTdcJDcezMuq
 tQdr10uTcRte54Fs4BEii//ByJw/uXsP9RKx2NUpXeRLxEZ9A7aYHjlglLnzsLDKE3ROm3zIyT7
 bRx/O87tDzQotX+pPlS2sy5yl56DJIT2YjxLA27GwAWO1B42p1BSIz9cvT8BOiDSXHdd+FUIFce
 OUe96y1WXaIdrJUPO8afVWviq5+g5Hsaw3h9sF7zjh0pIhD93HA4kpSPiu8FwcvhJrOEroeOu+p
 /nLof+O4Mj1EGzYvwp1yHQkHYduZI/DxF5ThDd2lm5Y5OhhYq79APAGn/Nykk5WTjX8FoHxPHUv
 x/Rx36ykVSc53SWF+elqb9bWEC5Jm7Pm5Pizg7U5fC0gssoBDc0qVB7THLlHyL5Hj6Wq/dnMKSI
 1pr117YaO3blca2TbUeq0Z9cl5SMSqqcjDySWccF84IAFmWkosbTbydORiqaFTtj+y1bslWsllb
 hOjpLUggyYFVyWB1gSGK23fdr0KTUF5gnzyVWE6oq9wLU8VdTgjqlDRleNvkhwGHHj7LiXHCJXp
 3+MhH3UKhDyYmr+dCBptjRqtJkCsYDbma171t1iJ25g0X6SEtDTKa8lAAzFsfwq+gJQlOBVV9vo
 Mrf5VzSgegTsn6g==
X-Received: by 2002:a17:90a:6c90:b0:3b3:b61f:52a0 with SMTP id
 98e67ed59e1d1-3b97013dd66mr460477a91.22.1797489048261; 
 Wed, 16 Dec 2026 22:30:48 -0800 (PST)
Received: from freddie-kane.lan ([71.212.222.246])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934dbba1asm14477695a91.15.2026.12.16.22.30.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 22:30:47 -0800 (PST)
From: Burke Cates <burke.cates@gmail.com>
To: robin.clark@oss.qualcomm.com,
	Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Nabige Aala <nabige.aala@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] drm/msm/dpu: don't reuse an SSPP that another CRTC
 still scans out
Date: Wed, 16 Dec 2026 22:30:38 -0800
Message-ID: <20261217063038.2052621-1-burke.cates@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213214033.1491655-1-burke.cates@gmail.com>
References: <20261213214033.1491655-1-burke.cates@gmail.com>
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

Saw Sashiko's reviews of both patches and all of the feedback makes
sense, save for the one question. I will send a v2 in a week or two.

Links:
https://sashiko.dev/#/patchset/20261213214033.1491655-1-burke.cates@gmail.com?part=1
https://sashiko.dev/#/patchset/20261213214033.1491655-1-burke.cates@gmail.com?part=2

I plan on addressing the following in v2:
- patch 1: NULL dereference in dpu_kms_global_destroy_state() on the
  probe error path
- patches 1 and 2: dpu_rm_try_sspp() picks a free SSPP whose release
  commit is still in flight, so a faster CRTC waits on a slower one's
  vblank
- patch 2: the async (cursor) flush can read sspp_donor_mask from a
  newer swapped state and wait on a CRTC outside its crtc_mask
- patch 2: the inline donor wait in dpu_kms_flush_commit() holds back
  unrelated CRTCs in the same commit
- patch 1 (Low): dpu_kms_prepare_commit() waits while holding
  commit_lock

The one I could use some direction on is the legacy cursor point:
- Without the series: a legacy cursor update that moves an SSPP to
  another CRTC is async and returns at once, but the other CRTC can
  still be scanning that SSPP out: underrun.
- With patch 1: that cursor update runs synchronously instead, and can
  wait up to a vblank while holding the modeset locks, which holds up
  commits on the other CRTCs. Only when the cursor update moves an SSPP.
- Question: is that stall acceptable, or should v2 keep the cursor
  path async (e.g. never give the cursor an SSPP with a pending
  release)?

Since v2 is coming, feel free to hold off on reviewing v1.

AI coding assistants helped me review Sashiko's findings and draft this
reply.

Warmest regards,
Burke
