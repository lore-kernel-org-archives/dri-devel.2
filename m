Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79400606A31F
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 16:08:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DiwtARkg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D246310E9AB;
	Sun, 27 Dec 2026 16:08:53 +0000 (UTC)
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com
 [209.85.160.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4733110E8F4
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 16:08:47 +0000 (UTC)
Received: by mail-qt1-f182.google.com with SMTP id
 d75a77b69052e-56081eabd66so63663871cf.2
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 08:08:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798387726; x=1798992526; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uNuXnCXgYcZB8XMj4rZzbXqbcJnHFdUeD6h5wE67x+E=;
 b=DiwtARkgXJ054CTxXDP1IiVfz/noBR+i2moGAscgJ9TocJUshzoytJmmTAWFC2Tmk9
 ed3y8uxaHX/1ahB/Tan9FiXveSnoZiCkXDQJqT2mKHt629GxfXWVk24zRriYZCe2wGPJ
 qQonA/7/ZzH+88OloMhtmH9Kdcdaqtzqo+Tde4uAhEsOGITvN2yxwc91qZrDusetlMvX
 5YSq58WBMGp8UDfghYiVUEJq4uTrr+YNBlsaJB9eYACBkbwy5sweNNE+k5Q9mQsFU8CE
 2taSdjIEvwvc+mh0jE0ut1dZQBGskrE8m64XPOQOS+T1JdSWiLD2AuhBc88SYWtH0q8N
 b6+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798387726; x=1798992526;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=uNuXnCXgYcZB8XMj4rZzbXqbcJnHFdUeD6h5wE67x+E=;
 b=HV9aJv9QD4Ft36i9sRI2lebENKqEGqO98UyKvpfgQ4gz9NBfWYSaAXtHHl/9VGaCD/
 xj4YWpuq02QRkm/zQNWc/HtZXzGarVTWZN495Yy4TboLpIHPlzlGdS/hKTVLoNPysSKr
 thIRXNFh/4G7lQDTBraLfDQYcRU2X5gdZAy9xsSTaoNZZnHMRD5yTJ5JqxTaHvJjjcf0
 nk8fOaukQiHSmDyVWpcDLGz8MjULhKXJP06Xn/q91PXediivpDCvD22k7ycvgpTLFtpD
 1nM6O7vsUICbMSegS+JVWOwVSLJTyG2ej6Apnjew8YmAqcefcj6/yfV1ta3nGJt1YYfP
 l1zw==
X-Forwarded-Encrypted: i=1;
 AL+hErFUPLDpakL3GCtBqNLDXAKcKdaIXAWprTPVOL24bOJVN3y+IIiML+iJK0xX84O2ZcJGlV4dlEUhC8k=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEp3rBWeuH9MXQp1R6YAxrJ4HY6zd6cIPiHvAFQtkw/f/L6NanM
 KjnUgSNqfzP1f6imM1Vs97DWs47jtjtWkHwUuo2RT+WTuEC7uTCCaP0=
X-Gm-Gg: AZFdTZcNczlAFW4OPRFsKjS/EiWYOxuG9awHLDbcFOBTAcuj0cVW7lQ1wFG2SJzO/Xe
 LOvMvGYw9ZDftxgREsps5ii5DvacgUuOYU/kkxc7N4R0epwJxfaFgK25ELAskEfk8XwogRt1BdK
 /9oHYjH9C0kGxbrrWfghwRsdaP8pS7YeiMDhjtqK4aovR5qw0yS9LGQFtFvbh1mz+EtdVtCDWGA
 8ezfzSQoScgJy6+T/JfiS50rjMjrxzdTgdByNg184X3PlE5stACrM5inZ043KzvzBIVHhrfPrRx
 HWpzzEs6D5DeFo/f4c7CRvTeGKFinZwCuwXBBsjJ8gUINtqIwtytZFd0QrYjCLWgpXhCfXeW9mA
 itrh0bqiLHkv09T8tJftBETA7Rpr8CxL6UVrGhBbrbSSysydw7fBUQCzLgUOTrni85IenhPBePg
 O69s1YYHaGUppskI1Kxpb4mUdkWhsFzH5dDGyCJ5CqUecOEhkwtGSfBmOQUe+LGP/IAPVMI9YZf
 b/JYE3aKWshbj5KDM0LDOg5EjzCNCbojduxrlDo5kBngduZg+ahW03WI9j2dXreHsoo0ewceAuA
 5L2FBChVuKCB67IWyyLt3+LGuxkf8YfTtjR5M9boQMz1WOiSZdnWQesxRC8pKtoOu1/At7VmFXN
 mc7w=
X-Received: by 2002:a05:622a:2b4b:b0:560:86b6:9794 with SMTP id
 d75a77b69052e-5608f4a1b1dmr291568851cf.62.1798387726118; 
 Sun, 27 Dec 2026 08:08:46 -0800 (PST)
Received: from earl.lan ([2601:46:900:b332:36fd:66bd:67fb:f1d3])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5621f45ad18sm69138041cf.1.2026.12.27.08.08.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 08:08:45 -0800 (PST)
From: Burke Cates <burke.cates@gmail.com>
To: regressions@leemhuis.info
Cc: Liviu Nicoara <lnicoara@thinkoid.org>, Simona Vetter <simona@ffwll.ch>,
 David Airlie <airlied@gmail.com>, Abhinav Kumar <abhinav.kumar@linux.dev>,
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
Date: Sun, 27 Dec 2026 11:08:40 -0500
Message-ID: <20261227160840.260172-1-burke.cates@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <bbf88436-5996-483c-a2fe-4a8d94a962bb@leemhuis.info>
References: <564c699b-394e-4111-b603-004be2e415e9@gmail.com>
 <20261224232857.5670-1-lnicoara@thinkoid.org>
 <bbf88436-5996-483c-a2fe-4a8d94a962bb@leemhuis.info>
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

On 12/25/26 10:19, Thorsten Leemhuis wrote:
> Sadly this missed 7.4 final. Wondering how many people will be affected
> by this -- and if the answer is "likely quite a few or many" I wonder if
> we should we ask the stable team to pick this up rather sooner that later.
> 
> Burke, Liviu, what do you think?

Yes, please. It's in mainline as 190629f1cdcd and fixes 1bda647ce61b,
which first shipped in v7.4, so only 7.4.y needs it. It cherry-picks
cleanly onto v7.4.

It hits any msm DP/eDP output on 7.4 where link training fails. I hit
it first on a Glymur laptop's built-in panel, and Liviu hit it on an
X1E with ordinary USB-C monitor hotplug. The result is an abort or a
silent SoC reset instead of a recoverable error.

AI coding assistants helped check the trees and draft this reply.

Thanks,
Burke
