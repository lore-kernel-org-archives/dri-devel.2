Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78033606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 23:29:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bmvO/2em
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8CF3910E184;
	Thu, 24 Dec 2026 23:29:11 +0000 (UTC)
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com
 [209.85.222.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9AD3E10E3AF
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 23:29:05 +0000 (UTC)
Received: by mail-qk1-f182.google.com with SMTP id
 af79cd13be357-952a565e2b2so217688385a.1
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 15:29:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1798154944; x=1798759744;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8Nu2zw222nlsJRHrgI+EZ94+fFzFmjERV7ObLbICEbc=;
 b=bmvO/2emYYLMGkJywKoJn27k4LMSxRrBCFwMVDI2IRpiE2cX8/jhOSFgIc5A8dbycm
 tP98PyCd847SIxIZuEF/tBxoNlAQU/xNqmU+V3Yb38SnNeh2phJCWynVop+2geZKDlS3
 +TAfSKfN8q/Yavd0u9bN0YMREtI44LMdgh4jYNZvx2EnTmPTre+4QAoEuOMStRfd7mpT
 XxlrnVFev80zBdpnK1N12DakSzigOjBO9UtJxOS8gDZYPyI8VBU6dJGiTvSq94+mMwO8
 H3gqp1XHlyntzRYzd7cI0OFwkSoAiH+e+rTXiKQeJVaRiy8O96jyks13HGLq/WBDoNuY
 qSNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798154944; x=1798759744;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=8Nu2zw222nlsJRHrgI+EZ94+fFzFmjERV7ObLbICEbc=;
 b=N4Kani2w2hDO/HHC46YRGsuZ/KcXE/O1E83vHdOwYvWlMkA0XlcqJzbNEz8Lu4uhmd
 8Iqq9gUBQ2guCg2ljXLvz1/Ca43PgcV3YQd0D4U0WAfPcLQLmT/jSrdF3xe7qVxQ9Ojw
 TgAbV06UZOKUIDiBzsEqpmVbqY10goeykPb5+4xXDOS9GI9GZyWESOxf+zJlTxk3WWZF
 qIZLx0tSD4e72+4FYybzs8gfcAvbbM4srEeR2JUDbqw/zDbJ2qfukk2nbGGeaHoxg7ZY
 pFgxwwbptEDkiX0id9ZO268f1W8pyuXLz29ts9N3qwte5OYFhUt4C6FtaPo6R4ROl2AL
 raBg==
X-Forwarded-Encrypted: i=1;
 AL+hErGwTMRmEnucFATQD0thpMeQB3mCEZQ8vRHS5ngjnCKTxPpbKnNcp6ew8ALudhuUV0rml5dnX8QEhFQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFP6qyfa/My7B72i4T+eYcHMGZxkN7jDQGYSZf8J/R1JOl1yaHD
 9wUTL6whim5iws1nGh1W4OAOZgEw+PB24KzVQLyaGRg9F6WfjT8aJM4w9crR3o0WyKk=
X-Gm-Gg: AZFdTZcRmXbN0INbqoAnJGp3VpS1E/Mntx0CFM5WqMbNkLDvAy1Q2cJeK3SNVtz2aZu
 AmaaFgWXc+lxJVXDBF9aeeUQF/MwLc3zBo7XPUgx5EB4jiG9gX7WzAK2+fR3fLWRJRs/eVLujYF
 lPl1kYqTy0YJkY9mPz6rMndp9U0y/6uFyEsLGoRiopdDflRRMOoOzhQBI2X1IATS3CICWQ3RvjK
 oNmiDANEJuhDpiYaKbiOgkXiHeuyrHQ0WhVEu7gFEhPnL5fIZU5b6c2Zx5tnz18AvTyg89MXBTV
 vqXjNSqRsRkZ3GX+gOIaChIqvCkbduW5OK09EfDCWHmj5u0zdSQeK1EJEg0N1oyROtB4dXZPevG
 GTJB451N+Bl6XkeHjO0Z7a7bjoFhXhVnuiD+Z6KdGIGDSOtQncLnKv/vCXV/VRbMEYHOAS9Xq+y
 UlIAbn2HKeK3UDvWypvQZDEHmzmQkXZz5SkMIGKNLNAKkjlsQacaIuPwqyrT01qTISBs0fVOsqB
 VwGNJSFq8rftVz3N66kUw9JH5VKAiNxTRxoHRB8BTLTMqB1lnX4RI5n6UvHGYj2IOrybK3b9uDi
 hzwrU3sOjLMm1MA0l0Jgs+P0P94=
X-Received: by 2002:a05:620a:44cd:b0:94e:c429:1f15 with SMTP id
 af79cd13be357-95629a30f96mr1834215485a.2.1798154944550; 
 Thu, 24 Dec 2026 15:29:04 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::9])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-951dfafaadbsm1417784585a.30.2026.12.24.15.29.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 15:29:04 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Burke Cates <burke.cates@gmail.com>,
 Thorsten Leemhuis <regressions@leemhuis.info>,
 Simona Vetter <simona@ffwll.ch>, David Airlie <airlied@gmail.com>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 robin.clark@oss.qualcomm.com, Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Dmitry Baryshkov <lumag@kernel.org>, Xilin Wu <sophon@radxa.com>,
 Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 regressions@lists.linux.dev
Subject: Re: [PATCH] drm/msm/dp: skip the link teardown after a failed enable
Date: Thu, 24 Dec 2026 18:28:57 -0500
Message-ID: <20261224232857.5670-1-lnicoara@thinkoid.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <564c699b-394e-4111-b603-004be2e415e9@gmail.com>
References: <564c699b-394e-4111-b603-004be2e415e9@gmail.com>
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 4 Dec 2026 00:58:15 -0800, Burke Cates wrote:
> A Tested-by would help if you find the time.

Following up on my earlier status note: the organic
disp_cc_mdss_dptx1_link_clk -16 failure has now hit repeatedly on this
patched v7.4-rc5 kernel on Dell XPS 13 9345 (X1E80100) during external
DisplayPort hotplug stress testing (12+ occurrences across two builds:
7 times on 2026-12-24 during one hot-replug storm, and 5+ more times on
a later build). Every instance logged:

  disp_cc_mdss_dptx1_link_clk status stuck at 'off'
  Failed to enable clk 'ctrl_link': -16
  Unable to start link clocks. ret=-16
  Failed link training (rc=-16)
  DP display prepare failed, rc=-16

and survived post_disable cleanly with zero EL1 synchronous external
abort and zero reset.

Tested-by: Liviu Nicoara <lnicoara@thinkoid.org>

Best,
Liviu
