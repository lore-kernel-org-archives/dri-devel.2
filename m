Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8214606A322
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 12:27:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DwIG3wP+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 57CB510E27F;
	Fri, 25 Dec 2026 12:27:39 +0000 (UTC)
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com
 [209.85.160.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D1A9910E3CC
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 12:27:32 +0000 (UTC)
Received: by mail-qt1-f178.google.com with SMTP id
 d75a77b69052e-55e6cf94434so38500701cf.3
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 04:27:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1798201652; x=1798806452;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yu3nJxn0WCd1ee25BdH8VDN6569X/UxUKMwFjxzvnWc=;
 b=DwIG3wP+RWkKtN6EYdkoXDxM+c7vzqZmu8Wvc7EOs1nfIa7Zg+XdALzr63/32Uv9G/
 cxehKtds7AAeVyn3gQmgfrUpOOtM5oQ+T8CwxfJYLpPmtzZZw1F5K31cQ4XlIe17zgi6
 IfgSz8ZU6X4LxFUuq+ktRl0C9atuHjlMqo8yNs7UFUd3G6Ad3jJAR454kmi0rWInfqNB
 RBxbkfy8C3Cw1RLkk/ogavG5+GdEJKJXUjJU3I1jPyHic5Cu+atmx6B3u02fKDkMLVoT
 Xv95mKnVs6havAUsHhADYgKsytQMEeUW3xMngKHgqx1wIZ3uoTIfrL8Y6+1qzmu9aM9V
 s0ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798201652; x=1798806452;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=yu3nJxn0WCd1ee25BdH8VDN6569X/UxUKMwFjxzvnWc=;
 b=NY7fcnyUwhe8EqyrMYFyBMiXhV5b6KiVpizLN4imRMaZYt2bJSwNgrScUHb/egEjGr
 ZJD5GEvvaFmt1aN/ZXyKEPBaTBKMXCTwZ4MWU5sjD37FZuLFyYiL623/ntu0QfHsMqIo
 gWIEL876ayFZPqmHhFhBuFcOq/SWKSGz7LeH0kW6tbhw98Btb1o9sbmPdCLRz4OTcqs/
 cFelZK4jM/qcZIINJEQjxSbGV3NHij/dxDH0oYZy0Yq/r8iCBLXke2y0zIsTNyuTmzFh
 J7Abyd6bCsdsIE9U1y1VgRpK1xmCSpTNbNzBwZYN/LbNBi2xiZc3iRGNuA9cMF57PnES
 Delw==
X-Forwarded-Encrypted: i=1;
 AL+hErFw8UPORHJZkbpyRfHpfTJDhPpV7rEgnWRBkzm2WKr2jLWH13KrLHfcNvI97/qikhJYOzrdKeMorK4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGxJnEaaSVmdXeLRaYkqlHjcu+1i/gJEeUsEs9PhqgY4dmLbZj1
 EXBwtx+UVrGxh8mvyoTx39LQh9iHiKktmMMhFX1B0ip0QIzQVCy1e4/IP8rCmtEA/EQ=
X-Gm-Gg: AZFdTZfadN4OJq/yuphRJsz/SjM/9M46bi6M1HKldG0diilPHki+jSvIUBT08rMFzZg
 cRHkRB5hmAvfsn2DwlPZ1Jomu8GGZG+y33VWAXmaFZk5KckD8gikmJ5FaeNIbHyA11MDXXRJadd
 kn5n8v1XMs5RVC/XaOBJ+QWHilSRdw8c9wTA6s69exXMefwYwZ3deMqqw/rmL/rPBquSPiUCcqJ
 adt0LBGx0USOOiVpkX8QMfUaG131Y46nv2ylS9w7HxlROKtXunaSURiZ56TruUOnwBpE/jA8tvs
 BJvuG6cz9YDsyA+M/GYOJHEGhbraaLj5jNT7ZdsQxZmcpNRQp5X7Je2n+RoVdmji+IRYo+Qqlvq
 FSDHB5XLO2MRvMQv8GJVKEW50sGZoHMXlVJWYzZwtsPW8B3qeUJFhk1bkVo0EQt0z8pGoG3X7R/
 1qyaOfliC5z9GH/ChpOB+wR6Y+GguHJSqaWYbZ0d3D9oD0LBT4D58tBoCFxq44/75XLbEglyU3H
 iCxMklIsO1laj9qKjqwclBzLm5eEb3hAmK95E7QWQXL+6UkjAMcG0PeS4qafsXclmSHwlxECjgN
 hI1x7BwiFseFZN2yK/KARObJQX8=
X-Received: by 2002:ac8:5a47:0:b0:560:45f5:ff39 with SMTP id
 d75a77b69052e-5608f0b2bd2mr187382681cf.0.1798201651786; 
 Fri, 25 Dec 2026 04:27:31 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::9])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9246edc5bc8sm157588336d6.6.2026.12.25.04.27.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 04:27:31 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Thorsten Leemhuis <regressions@leemhuis.info>,
 Burke Cates <burke.cates@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 David Airlie <airlied@gmail.com>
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
Date: Fri, 25 Dec 2026 07:27:24 -0500
Message-ID: <20261225122724.9187-1-lnicoara@thinkoid.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <bbf88436-5996-483c-a2fe-4a8d94a962bb@leemhuis.info>
References: <bbf88436-5996-483c-a2fe-4a8d94a962bb@leemhuis.info>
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 25 Dec 2026, Thorsten Leemhuis wrote:
> Sadly this missed 7.4 final. Wondering how many people will be affected
> by this -- and if the answer is "likely quite a few or many" I wonder if
> we should we ask the stable team to pick this up rather sooner that later.
>
> Burke, Liviu, what do you think?

Yes, please -- it is well worth getting into 7.4.y stable sooner rather
than later.

Without it, an otherwise recoverable DisplayPort hotplug hiccup turns
into an immediate EL1 synchronous external abort and often leads to an
unlogged hard reset. That is supremely annoying when it happens in the
middle of work, and on X1E laptops running stock 7.4 external monitor
hotplug triggers it easily.

The fix is small, low-risk, and has been tested day in and day out on my
daily driver across normal use and 12+ organic -16 hits.

Best,
Liviu
