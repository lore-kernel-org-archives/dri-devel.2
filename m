Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47BCC606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:45:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ONuk0HgM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 83D1210FBFE;
	Tue,  8 Dec 2026 15:44:02 +0000 (UTC)
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com
 [209.85.219.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BC40F10E541
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 14:42:06 +0000 (UTC)
Received: by mail-qv1-f42.google.com with SMTP id
 6a1803df08f44-92125687442so20763966d6.2
 for <dri-devel@lists.freedesktop.org>; Sat, 05 Dec 2026 06:42:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1796481725; x=1797086525;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iWAX0Cw7ULx4ddpW0Wq5ynezdbhVyktgb14R2qSZHPA=;
 b=ONuk0HgM4cziHihijHJFr4OEtPhClaubI4YJZyIjhGXzlHAKUyZ5JMKJhSWkxEQQF8
 JNWvrT1anaNSHOng4Lg6F6pYULjGEikQZ6/FIdBsCVmf559Go48oOcAmE7vn9IdvuuzX
 0iZNPp2qfJEfkjroOPCOefMSM+g0EFwFZ9E7QKXBvoWQVuou7gjxHYCEGwBjLzloKwwJ
 j+3dqZ8UfQhQm1QoDDmey5wJLHN1n6cT3c77iAb6gUFJxg/LoLm7jDZk589IKSayuxvV
 GcR0Ugpj8FtcyCAXzO4tqFP73q9uqkoJJckH1zZPvFKrQ06KMBFH4xIP33WWDPXN94Zp
 gxWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796481725; x=1797086525;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=iWAX0Cw7ULx4ddpW0Wq5ynezdbhVyktgb14R2qSZHPA=;
 b=pCFX68VRJXUXfedR0p3wBpi37vcwOi17mppA7qUFMmYOufSEoETshZwg8P+I8jIfO4
 /4//L2B1G6n4ygTLxGjaE20apPlJyOq/yI0/x7fp3h21b8QtKc1yOnU5L7EsJkx5B12J
 NcVL20nq1Rej2N2LXU/7WwdFcdsGsu7fKYuOIiC4g2fDrM7IRe68zyHdvB4nUGqeO0Q/
 p2XjYgay2E/SSFjggS1Wxh+1V9ap9fraQZhkh0Kd1M9v+tFAyImc0HiKt+5pJkTHOfC2
 u1x2x2FQEIurXpy7EdGKtQ/0b+j3lOcl5ct1KlvSrL8AohRivD/nNon+31Gs8XJkNYvb
 VV8Q==
X-Forwarded-Encrypted: i=1;
 AL+hErH7+KGcj8zIK93vRXuwiSAJ29hnpPHXolpVmiPO3Td4F4wwjte9WI09mymiMr10BX1WEFN3nXaVeME=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEPK4c1vD8ME2DYVgRVk39Bv0XRppyZyg+Az2/nn/+22QJpzh/c
 yc1J9nwxpFOWRKvk1ukJp+N+i49NElnz0K32v9N9W86FpBoRfaecDAMKp/wlwOkNuTg=
X-Gm-Gg: AZFdTZeAq+OTToBRjDRE1GNapbFjtxXWwnTT/h1RN5i4idR4puGXZ4Qx9MS1y4EYZSk
 7TOE3MS/ZLJLGid1VbcPOHWtGEFePzqtucjszmKNcgnECp5RAbY3cLZ/i3e69FKxb4OouwDvLv/
 Fy/4jpuxU2f6Xvu9YSkq+06BwJf2CqPBHhog9xpzSP7IbVObSWV6CPPQ9SpGS8Hmm+mzGGleWvD
 56CwHSG2xv2gs6aiFxuUu+RZYKj0uypb5zzBPdUqEmrHAmS3G2lwjlsd8kqwxHwj1AHsqBQGur8
 VQb35XxIqgT+po0x0qn/QUizvAYqs2yExnBf9kKlDdnxTW5x5B9SPGwfyWLMRdKZGmJa2bc17+p
 fHuuvzATNqYWTCYnoR5IVV7pVOZOB8+5Jo/Et5j36kJO6MJfU6rcN2BtdzD8Lvw/AJoJmq+Tq0q
 pmsz0FJT9pE6HscbJnWFLq4/MZUd8L/rS15EguGv3dsYyDo2udIVVxMhvJouKbvcouBQyAUg2wM
 WrdYHeGhuI8MNWIx4eHWWCZtLMIGt+96b8Bub9QqQnZeL9fELymlig9QU/QrnoybqGkGy4vsUiM
 WKuvsQ==
X-Received: by 2002:ad4:5c44:0:b0:921:39bc:92a0 with SMTP id
 6a1803df08f44-921e23b9c15mr81552856d6.5.1796481725402; 
 Sat, 05 Dec 2026 06:42:05 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::4])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-921e04e2de8sm47436766d6.3.2026.12.05.06.42.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 06:42:05 -0800 (PST)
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
Date: Sat,  5 Dec 2026 09:41:57 -0500
Message-ID: <20261205144157.25843-1-lnicoara@thinkoid.org>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <564c699b-394e-4111-b603-004be2e415e9@gmail.com>
References: <564c699b-394e-4111-b603-004be2e415e9@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:16 +0000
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 4 Dec 2026 00:58:15 -0800, Burke Cates wrote:
> A Tested-by would help if you find the time.

I am now carrying this 9-line patch on top of v7.4-rc5 on the Dell XPS
13 9345 (X1E80100) as my daily kernel. Normal boots, external DP
modesets, and hot-unplug/replug cycles work without regression, but the
organic disp_cc_mdss_dptx1_link_clk -16 failure is intermittent and has
not reproduced yet on the patched kernel, so the !power_on path has not
been exercised yet.

No Tested-by yet on the failure path, and please do not hold anything
waiting on me; I will follow up with a Tested-by once ctrl_link -16
hits organically and survives post_disable.

Thanks,
Liviu
